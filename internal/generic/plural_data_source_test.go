// Copyright IBM Corp. 2021, 2026
// SPDX-License-Identifier: MPL-2.0

package generic

import (
	"context"
	"errors"
	"testing"

	"github.com/aws/aws-sdk-go-v2/aws"
	"github.com/aws/aws-sdk-go-v2/service/cloudcontrol"
	cctypes "github.com/aws/aws-sdk-go-v2/service/cloudcontrol/types"
	"github.com/aws/smithy-go/middleware"
	"github.com/hashicorp/terraform-plugin-framework/datasource"
	"github.com/hashicorp/terraform-plugin-framework/datasource/schema"
	fwtypes "github.com/hashicorp/terraform-plugin-framework/types"
	"github.com/hashicorp/terraform-plugin-go/tftypes"
)

func TestGetCloudControlResourceDescriptionsValue(t *testing.T) {
	t.Parallel()

	idsType := tftypes.Set{ElementType: tftypes.String}

	testCases := map[string]struct {
		descriptions []cctypes.ResourceDescription
		wantIDs      []tftypes.Value
	}{
		"nil descriptions": {
			descriptions: nil,
			wantIDs:      []tftypes.Value{},
		},
		"empty descriptions": {
			descriptions: []cctypes.ResourceDescription{},
			wantIDs:      []tftypes.Value{},
		},
		"populated descriptions": {
			descriptions: []cctypes.ResourceDescription{
				{Identifier: aws.String("id-1")},
				{Identifier: aws.String("id-2")},
			},
			wantIDs: []tftypes.Value{
				tftypes.NewValue(tftypes.String, "id-1"),
				tftypes.NewValue(tftypes.String, "id-2"),
			},
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			got := GetCloudControlResourceDescriptionsValue("us-west-2", testCase.descriptions)

			want := tftypes.NewValue(tftypes.Object{
				AttributeTypes: map[string]tftypes.Type{
					"id":  tftypes.String,
					"ids": idsType,
				},
			}, map[string]tftypes.Value{
				"id":  tftypes.NewValue(tftypes.String, "us-west-2"),
				"ids": tftypes.NewValue(idsType, testCase.wantIDs),
			})

			if !got.Equal(want) {
				t.Errorf("got %v, want %v", got, want)
			}
		})
	}
}

// TestGenericPluralDataSourceRead exercises the Read path end-to-end against a
// stubbed Cloud Control client to guard the empty-result behavior: a list with
// no matching resources must produce a successful read with an empty ids set,
// while any other API error must still surface as an error diagnostic.
func TestGenericPluralDataSourceRead(t *testing.T) {
	t.Parallel()

	testCases := map[string]struct {
		output    *cloudcontrol.ListResourcesOutput
		apiErr    error
		wantError bool
		wantIDs   []tftypes.Value
	}{
		"no matching resources": {
			output:    &cloudcontrol.ListResourcesOutput{},
			wantError: false,
			wantIDs:   []tftypes.Value{},
		},
		"matching resources": {
			output: &cloudcontrol.ListResourcesOutput{
				ResourceDescriptions: []cctypes.ResourceDescription{
					{Identifier: aws.String("id-1")},
				},
			},
			wantError: false,
			wantIDs: []tftypes.Value{
				tftypes.NewValue(tftypes.String, "id-1"),
			},
		},
		"api error": {
			apiErr:    errors.New("AccessDenied"),
			wantError: true,
		},
	}

	for name, testCase := range testCases {
		t.Run(name, func(t *testing.T) {
			t.Parallel()

			pd := newTestPluralDataSource(stubCloudControlClient(testCase.output, testCase.apiErr))

			var response datasource.ReadResponse
			pd.Read(context.Background(), datasource.ReadRequest{}, &response)

			if got := response.Diagnostics.HasError(); got != testCase.wantError {
				t.Fatalf("Diagnostics.HasError() = %t, want %t (%v)", got, testCase.wantError, response.Diagnostics)
			}

			if testCase.wantError {
				return
			}

			idsType := tftypes.Set{ElementType: tftypes.String}
			want := tftypes.NewValue(tftypes.Object{
				AttributeTypes: map[string]tftypes.Type{
					"id":  tftypes.String,
					"ids": idsType,
				},
			}, map[string]tftypes.Value{
				"id":  tftypes.NewValue(tftypes.String, "us-west-2"),
				"ids": tftypes.NewValue(idsType, testCase.wantIDs),
			})

			if !response.State.Raw.Equal(want) {
				t.Errorf("State.Raw = %v, want %v", response.State.Raw, want)
			}
		})
	}
}

func newTestPluralDataSource(client *cloudcontrol.Client) *genericPluralDataSource {
	pd := &genericPluralDataSource{
		provider: stubProvider{client: client},
	}
	pd.cfTypeName = "AWS::Example::Thing"
	pd.tfTypeName = "awscc_example_things"
	pd.tfSchema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"id": schema.StringAttribute{
				Computed: true,
			},
			"ids": schema.SetAttribute{
				ElementType: fwtypes.StringType,
				Computed:    true,
			},
		},
	}

	return pd
}

// stubCloudControlClient returns a Cloud Control client whose ListResources call
// is short-circuited with the supplied output or error, so no AWS credentials,
// endpoint resolution, or network access are required.
func stubCloudControlClient(output *cloudcontrol.ListResourcesOutput, apiErr error) *cloudcontrol.Client {
	return cloudcontrol.New(cloudcontrol.Options{
		Region: "us-west-2",
		APIOptions: []func(*middleware.Stack) error{
			func(stack *middleware.Stack) error {
				return stack.Initialize.Add(
					middleware.InitializeMiddlewareFunc("stubListResources", func(ctx context.Context, in middleware.InitializeInput, next middleware.InitializeHandler) (middleware.InitializeOutput, middleware.Metadata, error) {
						return middleware.InitializeOutput{Result: output}, middleware.Metadata{}, apiErr
					}),
					middleware.Before,
				)
			},
		},
	})
}

// stubProvider is a tfcloudcontrol.Provider backed by a stubbed client.
type stubProvider struct {
	client *cloudcontrol.Client
}

func (p stubProvider) AccountID(context.Context) string { return "123456789012" }

func (p stubProvider) CloudControlAPIClient(context.Context) *cloudcontrol.Client { return p.client }

func (p stubProvider) PartitionID(context.Context) string { return "aws" }

func (p stubProvider) Region(context.Context) string { return "us-west-2" }

func (p stubProvider) RegisterLogger(ctx context.Context) context.Context { return ctx }

func (p stubProvider) RoleARN(context.Context) string { return "" }
