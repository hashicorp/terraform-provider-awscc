---
page_title: "awscc_sagemaker_cluster Resource - terraform-provider-awscc"
subcategory: ""
description: |-
  Resource Type definition for AWS::SageMaker::Cluster
---

# awscc_sagemaker_cluster (Resource)

Resource Type definition for AWS::SageMaker::Cluster

## Example Usage

### Basic usage
To create a SageMaker HyperPod Cluster resource. You can find some of the lifecycle scripts at https://github.com/aws-samples/awsome-distributed-training/tree/main/1.architectures/5.sagemaker-hyperpod/LifecycleScripts/base-config.

```terraform
resource "awscc_sagemaker_cluster" "example" {
  cluster_name = "example"
  instance_groups = [
    {
      execution_role      = awscc_iam_role.example.arn
      instance_count      = 1
      instance_type       = "ml.c5.2xlarge"
      instance_group_name = "example"
      life_cycle_config = {
        source_s3_uri = "s3://${aws_s3_bucket.example.id}/config/"
        on_create     = "on_create_noop.sh"
      }
      instance_storage_configs = [{
        ebs_volume_config = {
          volume_size_in_gb = 30
        }
      }]
    }
  ]

  tags = [{
    key   = "ModifiedBy"
    value = "AWSCC"
  }]

}

resource "aws_s3_bucket" "example" {
  bucket = "example"
}

resource "aws_s3_object" "script" {
  bucket = aws_s3_bucket.example.id
  key    = "config/on_create_noop.sh"
  source = "on_create_noop.sh"
}

resource "aws_s3_object" "params" {
  bucket = aws_s3_bucket.example.id
  key    = "config/provisioning_parameters.json"
  source = "provisioning_parameters.json"
}
```

### EKS orchestrator
To create a SageMaker HyperPod Cluster resource with an existing EKS cluster as the orchestrator.

```terraform
resource "awscc_sagemaker_cluster" "this" {
  cluster_name = "example"
  instance_groups = [
    {
      execution_role      = awscc_iam_role.example.arn
      instance_count      = 1
      instance_type       = "ml.c5.2xlarge"
      instance_group_name = "example"
      life_cycle_config = {
        source_s3_uri = "s3://${aws_s3_bucket.this.id}/config/"
        on_create     = "on_create_noop.sh"
      }
    }
  ]
  orchestrator = {
    eks = {
      cluster_arn = "arn:${data.aws_partition.current.partition}:eks:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:cluster/hyperpod-eks-example"
    }
  }
  vpc_config = {
    security_group_ids = [var.sg_id]
    subnets            = [var.subnet_id]
  }

  tags = [{
    key   = "ModifiedBy"
    value = "AWSCC"
  }]

}

resource "aws_s3_bucket" "example" {
  bucket = "example"
}

resource "aws_s3_object" "script" {
  bucket = aws_s3_bucket.example.id
  key    = "config/on_create_noop.sh"
  source = "on_create_noop.sh"
}

resource "aws_s3_object" "params" {
  bucket = aws_s3_bucket.example.id
  key    = "config/provisioning_parameters.json"
  source = "provisioning_parameters.json"
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}
data "aws_partition" "current" {}
```

### EKS with Karpenter Autoscaling
To create a SageMaker HyperPod Cluster with EKS orchestration and Karpenter-based autoscaling enabled.

