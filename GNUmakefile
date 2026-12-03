TEST                ?= ./...
TEST_COUNT          ?= 1
PKG_NAME            ?= internal/aws/...
ACCTEST_TIMEOUT     ?= 180m
ACCTEST_PARALLELISM ?= 20
GO_VER              ?= go

# Pin every go invocation (generation, tests, tool installs) to the module's Go
# version so gofmt/goimports output is byte-identical to CI regardless of the
# contributor's locally installed Go. Map alignment and other gofmt rules change
# between Go releases, and GOTOOLCHAIN=auto will not downgrade a newer local Go, so
# formatting-sensitive targets (bigdiffer-*) would otherwise drift. Sourced from
# the go.mod `go` directive (e.g. `go 1.26.8` -> `go1.26.8`); falls back to auto
# if it cannot be read. Exported below so it reaches every recipe; override via
# the environment, e.g.
# `GOTOOLCHAIN=go1.27.1 make test`.
#
# This pin only takes effect through `make`; bigdiffer -sync/-reconcile/-check
# also verify their own running toolchain directly (goversion.go), as a
# backstop for a contributor invoking `go run ./internal/tools/bigdiffer ...`
# without going through a make target at all.
GOTOOLCHAIN_PIN     := $(or $(addprefix go,$(shell sed -n 's/^go //p' go.mod)),auto)
GOTOOLCHAIN         ?= $(GOTOOLCHAIN_PIN)
export GOTOOLCHAIN

default: build

all: bigdiffer-reconcile build ## Regenerate the whole provider offline (code and documentation) and build it