```terraform
resource "awscc_sagemaker_cluster" "hyperpod_autoscaling" {
  cluster_name = "hyperpod-eks-autoscaling"

  instance_groups = [
    {
      execution_role      = awscc_iam_role.execution.arn
      instance_count      = 1
      instance_type       = "ml.c5.xlarge"
      instance_group_name = "system"
      life_cycle_config = {
        source_s3_uri = "s3://${aws_s3_bucket.lifecycle.id}/config/"
        on_create     = "on_create.sh"
      }
    },
    {
      execution_role      = awscc_iam_role.execution.arn
      instance_count      = 0
      instance_type       = "ml.c5.xlarge"
      instance_group_name = "auto-c5-az1"
      life_cycle_config = {
        source_s3_uri = "s3://${aws_s3_bucket.lifecycle.id}/config/"
        on_create     = "on_create.sh"
      }
    },
    {
      execution_role      = awscc_iam_role.execution.arn
      instance_count      = 0
      instance_type       = "ml.c5.4xlarge"
      instance_group_name = "auto-c5-4xaz2"
      life_cycle_config = {
        source_s3_uri = "s3://${aws_s3_bucket.lifecycle.id}/config/"
        on_create     = "on_create.sh"
      }
      override_vpc_config = {
        security_group_ids = [var.security_group_id]
        subnets            = [var.subnet_2]
      }
    }
  ]

  orchestrator = {
    eks = {
      cluster_arn = var.eks_cluster_arn
    }
  }

  vpc_config = {
    security_group_ids = [var.security_group_id]
    subnets            = [var.subnet_1]
  }

  cluster_role = awscc_iam_role.cluster.arn

  auto_scaling = {
    mode             = "Enable"
    auto_scaler_type = "Karpenter"
  }

  node_provisioning_mode = "Continuous"

  tags = [{
    key   = "Environment"
    value = "Development"
    }, {
    key   = "AutoScaling"
    value = "Enabled"
  }]
}

# IAM Role for Karpenter Autoscaling
resource "awscc_iam_role" "cluster" {
  role_name = "SageMakerHyperPodKarpenterRole"
  assume_role_policy_document = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = ["hyperpod.sagemaker.amazonaws.com"]
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  policies = [
    {
      policy_name = "SageMakerHyperPodKarpenterPolicy"
      policy_document = jsonencode({
        Version = "2012-10-17"
        Statement = [
          {
            Effect = "Allow"
            Action = [
              "sagemaker:BatchAddClusterNodes",
              "sagemaker:BatchDeleteClusterNodes"
            ]
            Resource = "arn:aws:sagemaker:*:*:cluster/*"
            Condition = {
              StringEquals = {
                "aws:ResourceAccount" = "$${aws:PrincipalAccount}"
              }
            }
          },
          {
            Effect = "Allow"
            Action = [
              "kms:CreateGrant",
              "kms:DescribeKey"
            ]
            Resource = "arn:aws:kms:*:*:key/*"
            Condition = {
              StringLike = {
                "kms:ViaService" = "sagemaker.*.amazonaws.com"
              }
              Bool = {
                "kms:GrantIsForAWSResource" = "true"
              }
              "ForAllValues:StringEquals" = {
                "kms:GrantOperations" = [
                  "CreateGrant",
                  "Decrypt",
                  "DescribeKey",
                  "GenerateDataKeyWithoutPlaintext",
                  "ReEncryptTo",
                  "ReEncryptFrom",
                  "RetireGrant"
                ]
              }
            }
          }
        ]
      })
    }
  ]
}

resource "awscc_iam_role" "execution" {
  role_name = "SageMakerHyperPodExecutionRole"
  assume_role_policy_document = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = ["sagemaker.amazonaws.com"]
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSageMakerFullAccess"
  ]
}

resource "aws_s3_bucket" "lifecycle" {
  bucket = "sagemaker-hyperpod-lifecycle-${random_id.bucket_suffix.hex}"
}

resource "aws_s3_object" "script" {
  bucket  = aws_s3_bucket.lifecycle.id
  key     = "config/on_create.sh"
  content = "#!/bin/bash\necho 'HyperPod node initialization complete'"
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

variable "eks_cluster_arn" {
  description = "ARN of the EKS cluster"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID for the cluster"
  type        = string
}

variable "subnet_1" {
  description = "First subnet ID"
  type        = string
}

variable "subnet_2" {
  description = "Second subnet ID"
  type        = string
}
```

<!-- schema generated by tfplugindocs -->
## Schema

### Optional