help: ## Display this help
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-21s\033[0m %s\n", $$1, $$2}'

build: prereq-go ## Build the provider
	$(GO_VER) install

bigdiffer-sync: prereq-go ## Weekly sync via bigdiffer (discover, regenerate changed types, reconcile all_schemas.hcl)
	$(GO_VER) run ./internal/tools/bigdiffer -sync

bigdiffer-reconcile: prereq-go ## Regenerate the whole provider offline via bigdiffer (no AWS; promotes on a clean gate)
	$(GO_VER) run ./internal/tools/bigdiffer -reconcile

bigdiffer-check: prereq-go ## Preview a bigdiffer engine change offline, read-only (no AWS; writes nothing)
	$(GO_VER) run ./internal/tools/bigdiffer -check

bigdiffer-docs: prereq-go ## Regenerate documentation via bigdiffer (docs-import + terraform fmt + tfplugindocs)
	$(GO_VER) run ./internal/tools/bigdiffer -docs

bigdiffer-lint: prereq-go ## Verify all_schemas.hcl is normalized and anomaly-free (offline; writes nothing)
	$(GO_VER) run ./internal/tools/bigdiffer -lint

bigdiffer-recheck: prereq-go ## Re-probe reason-less suppressed/frozen rows and propose a reclassification (writes nothing)
	$(GO_VER) run ./internal/tools/bigdiffer -recheck

bigdiffer-commit: ## Commit a bigdiffer run's output as reviewable, path-grouped commits (feature branch only; never pushes)
	@branch=$$(git symbolic-ref --short HEAD 2>/dev/null) || { echo "==> refusing: HEAD is not on a branch (detached HEAD?) — switch to a feature branch first"; exit 1; }; \
	case "$$branch" in \
		main|master|release/*) echo "==> refusing to commit on '$$branch' — switch to a feature branch first"; exit 1;; \
	esac; \
	if ! git diff --cached --quiet; then \
		echo "==> refusing: you already have staged changes — unstage them first (git reset)"; exit 1; \
	fi; \
	commit_group() { \
		msg="$$1"; shift; \
		for p in "$$@"; do \
			err=$$(git add -- "$$p" 2>&1) || { \
				case "$$err" in \
					*"did not match any files"*) ;; \
					*) echo "==> aborting: git add failed for '$$p':"; echo "$$err" | sed 's/^/      /'; exit 1;; \
				esac; \
			}; \
		done; \
		if git diff --cached --quiet; then \
			echo "    (no changes) $$msg"; \
		else \
			git commit -q -m "$$msg" || { echo "==> aborting: git commit failed for '$$msg' — staged changes are left as-is"; exit 1; }; \
			echo "==> committed: $$msg"; \
		fi; \
	}; \
	commit_group "Refresh CloudFormation schemas" \
		internal/service/cloudformation/schemas internal/provider/all_schemas.hcl; \
	commit_group "Regenerate resources and registrations" \
		'internal/aws/*_resource_gen.go' 'internal/aws/*_resource_gen_test.go' \
		internal/provider/registrations_gen.go internal/provider/import_examples_gen.json; \
	commit_group "Regenerate singular data sources" \
		'internal/aws/*_singular_data_source_gen.go' 'internal/aws/*_singular_data_source_gen_test.go'; \
	commit_group "Regenerate plural data sources" \
		'internal/aws/*_plural_data_source_gen.go' 'internal/aws/*_plural_data_source_gen_test.go'; \
	commit_group "Regenerate documentation and update changelog" \
		examples docs CHANGELOG.md version/VERSION; \
	leftover=$$(git status --porcelain -- \
		internal/service/cloudformation/schemas internal/provider internal/aws \
		examples docs CHANGELOG.md version/VERSION); \
	if [ -n "$$leftover" ]; then \
		echo "==> NOTE: changes remain in bigdiffer's output paths — commit by hand if they belong to this run:"; \
		printf '%s\n' "$$leftover" | sed 's/^/      /'; \
	fi

bigdiffer-test: prereq-go ## Run the bigdiffer tool's unit and full-corpus generation tests
	$(GO_VER) test ./internal/tools/bigdiffer/... -timeout 20m

test: prereq-go ## Run unit tests
	# -short: internal/tools/bigdiffer has a handful of tests that build a
	# real binary and drive a genuinely-slow real recursive-schema crash
	# (tens of seconds each) — they gate themselves on testing.Short() and
	# are already covered by .github/workflows/bigdiffer.yml's own 20m-
	# timeout job; this target's 5m timeout is shared with every other
	# package in the module and was never meant to also carry them.
	$(GO_VER) test $(TEST) $(TESTARGS) -short -timeout=5m

# make testacc PKG_NAME=internal/aws/logs TESTARGS='-run=TestAccAWSLogsLogGroup_basic'
testacc: prereq-go ## Run acceptance tests
	TF_ACC=1 $(GO_VER) test ./$(PKG_NAME) -v -count $(TEST_COUNT) -parallel $(ACCTEST_PARALLELISM) $(TESTARGS) -timeout $(ACCTEST_TIMEOUT)

lint: golangci-lint importlint ## Run all linters

golangci-lint: ## Run golangci-lint
	@echo "==> Checking source code with golangci-lint..."
	@golangci-lint run ./internal/...

importlint: ## Run importlint
	@echo "==> Checking source code with importlint..."
	@impi --local . --scheme stdThirdPartyLocal --ignore-generated=true ./...

modern-check: prereq-go ## [CI] Check for modern Go code
	@echo "==> Checking for modern Go code..."
	@$(GO_VER) run golang.org/x/tools/gopls/internal/analysis/modernize/cmd/modernize@v0.21.0 -test $(TEST)

modern: prereq-go ## Fix checks for modern Go code
	@echo "==> Fixing checks for modern Go code..."
	@$(GO_VER) run golang.org/x/tools/gopls/internal/analysis/modernize/cmd/modernize@v0.21.0 -fix -test $(TEST)

tools: prereq-go ## Install tools
	cd tools && $(GO_VER) install github.com/golangci/golangci-lint/v2/cmd/golangci-lint
	cd tools && $(GO_VER) install github.com/pavius/impi/cmd/impi
	cd tools && $(GO_VER) install github.com/hashicorp/terraform-plugin-docs/cmd/tfplugindocs
	cd tools && $(GO_VER) install golang.org/x/tools/cmd/goimports@latest
	cd tools && $(GO_VER) install github.com/YakDriver/copyplop

prereq-go: # If $(GO_VER) is not installed, install it
	@if ! type "$(GO_VER)" > /dev/null 2>&1 ; then \
		echo "make: $(GO_VER) not found" ; \
		echo "make: installing $(GO_VER)..." ; \
		echo "make: if you get an error, see https://go.dev/doc/manage-install to locally install various Go versions" ; \
		go install golang.org/dl/$(GO_VER)@latest ; \
		$(GO_VER) download ; \
		echo "make: $(GO_VER) ready" ; \
	fi

check-startup-errors: prereq-go ## Build with writeerrors tag and run terraform plan against a minimal data source config
	@echo "==> Installing provider with writeerrors tag..."
	$(GO_VER) install -tags writeerrors .
	@GOBIN="$$($(GO_VER) env GOPATH)/bin"; \
	REPO_ROOT="$$(pwd)"; \
	LOG_FILE="$$REPO_ROOT/.make-startup-errors.log"; \
	WORK_DIR=$$(mktemp -d); \
	trap 'rm -rf "$$WORK_DIR"' EXIT; \
	echo "==> Writing Terraform config to $$WORK_DIR"; \
	printf 'terraform {\n  required_providers {\n    awscc = {\n      source = "hashicorp/awscc"\n    }\n  }\n}\n\nprovider "awscc" {\n  region = "us-east-1"\n}\n\ndata "awscc_s3_bucket" "example" {\n  id = "my-example-bucket"\n}\n' > "$$WORK_DIR/main.tf"; \
	printf 'provider_installation {\n  dev_overrides {\n    "hashicorp/awscc" = "%s"\n  }\n  direct {}\n}\n' "$$GOBIN" > "$$WORK_DIR/terraform.rc"; \
	echo "==> Running terraform plan (errors logged to $$LOG_FILE)..."; \
	: > "$$LOG_FILE"; \
	cd "$$WORK_DIR" && RESOURCE_ERROR_LOG="$$LOG_FILE" TF_CLI_CONFIG_FILE="$$WORK_DIR/terraform.rc" terraform plan; \
	echo "==> resource_errors.log (if any):"; \
	cat "$$LOG_FILE" 2>/dev/null || echo "(no errors logged)"

smoke: prereq-go ## Run smoke tests
	@echo "make: Running smoke tests..."
	@echo "make: NOTE: All tests should pass. Error output for sdk.proto, \"Response contains error diagnostic\" can be ignored."
	@TF_LOG=ERROR make testacc PKG_NAME=internal/aws/logs TESTARGS='-run=TestAccAWSLogsLogGroup_\|TestAccAWSLogsLogGroupDataSource_' ACCTEST_PARALLELISM=3

newbranch: ## Create a new branch for schema updates
	@NEW_BRANCH="$$(date -u -I)-schema-updates"; \
	echo "==> Creating and switching to new branch $$NEW_BRANCH"; \
	git checkout -b $$NEW_BRANCH

.PHONY: all
.PHONY: bigdiffer-check
.PHONY: bigdiffer-commit
.PHONY: bigdiffer-docs
.PHONY: bigdiffer-lint
.PHONY: bigdiffer-reconcile
.PHONY: bigdiffer-recheck
.PHONY: bigdiffer-sync
.PHONY: bigdiffer-test
.PHONY: build
.PHONY: check-startup-error
.PHONY: default
.PHONY: golangci-lint
.PHONY: help
.PHONY: importlint
.PHONY: lint
.PHONY: modern
.PHONY: modern-check
.PHONY: newbranch
.PHONY: smoke
.PHONY: test
.PHONY: testacc
.PHONY: tools