- `auto_scaling` (Attributes) Configuration for cluster auto-scaling (see [below for nested schema](#nestedatt--auto_scaling))
- `cluster_name` (String) The name of the HyperPod Cluster.
- `cluster_role` (String) The cluster role for the autoscaler to assume.
- `instance_groups` (Attributes List) The instance groups of the SageMaker HyperPod cluster. (see [below for nested schema](#nestedatt--instance_groups))
- `node_provisioning_mode` (String) Determines the scaling strategy for the SageMaker HyperPod cluster. When set to 'Continuous', enables continuous scaling which dynamically manages node provisioning. If the parameter is omitted, uses the standard scaling approach in previous release.
- `node_recovery` (String) If node auto-recovery is set to true, faulty nodes will be replaced or rebooted when a failure is detected. If set to false, nodes will be labelled when a fault is detected.
- `orchestrator` (Attributes) Specifies parameter(s) specific to the orchestrator, e.g. specify the EKS cluster or Slurm configuration. (see [below for nested schema](#nestedatt--orchestrator))
- `restricted_instance_groups` (Attributes List) The restricted instance groups of the SageMaker HyperPod cluster. (see [below for nested schema](#nestedatt--restricted_instance_groups))
- `restricted_instance_groups_config` (Attributes) The cluster-level configuration for restricted instance groups, including shared environment settings for inter-RIG communication and FSx Lustre sharing. (see [below for nested schema](#nestedatt--restricted_instance_groups_config))
- `tags` (Attributes Set) Custom tags for managing the SageMaker HyperPod cluster as an AWS resource. You can add tags to your cluster in the same way you add them in other AWS services that support tagging. (see [below for nested schema](#nestedatt--tags))
- `tiered_storage_config` (Attributes) Configuration for tiered storage in the SageMaker HyperPod cluster. (see [below for nested schema](#nestedatt--tiered_storage_config))
- `vpc_config` (Attributes) Specifies an Amazon Virtual Private Cloud (VPC) that your SageMaker jobs, hosted models, and compute resources have access to. You can control access to and from your resources by configuring a VPC. (see [below for nested schema](#nestedatt--vpc_config))

### Read-Only

- `cluster_arn` (String) The Amazon Resource Name (ARN) of the HyperPod Cluster.
- `cluster_status` (String) The status of the HyperPod Cluster.
- `creation_time` (String) The time at which the HyperPod cluster was created.
- `failure_message` (String) The failure message of the HyperPod Cluster.
- `id` (String) Uniquely identifies the resource.

<a id="nestedatt--auto_scaling"></a>
### Nested Schema for `auto_scaling`

Optional:

- `auto_scaler_type` (String) The type of auto-scaler to use
- `mode` (String) The auto-scaling mode for the cluster


<a id="nestedatt--instance_groups"></a>
### Nested Schema for `instance_groups`

Optional:

- `auto_patch_config` (Attributes) The configuration for automatic patching of the instance group. Enables workload-aware, patch-level AMI updates. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config))
- `capacity_requirements` (Attributes) Specifies the capacity requirements configuration for an instance group (see [below for nested schema](#nestedatt--instance_groups--capacity_requirements))
- `current_count` (Number) The number of instances that are currently in the instance group of a SageMaker HyperPod cluster.
- `deployment_config` (Attributes) The deployment configuration that SageMaker uses to update the instance group when its ImageId or ImageReleaseVersion changes in a stack update. It is passed to the UpdateClusterSoftware call, which then updates instances in batches and can roll back on CloudWatch alarms. Without it, all instances in the group are updated at once. Instance groups whose AMI changes in the same stack update must use the same DeploymentConfig. Not applied when the cluster or instance group is created. (see [below for nested schema](#nestedatt--instance_groups--deployment_config))
- `execution_role` (String) The execution role for the instance group to assume.
- `image_id` (String) AMI Id to be used for launching EC2 instances - HyperPodPublicAmiId or CustomAmiId
- `image_release_version` (String) The version of the HyperPod-managed AMI for the instance group, in semantic version format MAJOR.MINOR.PATCH (for example, 1.2.3). Supported only for EKS-orchestrated clusters. If omitted at creation, the latest available version is used (or the version of an existing same-architecture instance group when adding a group). Changing this value on an existing instance group triggers a software update via UpdateClusterSoftware. Automatic patching (AutoPatchConfig) and out-of-band software updates can advance the running version past this value; CloudFormation does not revert such changes and may report the property as drifted. Only an explicit change to this value in the template triggers an update.
- `instance_count` (Number) The number of instances you specified to add to the instance group of a SageMaker HyperPod cluster.
- `instance_group_name` (String) The name of the instance group of a SageMaker HyperPod cluster.
- `instance_requirements` (Attributes) The instance requirements for the instance group. Specifies a list of instance types that can be used. (see [below for nested schema](#nestedatt--instance_groups--instance_requirements))
- `instance_storage_configs` (Attributes List) The instance storage configuration for the instance group. (see [below for nested schema](#nestedatt--instance_groups--instance_storage_configs))
- `instance_type` (String) The instance type of the instance group of a SageMaker HyperPod cluster.
- `kubernetes_config` (Attributes) Kubernetes configuration for cluster nodes including labels and taints. (see [below for nested schema](#nestedatt--instance_groups--kubernetes_config))
- `life_cycle_config` (Attributes) The lifecycle configuration for a SageMaker HyperPod cluster. When omitted, the instance group uses Bootstrap mode. When provided with SourceS3Uri and OnCreate, uses Customer Managed mode. When provided with SourceS3Uri and OnInitComplete, uses Extended mode. (see [below for nested schema](#nestedatt--instance_groups--life_cycle_config))
- `min_instance_count` (Number) The minimum number of instances required for the instance group to be InService. MinInstanceCount must be less than or equal to InstanceCount.
- `network_interface` (Attributes) Specifies the network interface configuration for the instance group. (see [below for nested schema](#nestedatt--instance_groups--network_interface))
- `on_start_deep_health_checks` (List of String) Nodes will undergo advanced stress test to detect and replace faulty instances, based on the type of deep health check(s) passed in.
- `override_vpc_config` (Attributes) Specifies an Amazon Virtual Private Cloud (VPC) that your SageMaker jobs, hosted models, and compute resources have access to. You can control access to and from your resources by configuring a VPC. (see [below for nested schema](#nestedatt--instance_groups--override_vpc_config))
- `scheduled_update_config` (Attributes) The configuration object of the schedule that SageMaker follows when updating the AMI. (see [below for nested schema](#nestedatt--instance_groups--scheduled_update_config))
- `slurm_config` (Attributes) Slurm configuration for the instance group. (see [below for nested schema](#nestedatt--instance_groups--slurm_config))
- `threads_per_core` (Number) The number you specified to TreadsPerCore in CreateCluster for enabling or disabling multithreading. For instance types that support multithreading, you can specify 1 for disabling multithreading and 2 for enabling multithreading.
- `training_plan_arn` (String) The Amazon Resource Name (ARN) of the training plan to use for this cluster instance group. For more information about how to reserve GPU capacity for your SageMaker HyperPod clusters using Amazon SageMaker Training Plan, see CreateTrainingPlan.

<a id="nestedatt--instance_groups--auto_patch_config"></a>
### Nested Schema for `instance_groups.auto_patch_config`

Optional:

- `deployment_config` (Attributes) The configuration to use when updating the AMI versions. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--deployment_config))
- `drain_policy` (Attributes) Specifies how pods are evicted from an instance before it is patched with the DrainFirst strategy. Valid only when PatchingStrategy is DrainFirst. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--drain_policy))
- `idle_wait_window_in_seconds` (Number) The maximum time, in seconds, that automatic patching waits for instances to become idle after a scheduled patch starts. Applies only to the WhenIdle and WhenAllIdle strategies. The default is 86400 (24 hours).
- `patch_schedule` (Attributes) The schedule configuration for automatic patching. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--patch_schedule))
- `patching_strategy` (String) The patching strategy that determines when and how instances are patched. WhenIdle patches instances as they become idle. WhenAllIdle patches all instances when they are all idle. DrainFirst evicts the running pods and then patches instances in batches; it requires MaximumBatchSize in DeploymentConfig and is available only for clusters that use Amazon EKS as the orchestrator.

<a id="nestedatt--instance_groups--auto_patch_config--deployment_config"></a>
### Nested Schema for `instance_groups.auto_patch_config.deployment_config`

Optional:

- `auto_rollback_configuration` (Attributes List) An array that contains the alarms that SageMaker monitors to know whether to roll back the AMI update. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--deployment_config--auto_rollback_configuration))
- `rolling_update_policy` (Attributes) The policy that SageMaker uses when updating the AMI versions of the cluster. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--deployment_config--rolling_update_policy))
- `wait_interval_in_seconds` (Number) The duration in seconds that SageMaker waits before updating more instances in the cluster.

<a id="nestedatt--instance_groups--auto_patch_config--deployment_config--auto_rollback_configuration"></a>
### Nested Schema for `instance_groups.auto_patch_config.deployment_config.auto_rollback_configuration`

Optional:

- `alarm_name` (String) The name of the alarm.


<a id="nestedatt--instance_groups--auto_patch_config--deployment_config--rolling_update_policy"></a>
### Nested Schema for `instance_groups.auto_patch_config.deployment_config.rolling_update_policy`

Optional:

- `maximum_batch_size` (Attributes) The configuration of the size measurements of the AMI update. Using this configuration, you can specify whether SageMaker should update your instance group by an amount or percentage of instances. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--deployment_config--rolling_update_policy--maximum_batch_size))
- `rollback_maximum_batch_size` (Attributes) The configuration of the size measurements of the AMI update. Using this configuration, you can specify whether SageMaker should update your instance group by an amount or percentage of instances. (see [below for nested schema](#nestedatt--instance_groups--auto_patch_config--deployment_config--rolling_update_policy--rollback_maximum_batch_size))

<a id="nestedatt--instance_groups--auto_patch_config--deployment_config--rolling_update_policy--maximum_batch_size"></a>
### Nested Schema for `instance_groups.auto_patch_config.deployment_config.rolling_update_policy.maximum_batch_size`

Optional:

- `type` (String) Specifies whether SageMaker should process the update by amount or percentage of instances.
- `value` (Number) Specifies the amount or percentage of instances SageMaker updates at a time.


<a id="nestedatt--instance_groups--auto_patch_config--deployment_config--rolling_update_policy--rollback_maximum_batch_size"></a>
### Nested Schema for `instance_groups.auto_patch_config.deployment_config.rolling_update_policy.rollback_maximum_batch_size`

Optional:

- `type` (String) Specifies whether SageMaker should process the update by amount or percentage of instances.
- `value` (Number) Specifies the amount or percentage of instances SageMaker updates at a time.




<a id="nestedatt--instance_groups--auto_patch_config--drain_policy"></a>
### Nested Schema for `instance_groups.auto_patch_config.drain_policy`

Optional:

- `drain_timeout_in_seconds` (Number) The maximum time, in seconds, to wait for the pods on an instance to drain. The default is 3600 (1 hour).
- `on_drain_timeout` (String) The action to take if the pods on an instance don't drain within DrainTimeoutInSeconds. Skip leaves the instance on the previous AMI version. Force deletes the remaining pods without respecting Pod Disruption Budgets, and then patches the instance. The default is Skip.


<a id="nestedatt--instance_groups--auto_patch_config--patch_schedule"></a>
### Nested Schema for `instance_groups.auto_patch_config.patch_schedule`

Optional:

- `next_patch_date` (String) The date and time of the next scheduled patch, set by the system when a patch AMI is detected.



<a id="nestedatt--instance_groups--capacity_requirements"></a>
### Nested Schema for `instance_groups.capacity_requirements`

Optional:

- `on_demand` (String) Options for OnDemand capacity
- `spot` (String) Options for Spot capacity


<a id="nestedatt--instance_groups--deployment_config"></a>
### Nested Schema for `instance_groups.deployment_config`

Optional:

- `auto_rollback_configuration` (Attributes List) An array that contains the alarms that SageMaker monitors to know whether to roll back the AMI update. (see [below for nested schema](#nestedatt--instance_groups--deployment_config--auto_rollback_configuration))
- `rolling_update_policy` (Attributes) The policy that SageMaker uses when updating the AMI versions of the cluster. (see [below for nested schema](#nestedatt--instance_groups--deployment_config--rolling_update_policy))
- `wait_interval_in_seconds` (Number) The duration in seconds that SageMaker waits before updating more instances in the cluster.

<a id="nestedatt--instance_groups--deployment_config--auto_rollback_configuration"></a>
### Nested Schema for `instance_groups.deployment_config.auto_rollback_configuration`

Optional:

- `alarm_name` (String) The name of the alarm.


<a id="nestedatt--instance_groups--deployment_config--rolling_update_policy"></a>
### Nested Schema for `instance_groups.deployment_config.rolling_update_policy`

Optional:

- `maximum_batch_size` (Attributes) The configuration of the size measurements of the AMI update. Using this configuration, you can specify whether SageMaker should update your instance group by an amount or percentage of instances. (see [below for nested schema](#nestedatt--instance_groups--deployment_config--rolling_update_policy--maximum_batch_size))
- `rollback_maximum_batch_size` (Attributes) The configuration of the size measurements of the AMI update. Using this configuration, you can specify whether SageMaker should update your instance group by an amount or percentage of instances. (see [below for nested schema](#nestedatt--instance_groups--deployment_config--rolling_update_policy--rollback_maximum_batch_size))

<a id="nestedatt--instance_groups--deployment_config--rolling_update_policy--maximum_batch_size"></a>
### Nested Schema for `instance_groups.deployment_config.rolling_update_policy.maximum_batch_size`

Optional:

- `type` (String) Specifies whether SageMaker should process the update by amount or percentage of instances.
- `value` (Number) Specifies the amount or percentage of instances SageMaker updates at a time.


<a id="nestedatt--instance_groups--deployment_config--rolling_update_policy--rollback_maximum_batch_size"></a>
### Nested Schema for `instance_groups.deployment_config.rolling_update_policy.rollback_maximum_batch_size`

Optional:

- `type` (String) Specifies whether SageMaker should process the update by amount or percentage of instances.
- `value` (Number) Specifies the amount or percentage of instances SageMaker updates at a time.




<a id="nestedatt--instance_groups--instance_requirements"></a>
### Nested Schema for `instance_groups.instance_requirements`

Optional:

- `instance_types` (List of String) A list of instance types that can be used for this instance group.


<a id="nestedatt--instance_groups--instance_storage_configs"></a>
### Nested Schema for `instance_groups.instance_storage_configs`

Optional:

- `ebs_volume_config` (Attributes) Defines the configuration for attaching additional Amazon Elastic Block Store (EBS) volumes to the instances in the SageMaker HyperPod cluster instance group. The additional EBS volume is attached to each instance within the SageMaker HyperPod cluster instance group and mounted to /opt/sagemaker. (see [below for nested schema](#nestedatt--instance_groups--instance_storage_configs--ebs_volume_config))
- `fsx_lustre_config` (Attributes) Configuration for mounting an Amazon FSx Lustre file system to the instances in the SageMaker HyperPod cluster instance group. (see [below for nested schema](#nestedatt--instance_groups--instance_storage_configs--fsx_lustre_config))
- `fsx_open_zfs_config` (Attributes) Configuration for mounting an Amazon FSx OpenZFS file system to the instances in the SageMaker HyperPod cluster instance group. (see [below for nested schema](#nestedatt--instance_groups--instance_storage_configs--fsx_open_zfs_config))

<a id="nestedatt--instance_groups--instance_storage_configs--ebs_volume_config"></a>
### Nested Schema for `instance_groups.instance_storage_configs.ebs_volume_config`

Optional:

- `root_volume` (Boolean)
- `volume_kms_key_id` (String)
- `volume_size_in_gb` (Number) The size in gigabytes (GB) of the additional EBS volume to be attached to the instances in the SageMaker HyperPod cluster instance group. The additional EBS volume is attached to each instance within the SageMaker HyperPod cluster instance group and mounted to /opt/sagemaker.


<a id="nestedatt--instance_groups--instance_storage_configs--fsx_lustre_config"></a>
### Nested Schema for `instance_groups.instance_storage_configs.fsx_lustre_config`

Optional:

- `dns_name` (String) The DNS name of the FSx for Lustre file system.
- `mount_name` (String) The mount name of the FSx for Lustre file system.
- `mount_path` (String) The mount path for the FSx for Lustre file system.


<a id="nestedatt--instance_groups--instance_storage_configs--fsx_open_zfs_config"></a>
### Nested Schema for `instance_groups.instance_storage_configs.fsx_open_zfs_config`

Optional:

- `dns_name` (String) The DNS name of the FSx for OpenZFS file system.
- `mount_path` (String) The mount path for the FSx for OpenZFS file system.



<a id="nestedatt--instance_groups--kubernetes_config"></a>
### Nested Schema for `instance_groups.kubernetes_config`

Optional:

- `labels` (Map of String) A map of Kubernetes labels to apply to cluster nodes.
- `taints` (Attributes List) A list of Kubernetes taints to apply to cluster nodes. Maximum of 50 taints. (see [below for nested schema](#nestedatt--instance_groups--kubernetes_config--taints))

<a id="nestedatt--instance_groups--kubernetes_config--taints"></a>
### Nested Schema for `instance_groups.kubernetes_config.taints`

Optional:

- `effect` (String) The effect of the taint.
- `key` (String) The key of the taint.
- `value` (String) The value of the taint.



<a id="nestedatt--instance_groups--life_cycle_config"></a>
### Nested Schema for `instance_groups.life_cycle_config`

Optional:

- `on_create` (String) The file name of the entrypoint script of lifecycle scripts under SourceS3Uri. This entrypoint script runs during cluster creation. Mutually exclusive with OnInitComplete.
- `on_init_complete` (String) The file name of the extension script under SourceS3Uri. This script runs after HyperPod configures the default software on the instance. Mutually exclusive with OnCreate.
- `source_s3_uri` (String) An Amazon S3 bucket path where your lifecycle scripts are stored.


<a id="nestedatt--instance_groups--network_interface"></a>
### Nested Schema for `instance_groups.network_interface`

Optional:

- `interface_type` (String) The type of network interface.


<a id="nestedatt--instance_groups--override_vpc_config"></a>
### Nested Schema for `instance_groups.override_vpc_config`

Optional:

- `security_group_ids` (List of String) The VPC security group IDs, in the form sg-xxxxxxxx. Specify the security groups for the VPC that is specified in the Subnets field.
- `subnets` (List of String) The ID of the subnets in the VPC to which you want to connect your training job or model.


<a id="nestedatt--instance_groups--scheduled_update_config"></a>
### Nested Schema for `instance_groups.scheduled_update_config`

Optional:

- `deployment_config` (Attributes) The configuration to use when updating the AMI versions. (see [below for nested schema](#nestedatt--instance_groups--scheduled_update_config--deployment_config))
- `schedule_expression` (String) A cron expression that specifies the schedule that SageMaker follows when updating the AMI.

<a id="nestedatt--instance_groups--scheduled_update_config--deployment_config"></a>
### Nested Schema for `instance_groups.scheduled_update_config.deployment_config`

Optional:

- `auto_rollback_configuration` (Attributes List) An array that contains the alarms that SageMaker monitors to know whether to roll back the AMI update. (see [below for nested schema](#nestedatt--instance_groups--scheduled_update_config--deployment_config--auto_rollback_configuration))
- `rolling_update_policy` (Attributes) The policy that SageMaker uses when updating the AMI versions of the cluster. (see [below for nested schema](#nestedatt--instance_groups--scheduled_update_config--deployment_config--rolling_update_policy))
- `wait_interval_in_seconds` (Number) The duration in seconds that SageMaker waits before updating more instances in the cluster.

<a id="nestedatt--instance_groups--scheduled_update_config--deployment_config--auto_rollback_configuration"></a>
### Nested Schema for `instance_groups.scheduled_update_config.deployment_config.auto_rollback_configuration`

Optional:

- `alarm_name` (String) The name of the alarm.


<a id="nestedatt--instance_groups--scheduled_update_config--deployment_config--rolling_update_policy"></a>
### Nested Schema for `instance_groups.scheduled_update_config.deployment_config.rolling_update_policy`

Optional:

- `maximum_batch_size` (Attributes) The configuration of the size measurements of the AMI update. Using this configuration, you can specify whether SageMaker should update your instance group by an amount or percentage of instances. (see [below for nested schema](#nestedatt--instance_groups--scheduled_update_config--deployment_config--rolling_update_policy--maximum_batch_size))
- `rollback_maximum_batch_size` (Attributes) The configuration of the size measurements of the AMI update. Using this configuration, you can specify whether SageMaker should update your instance group by an amount or percentage of instances. (see [below for nested schema](#nestedatt--instance_groups--scheduled_update_config--deployment_config--rolling_update_policy--rollback_maximum_batch_size))

<a id="nestedatt--instance_groups--scheduled_update_config--deployment_config--rolling_update_policy--maximum_batch_size"></a>
### Nested Schema for `instance_groups.scheduled_update_config.deployment_config.rolling_update_policy.maximum_batch_size`

Optional:

- `type` (String) Specifies whether SageMaker should process the update by amount or percentage of instances.
- `value` (Number) Specifies the amount or percentage of instances SageMaker updates at a time.


<a id="nestedatt--instance_groups--scheduled_update_config--deployment_config--rolling_update_policy--rollback_maximum_batch_size"></a>
### Nested Schema for `instance_groups.scheduled_update_config.deployment_config.rolling_update_policy.rollback_maximum_batch_size`

Optional:

- `type` (String) Specifies whether SageMaker should process the update by amount or percentage of instances.
- `value` (Number) Specifies the amount or percentage of instances SageMaker updates at a time.





<a id="nestedatt--instance_groups--slurm_config"></a>
### Nested Schema for `instance_groups.slurm_config`

Optional:

- `node_type` (String) The type of Slurm node for this instance group.
- `partition_names` (List of String) The Slurm partitions that this instance group belongs to. Maximum of 1 partition.



<a id="nestedatt--orchestrator"></a>
### Nested Schema for `orchestrator`

Optional:

- `eks` (Attributes) Specifies parameter(s) related to EKS as orchestrator, e.g. the EKS cluster nodes will attach to, (see [below for nested schema](#nestedatt--orchestrator--eks))
- `slurm` (Attributes) Specifies parameter(s) related to Slurm as orchestrator. (see [below for nested schema](#nestedatt--orchestrator--slurm))

<a id="nestedatt--orchestrator--eks"></a>
### Nested Schema for `orchestrator.eks`

Optional:

- `cluster_arn` (String) The ARN of the EKS cluster, such as arn:aws:eks:us-west-2:123456789012:cluster/my-eks-cluster


<a id="nestedatt--orchestrator--slurm"></a>
### Nested Schema for `orchestrator.slurm`

Optional:

- `accounting_database` (Attributes) External MySQL-compatible accounting database that a Slurm cluster's slurmdbd connects to. Database credentials are supplied out-of-band through the referenced Secrets Manager secret. Supported only with Continuous node provisioning. (see [below for nested schema](#nestedatt--orchestrator--slurm--accounting_database))
- `slurm_config_strategy` (String) The strategy for managing Slurm configuration on the cluster.

<a id="nestedatt--orchestrator--slurm--accounting_database"></a>
### Nested Schema for `orchestrator.slurm.accounting_database`

Optional:

- `endpoint` (String) Hostname or endpoint of the accounting database, such as an RDS endpoint.
- `name` (String) Name of the accounting database schema. Defaults to slurm_acct_db when omitted.
- `port` (Number) TCP port of the accounting database. Defaults to 3306 when omitted.
- `secret_arn` (String) ARN of the Secrets Manager secret holding the database credentials.




<a id="nestedatt--restricted_instance_groups"></a>
### Nested Schema for `restricted_instance_groups`

Optional:

- `current_count` (Number) The number of instances that are currently in the restricted instance group of a SageMaker HyperPod cluster.
- `environment_config` (Attributes) The configuration for the restricted instance groups (RIG) environment. (see [below for nested schema](#nestedatt--restricted_instance_groups--environment_config))
- `execution_role` (String) The execution role for the instance group to assume.
- `instance_count` (Number) The number of instances you specified to add to the restricted instance group of a SageMaker HyperPod cluster.
- `instance_group_name` (String) The name of the instance group of a SageMaker HyperPod cluster.
- `instance_storage_configs` (Attributes List) The instance storage configuration for the instance group. (see [below for nested schema](#nestedatt--restricted_instance_groups--instance_storage_configs))
- `instance_type` (String) The instance type of the instance group of a SageMaker HyperPod cluster.
- `on_start_deep_health_checks` (List of String) Nodes will undergo advanced stress test to detect and replace faulty instances, based on the type of deep health check(s) passed in.
- `override_vpc_config` (Attributes) Specifies an Amazon Virtual Private Cloud (VPC) that your SageMaker jobs, hosted models, and compute resources have access to. You can control access to and from your resources by configuring a VPC. (see [below for nested schema](#nestedatt--restricted_instance_groups--override_vpc_config))
- `threads_per_core` (Number) The number you specified to TreadsPerCore in CreateCluster for enabling or disabling multithreading. For instance types that support multithreading, you can specify 1 for disabling multithreading and 2 for enabling multithreading.
- `training_plan_arn` (String) The Amazon Resource Name (ARN) of the training plan to use for this cluster restricted instance group. For more information about how to reserve GPU capacity for your SageMaker HyperPod clusters using Amazon SageMaker Training Plan, see CreateTrainingPlan.

<a id="nestedatt--restricted_instance_groups--environment_config"></a>
### Nested Schema for `restricted_instance_groups.environment_config`

Optional:

- `fsx_lustre_config` (Attributes) Configuration settings for an Amazon FSx for Lustre file system to be used with the cluster. (see [below for nested schema](#nestedatt--restricted_instance_groups--environment_config--fsx_lustre_config))

<a id="nestedatt--restricted_instance_groups--environment_config--fsx_lustre_config"></a>
### Nested Schema for `restricted_instance_groups.environment_config.fsx_lustre_config`

Optional:

- `per_unit_storage_throughput` (Number) The throughput capacity of the FSx for Lustre file system, measured in MB/s per TiB of storage.
- `size_in_gi_b` (Number) The storage capacity of the FSx for Lustre file system, specified in gibibytes (GiB).



<a id="nestedatt--restricted_instance_groups--instance_storage_configs"></a>
### Nested Schema for `restricted_instance_groups.instance_storage_configs`

Optional:

- `ebs_volume_config` (Attributes) Defines the configuration for attaching additional Amazon Elastic Block Store (EBS) volumes to the instances in the SageMaker HyperPod cluster instance group. The additional EBS volume is attached to each instance within the SageMaker HyperPod cluster instance group and mounted to /opt/sagemaker. (see [below for nested schema](#nestedatt--restricted_instance_groups--instance_storage_configs--ebs_volume_config))
- `fsx_lustre_config` (Attributes) Configuration for mounting an Amazon FSx Lustre file system to the instances in the SageMaker HyperPod cluster instance group. (see [below for nested schema](#nestedatt--restricted_instance_groups--instance_storage_configs--fsx_lustre_config))
- `fsx_open_zfs_config` (Attributes) Configuration for mounting an Amazon FSx OpenZFS file system to the instances in the SageMaker HyperPod cluster instance group. (see [below for nested schema](#nestedatt--restricted_instance_groups--instance_storage_configs--fsx_open_zfs_config))

<a id="nestedatt--restricted_instance_groups--instance_storage_configs--ebs_volume_config"></a>
### Nested Schema for `restricted_instance_groups.instance_storage_configs.ebs_volume_config`

Optional:

- `root_volume` (Boolean)
- `volume_kms_key_id` (String)
- `volume_size_in_gb` (Number) The size in gigabytes (GB) of the additional EBS volume to be attached to the instances in the SageMaker HyperPod cluster instance group. The additional EBS volume is attached to each instance within the SageMaker HyperPod cluster instance group and mounted to /opt/sagemaker.


<a id="nestedatt--restricted_instance_groups--instance_storage_configs--fsx_lustre_config"></a>
### Nested Schema for `restricted_instance_groups.instance_storage_configs.fsx_lustre_config`

Optional:

- `dns_name` (String) The DNS name of the FSx for Lustre file system.
- `mount_name` (String) The mount name of the FSx for Lustre file system.
- `mount_path` (String) The mount path for the FSx for Lustre file system.


<a id="nestedatt--restricted_instance_groups--instance_storage_configs--fsx_open_zfs_config"></a>
### Nested Schema for `restricted_instance_groups.instance_storage_configs.fsx_open_zfs_config`

Optional:

- `dns_name` (String) The DNS name of the FSx for OpenZFS file system.
- `mount_path` (String) The mount path for the FSx for OpenZFS file system.



<a id="nestedatt--restricted_instance_groups--override_vpc_config"></a>
### Nested Schema for `restricted_instance_groups.override_vpc_config`

Optional:

- `security_group_ids` (List of String) The VPC security group IDs, in the form sg-xxxxxxxx. Specify the security groups for the VPC that is specified in the Subnets field.
- `subnets` (List of String) The ID of the subnets in the VPC to which you want to connect your training job or model.



<a id="nestedatt--restricted_instance_groups_config"></a>
### Nested Schema for `restricted_instance_groups_config`

Optional:

- `shared_environment_config` (Attributes) The shared environment configuration for restricted instance groups that use cluster-level shared FSx Lustre storage. (see [below for nested schema](#nestedatt--restricted_instance_groups_config--shared_environment_config))

<a id="nestedatt--restricted_instance_groups_config--shared_environment_config"></a>
### Nested Schema for `restricted_instance_groups_config.shared_environment_config`

Optional:

- `fsx_lustre_config` (Attributes) Configuration settings for an Amazon FSx for Lustre file system to be used with the cluster. (see [below for nested schema](#nestedatt--restricted_instance_groups_config--shared_environment_config--fsx_lustre_config))
- `fsx_lustre_deletion_policy` (String) The deletion policy for the shared FSx Lustre file system. Keep retains the FSx when RIGs are deleted. DeleteIfNotUsed deletes the FSx when no RIGs reference it.

<a id="nestedatt--restricted_instance_groups_config--shared_environment_config--fsx_lustre_config"></a>
### Nested Schema for `restricted_instance_groups_config.shared_environment_config.fsx_lustre_config`

Optional:

- `per_unit_storage_throughput` (Number) The throughput capacity of the FSx for Lustre file system, measured in MB/s per TiB of storage.
- `size_in_gi_b` (Number) The storage capacity of the FSx for Lustre file system, specified in gibibytes (GiB).




<a id="nestedatt--tags"></a>
### Nested Schema for `tags`

Optional:

- `key` (String) The key name of the tag. You can specify a value that is 1 to 128 Unicode characters in length and cannot be prefixed with aws:. You can use any of the following characters: the set of Unicode letters, digits, whitespace, _, ., /, =, +, and -.
- `value` (String) The value for the tag. You can specify a value that is 0 to 256 Unicode characters in length and cannot be prefixed with aws:. You can use any of the following characters: the set of Unicode letters, digits, whitespace, _, ., /, =, +, and -.


<a id="nestedatt--tiered_storage_config"></a>
### Nested Schema for `tiered_storage_config`

Optional:

- `instance_memory_allocation_percentage` (Number) The percentage of instance memory to allocate for tiered storage.
- `mode` (String) The mode of tiered storage.


<a id="nestedatt--vpc_config"></a>
### Nested Schema for `vpc_config`

Optional:

- `security_group_ids` (List of String) The VPC security group IDs, in the form sg-xxxxxxxx. Specify the security groups for the VPC that is specified in the Subnets field.
- `subnets` (List of String) The ID of the subnets in the VPC to which you want to connect your training job or model.

## Import

Import is supported using the following syntax:

In Terraform v1.12.0 and later, the [`import` block](https://developer.hashicorp.com/terraform/language/import) can be used with the `identity` attribute, for example:

```terraform
import {
  to = awscc_sagemaker_cluster.example
  identity = {
    cluster_arn = "cluster_arn"
  }
}
```

<!-- schema generated by tfplugindocs -->
### Identity Schema

#### Required

- `cluster_arn` (String) The Amazon Resource Name (ARN) of the HyperPod Cluster

#### Optional

- `account_id` (String) AWS Account where this resource is managed
- `region` (String) Region where this resource is managed

In Terraform v1.5.0 and later, the [`import` block](https://developer.hashicorp.com/terraform/language/import) can be used with the `id` attribute, for example:

```terraform
import {
  to = awscc_sagemaker_cluster.example
  id = "cluster_arn"
}
```

The [`terraform import` command](https://developer.hashicorp.com/terraform/cli/commands/import) can be used, for example:

```shell
$ terraform import awscc_sagemaker_cluster.example "cluster_arn"
```
