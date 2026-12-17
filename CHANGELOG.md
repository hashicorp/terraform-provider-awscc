## 1.113.0 (Unreleased)

BUG FIXES:

* resource/awscc_autoscaling_auto_scaling_group: Fix in-place updates failing with `Setting SuspendedProcesses is currently not available` by removing the empty, undeclared `SuspendedProcesses` property returned by Cloud Control from the update ([#3440](https://github.com/hashicorp/terraform-provider-awscc/issues/3440))

## 1.112.0 (Unreleased)

FEATURES:

* **New Data Source:** `awscc_amplifygen3_app`
* **New Data Source:** `awscc_amplifygen3_apps`
* **New Data Source:** `awscc_amplifygen3_domain_association`
* **New Data Source:** `awscc_amplifygen3_domain_associations`
* **New Data Source:** `awscc_amplifygen3_environment`
* **New Data Source:** `awscc_amplifygen3_integration_configuration`
* **New Data Source:** `awscc_amplifygen3_integration_configurations`
* **New Data Source:** `awscc_amplifygen3_integration_connection`
* **New Data Source:** `awscc_amplifygen3_integration_connections`
* **New Data Source:** `awscc_amplifygen3_network_connector`
* **New Data Source:** `awscc_amplifygen3_network_connectors`
* **New Data Source:** `awscc_assurance_environment`
* **New Data Source:** `awscc_assurance_environments`
* **New Data Source:** `awscc_cloudextensions_profile`
* **New Data Source:** `awscc_cloudextensions_profile_entry`
* **New Data Source:** `awscc_cloudextensions_profiles`
* **New Data Source:** `awscc_cloudwatch_experiment`
* **New Data Source:** `awscc_cloudwatch_experiments`
* **New Data Source:** `awscc_credentialbroker_credential_provider`
* **New Data Source:** `awscc_credentialbroker_credential_provider_pool`
* **New Data Source:** `awscc_credentialbroker_credential_provider_pools`
* **New Data Source:** `awscc_ecr_public_premium_repositories`
* **New Data Source:** `awscc_ecr_public_premium_repository`
* **New Data Source:** `awscc_elasticloadbalancingproxy_certificate_association`
* **New Data Source:** `awscc_elasticloadbalancingproxy_proxies`
* **New Data Source:** `awscc_elasticloadbalancingproxy_proxy`
* **New Data Source:** `awscc_networkmanager_sse_connect`
* **New Data Source:** `awscc_networkmanager_sse_connect_transit_gateway_attachment`
* **New Data Source:** `awscc_networkmanager_sse_connect_transit_gateway_attachments`
* **New Data Source:** `awscc_networkmanager_sse_connects`
* **New Data Source:** `awscc_redshiftserverless_express_configuration`
* **New Data Source:** `awscc_redshiftserverless_express_configurations`
* **New Data Source:** `awscc_s3tables_storage_lens`
* **New Data Source:** `awscc_s3tables_storage_lenses`
* **New List Resource:** `awscc_amplifygen3_app`
* **New List Resource:** `awscc_amplifygen3_domain_association`
* **New List Resource:** `awscc_amplifygen3_integration_configuration`
* **New List Resource:** `awscc_amplifygen3_integration_connection`
* **New List Resource:** `awscc_amplifygen3_network_connector`
* **New List Resource:** `awscc_assurance_environment`
* **New List Resource:** `awscc_cloudextensions_profile`
* **New List Resource:** `awscc_cloudwatch_experiment`
* **New List Resource:** `awscc_credentialbroker_credential_provider_pool`
* **New List Resource:** `awscc_ecr_public_premium_repository`
* **New List Resource:** `awscc_elasticloadbalancingproxy_proxy`
* **New List Resource:** `awscc_networkmanager_sse_connect`
* **New List Resource:** `awscc_networkmanager_sse_connect_transit_gateway_attachment`
* **New List Resource:** `awscc_redshiftserverless_express_configuration`
* **New List Resource:** `awscc_s3tables_storage_lens`
* **New Resource:** `awscc_amplifygen3_app`
* **New Resource:** `awscc_amplifygen3_domain_association`
* **New Resource:** `awscc_amplifygen3_environment`
* **New Resource:** `awscc_amplifygen3_integration_configuration`
* **New Resource:** `awscc_amplifygen3_integration_connection`
* **New Resource:** `awscc_amplifygen3_network_connector`
* **New Resource:** `awscc_assurance_environment`
* **New Resource:** `awscc_cloudextensions_profile`
* **New Resource:** `awscc_cloudextensions_profile_entry`
* **New Resource:** `awscc_cloudwatch_experiment`
* **New Resource:** `awscc_credentialbroker_credential_provider`
* **New Resource:** `awscc_credentialbroker_credential_provider_pool`
* **New Resource:** `awscc_ecr_public_premium_repository`
* **New Resource:** `awscc_elasticloadbalancingproxy_certificate_association`
* **New Resource:** `awscc_elasticloadbalancingproxy_proxy`
* **New Resource:** `awscc_networkmanager_sse_connect`
* **New Resource:** `awscc_networkmanager_sse_connect_transit_gateway_attachment`
* **New Resource:** `awscc_redshiftserverless_express_configuration`
* **New Resource:** `awscc_s3tables_storage_lens`

## 1.111.0 (November 23, 2026)

FEATURES:

* **New Data Source:** `awscc_agentregistry_publisher`
* **New Data Source:** `awscc_agentregistry_publishers`
* **New Data Source:** `awscc_apiportal_discovery_configuration`
* **New Data Source:** `awscc_apiportal_discovery_configurations`
* **New Data Source:** `awscc_apiportal_discovery_enablement`
* **New Data Source:** `awscc_apiportal_managed_api`
* **New Data Source:** `awscc_apiportal_managed_apis`
* **New Data Source:** `awscc_apiportal_organization_discovery_configuration`
* **New Data Source:** `awscc_apiportal_organization_discovery_configurations`
* **New Data Source:** `awscc_apiportal_portal`
* **New Data Source:** `awscc_apiportal_portal_publication`
* **New Data Source:** `awscc_apiportal_portal_publications`
* **New Data Source:** `awscc_apiportal_portals`
* **New Data Source:** `awscc_apiportal_product`
* **New Data Source:** `awscc_apiportal_product_api_page`
* **New Data Source:** `awscc_apiportal_product_display_order`
* **New Data Source:** `awscc_apiportal_product_display_orders`
* **New Data Source:** `awscc_apiportal_product_managed_api_association`
* **New Data Source:** `awscc_apiportal_product_managed_api_associations`
* **New Data Source:** `awscc_apiportal_product_page`
* **New Data Source:** `awscc_apiportal_product_sharing_policies`
* **New Data Source:** `awscc_apiportal_product_sharing_policy`
* **New Data Source:** `awscc_apiportal_products`
* **New Data Source:** `awscc_athena_system_tables`
* **New Data Source:** `awscc_athena_system_tables_plural`
* **New Data Source:** `awscc_cloudwatch_metric_data_query_definition`
* **New Data Source:** `awscc_cloudwatch_metric_data_query_definitions`
* **New Data Source:** `awscc_cognito_cimd_policy`
* **New Data Source:** `awscc_cognito_user_pool_client_session_configuration_attachment`
* **New Data Source:** `awscc_cognito_user_pool_session_configuration_attachment`
* **New Data Source:** `awscc_dms_replication_instance`
* **New Data Source:** `awscc_dms_replication_instances`
* **New Data Source:** `awscc_docdb_db_instance`
* **New Data Source:** `awscc_docdb_db_instances`
* **New Data Source:** `awscc_ec2_fca_policies`
* **New Data Source:** `awscc_ec2_fca_policy`
* **New Data Source:** `awscc_ec2_fca_policy_association`
* **New Data Source:** `awscc_ec2_fca_policy_associations`
* **New Data Source:** `awscc_ec2_transit_gateway_network_function_attachment`
* **New Data Source:** `awscc_ec2_transit_gateway_network_function_attachments`
* **New Data Source:** `awscc_fsx_cluster_peers`
* **New Data Source:** `awscc_fsx_snapmirror_policies`
* **New Data Source:** `awscc_fsx_snapmirror_relationships`
* **New Data Source:** `awscc_fsx_snapshot_policies`
* **New Data Source:** `awscc_fsx_storage_virtual_machine_peers`
* **New Data Source:** `awscc_kinesis_queue`
* **New Data Source:** `awscc_kinesis_queues`
* **New Data Source:** `awscc_kinesisanalyticsv2_snapshot`
* **New Data Source:** `awscc_kinesisanalyticsv2_snapshots`
* **New Data Source:** `awscc_lambda_runtime`
* **New Data Source:** `awscc_lambda_runtime_alias`
* **New Data Source:** `awscc_lambda_runtime_version`
* **New Data Source:** `awscc_lambda_runtimes`
* **New Data Source:** `awscc_networkflowmonitor_performance_monitor`
* **New Data Source:** `awscc_networkflowmonitor_performance_monitors`
* **New Data Source:** `awscc_networkmanager_connection`
* **New Data Source:** `awscc_networkmanager_context_store`
* **New Data Source:** `awscc_networkmanager_context_store_association`
* **New Data Source:** `awscc_networkmanager_context_stores`
* **New Data Source:** `awscc_opensearchmemory_space`
* **New Data Source:** `awscc_opensearchmemory_spaces`
* **New Data Source:** `awscc_opensearchservice_replication_peer`
* **New Data Source:** `awscc_opensearchservice_replication_peers`
* **New Data Source:** `awscc_route53_health_check_source`
* **New Data Source:** `awscc_route53_health_check_sources`
* **New Data Source:** `awscc_route53_record_set_protection`
* **New Data Source:** `awscc_route53globalresolver_core_network_endpoint`
* **New Data Source:** `awscc_route53globalresolver_core_network_endpoints`
* **New Data Source:** `awscc_sagemaker_endpoint_policy`
* **New Data Source:** `awscc_sagemaker_extension`
* **New Data Source:** `awscc_sagemaker_inference_router`
* **New Data Source:** `awscc_sagemaker_inference_routers`
* **New Data Source:** `awscc_ssm_default_host_management_configuration`
* **New Data Source:** `awscc_ssm_default_host_management_configurations`
* **New List Resource:** `awscc_agentregistry_publisher`
* **New List Resource:** `awscc_apiportal_discovery_configuration`
* **New List Resource:** `awscc_apiportal_managed_api`
* **New List Resource:** `awscc_apiportal_organization_discovery_configuration`
* **New List Resource:** `awscc_apiportal_portal`
* **New List Resource:** `awscc_apiportal_portal_publication`
* **New List Resource:** `awscc_apiportal_product`
* **New List Resource:** `awscc_apiportal_product_display_order`
* **New List Resource:** `awscc_apiportal_product_managed_api_association`
* **New List Resource:** `awscc_apiportal_product_sharing_policy`
* **New List Resource:** `awscc_athena_system_tables`
* **New List Resource:** `awscc_cloudwatch_metric_data_query_definition`
* **New List Resource:** `awscc_dms_replication_instance`
* **New List Resource:** `awscc_docdb_db_instance`
* **New List Resource:** `awscc_ec2_fca_policy`
* **New List Resource:** `awscc_ec2_fca_policy_association`
* **New List Resource:** `awscc_ec2_transit_gateway_network_function_attachment`
* **New List Resource:** `awscc_kinesis_queue`
* **New List Resource:** `awscc_kinesisanalyticsv2_snapshot`
* **New List Resource:** `awscc_lambda_runtime`
* **New List Resource:** `awscc_networkflowmonitor_performance_monitor`
* **New List Resource:** `awscc_networkmanager_context_store`
* **New List Resource:** `awscc_opensearchmemory_space`
* **New List Resource:** `awscc_opensearchservice_replication_peer`
* **New List Resource:** `awscc_route53_health_check_source`
* **New List Resource:** `awscc_route53globalresolver_core_network_endpoint`
* **New List Resource:** `awscc_sagemaker_inference_router`
* **New List Resource:** `awscc_ssm_default_host_management_configuration`
* **New Resource:** `awscc_agentregistry_publisher`
* **New Resource:** `awscc_apiportal_discovery_configuration`
* **New Resource:** `awscc_apiportal_discovery_enablement`
* **New Resource:** `awscc_apiportal_managed_api`
* **New Resource:** `awscc_apiportal_organization_discovery_configuration`
* **New Resource:** `awscc_apiportal_portal`
* **New Resource:** `awscc_apiportal_portal_publication`
* **New Resource:** `awscc_apiportal_product`
* **New Resource:** `awscc_apiportal_product_api_page`
* **New Resource:** `awscc_apiportal_product_display_order`
* **New Resource:** `awscc_apiportal_product_managed_api_association`
* **New Resource:** `awscc_apiportal_product_page`
* **New Resource:** `awscc_apiportal_product_sharing_policy`
* **New Resource:** `awscc_athena_system_tables`
* **New Resource:** `awscc_cloudwatch_metric_data_query_definition`
* **New Resource:** `awscc_cognito_cimd_policy`
* **New Resource:** `awscc_cognito_user_pool_client_session_configuration_attachment`
* **New Resource:** `awscc_cognito_user_pool_session_configuration_attachment`
* **New Resource:** `awscc_dms_replication_instance`
* **New Resource:** `awscc_docdb_db_instance`
* **New Resource:** `awscc_ec2_fca_policy`
* **New Resource:** `awscc_ec2_fca_policy_association`
* **New Resource:** `awscc_ec2_transit_gateway_network_function_attachment`
* **New Resource:** `awscc_kinesis_queue`
* **New Resource:** `awscc_kinesisanalyticsv2_snapshot`
* **New Resource:** `awscc_lambda_runtime`
* **New Resource:** `awscc_lambda_runtime_alias`
* **New Resource:** `awscc_lambda_runtime_version`
* **New Resource:** `awscc_networkflowmonitor_performance_monitor`
* **New Resource:** `awscc_networkmanager_connection`
* **New Resource:** `awscc_networkmanager_context_store`
* **New Resource:** `awscc_networkmanager_context_store_association`
* **New Resource:** `awscc_opensearchmemory_space`
* **New Resource:** `awscc_opensearchservice_replication_peer`
* **New Resource:** `awscc_route53_health_check_source`
* **New Resource:** `awscc_route53_record_set_protection`
* **New Resource:** `awscc_route53globalresolver_core_network_endpoint`
* **New Resource:** `awscc_sagemaker_endpoint_policy`
* **New Resource:** `awscc_sagemaker_extension`
* **New Resource:** `awscc_sagemaker_inference_router`
* **New Resource:** `awscc_ssm_default_host_management_configuration`

BUG FIXES:

* provider: Update string length validation to use character rather than byte length

## 1.110.0 (November 11, 2026)

FEATURES:

* **New Data Source:** `awscc_cloudwatch_alert`
* **New Data Source:** `awscc_ec2_client_vpn_endpoint`
* **New Data Source:** `awscc_ec2_client_vpn_endpoints`
* **New Data Source:** `awscc_ec2_client_vpn_target_network_association`
* **New Data Source:** `awscc_wellarchitected_agent_organizational_profile`
* **New Data Source:** `awscc_wellarchitected_agent_organizational_profiles`
* **New Data Source:** `awscc_wellarchitected_agent_profile_policy`
* **New List Resource:** `awscc_ec2_client_vpn_endpoint`
* **New List Resource:** `awscc_wellarchitected_agent_organizational_profile`
* **New Resource:** `awscc_cloudwatch_alert`
* **New Resource:** `awscc_ec2_client_vpn_endpoint`
* **New Resource:** `awscc_ec2_client_vpn_target_network_association`
* **New Resource:** `awscc_wellarchitected_agent_organizational_profile`
* **New Resource:** `awscc_wellarchitected_agent_profile_policy`

## 1.109.0 (November 4, 2026)

FEATURES:

* **New Data Source:** `awscc_appfabric_app_bundle`
* **New Data Source:** `awscc_appfabric_app_bundles`
* **New Data Source:** `awscc_backup_backup_access_point`
* **New Data Source:** `awscc_backup_backup_access_points`
* **New Data Source:** `awscc_cloudwatch_access_grants`
* **New Data Source:** `awscc_dax_cluster`
* **New Data Source:** `awscc_dax_clusters`
* **New Data Source:** `awscc_directconnect_resiliency_group`
* **New Data Source:** `awscc_directconnect_resiliency_groups`
* **New Data Source:** `awscc_ec2_snapshot`
* **New Data Source:** `awscc_ec2_snapshots`
* **New Data Source:** `awscc_lakeformation_resource`
* **New Data Source:** `awscc_lakeformation_resources`
* **New Data Source:** `awscc_mediaconnect_destination_endpoint`
* **New Data Source:** `awscc_mediaconnect_destination_endpoints`
* **New Data Source:** `awscc_mediaconnect_source_endpoint`
* **New Data Source:** `awscc_mediaconnect_source_endpoints`
* **New Data Source:** `awscc_mgn_application`
* **New Data Source:** `awscc_mgn_applications`
* **New Data Source:** `awscc_mgn_replication_configuration_template`
* **New Data Source:** `awscc_mgn_replication_configuration_templates`
* **New Data Source:** `awscc_osis_pipeline_endpoint`
* **New Data Source:** `awscc_osis_pipeline_endpoints`
* **New List Resource:** `awscc_appfabric_app_bundle`
* **New List Resource:** `awscc_backup_backup_access_point`
* **New List Resource:** `awscc_dax_cluster`
* **New List Resource:** `awscc_directconnect_resiliency_group`
* **New List Resource:** `awscc_ec2_snapshot`
* **New List Resource:** `awscc_lakeformation_resource`
* **New List Resource:** `awscc_mediaconnect_destination_endpoint`
* **New List Resource:** `awscc_mediaconnect_source_endpoint`
* **New List Resource:** `awscc_mgn_application`
* **New List Resource:** `awscc_mgn_replication_configuration_template`
* **New List Resource:** `awscc_osis_pipeline_endpoint`
* **New Resource:** `awscc_appfabric_app_bundle`
* **New Resource:** `awscc_backup_backup_access_point`
* **New Resource:** `awscc_dax_cluster`
* **New Resource:** `awscc_directconnect_resiliency_group`
* **New Resource:** `awscc_ec2_snapshot`
* **New Resource:** `awscc_lakeformation_resource`
* **New Resource:** `awscc_mediaconnect_destination_endpoint`
* **New Resource:** `awscc_mediaconnect_source_endpoint`
* **New Resource:** `awscc_mgn_application`
* **New Resource:** `awscc_mgn_replication_configuration_template`
* **New Resource:** `awscc_osis_pipeline_endpoint`

BUG FIXES:

* resource/awscc_cloudwatch_anomaly_detector: Fix the provider failing to register these types because of a duplicate `Id` attribute name mapping
* data-source/awscc_cloudwatch_anomaly_detector: Fix the provider failing to register these types because of a duplicate `Id` attribute name mapping
* list-resource/awscc_cloudwatch_anomaly_detector: Fix the provider failing to register these types because of a duplicate `Id` attribute name mapping
* resource/awscc_medialive_input: Fix the provider failing to register these types because of a duplicate `Id` attribute name mapping
* data-source/awscc_medialive_input: Fix the provider failing to register these types because of a duplicate `Id` attribute name mapping
* list-resource/awscc_medialive_input: Fix the provider failing to register these types because of a duplicate `Id` attribute name mapping

## 1.108.0 (October 28, 2026)

FEATURES:

* **New Data Source:** `awscc_appfabric_ingestion`
* **New Data Source:** `awscc_cloudwatch_access_profile`
* **New Data Source:** `awscc_cloudwatch_domain`
* **New Data Source:** `awscc_cloudwatch_domain_access_grant_for_organization`
* **New Data Source:** `awscc_cloudwatch_domain_access_grant_for_organizations`
* **New Data Source:** `awscc_cloudwatch_domain_for_organization`
* **New Data Source:** `awscc_cloudwatch_domain_for_organizations`
* **New Data Source:** `awscc_cloudwatch_domains`
* **New Data Source:** `awscc_cloudwatch_omni_dashboard`
* **New Data Source:** `awscc_cloudwatch_space`
* **New Data Source:** `awscc_cloudwatch_spaces`
* **New Data Source:** `awscc_codebuild_projects`
* **New Data Source:** `awscc_ec2_transit_gateway_attachment_nat_configuration`
* **New Data Source:** `awscc_iot_ota_update`
* **New Data Source:** `awscc_iot_ota_updates`
* **New Data Source:** `awscc_mgn_wave`
* **New Data Source:** `awscc_mgn_waves`
* **New Data Source:** `awscc_networkmonitor_probe`
* **New Data Source:** `awscc_personalize_recommender`
* **New Data Source:** `awscc_personalize_recommenders`
* **New Data Source:** `awscc_securityagent_private_connection`
* **New Data Source:** `awscc_securityagent_private_connections`
* **New List Resource:** `awscc_cloudwatch_domain`
* **New List Resource:** `awscc_cloudwatch_domain_access_grant_for_organization`
* **New List Resource:** `awscc_cloudwatch_domain_for_organization`
* **New List Resource:** `awscc_cloudwatch_space`
* **New List Resource:** `awscc_iot_ota_update`
* **New List Resource:** `awscc_mgn_wave`
* **New List Resource:** `awscc_personalize_recommender`
* **New List Resource:** `awscc_securityagent_private_connection`
* **New Resource:** `awscc_appfabric_ingestion`
* **New Resource:** `awscc_cloudwatch_access_profile`
* **New Resource:** `awscc_cloudwatch_domain`
* **New Resource:** `awscc_cloudwatch_domain_access_grant_for_organization`
* **New Resource:** `awscc_cloudwatch_domain_for_organization`
* **New Resource:** `awscc_cloudwatch_omni_dashboard`
* **New Resource:** `awscc_cloudwatch_space`
* **New Resource:** `awscc_ec2_transit_gateway_attachment_nat_configuration`
* **New Resource:** `awscc_iot_ota_update`
* **New Resource:** `awscc_mgn_wave`
* **New Resource:** `awscc_networkmonitor_probe`
* **New Resource:** `awscc_personalize_recommender`
* **New Resource:** `awscc_securityagent_private_connection`

## 1.107.0 (October 21, 2026)

NOTES:

* provider: The provider is now built with Go 1.26.10, which no longer trusts certificates issued through a set of compromised eMudhra intermediate CAs (CVE-2026-111943) ([#3373](https://github.com/hashicorp/terraform-provider-awscc/issues/3373))

FEATURES:

* **New Data Source:** `awscc_autoscalingplans_scaling_plan`
* **New Data Source:** `awscc_autoscalingplans_scaling_plans`
* **New Data Source:** `awscc_bcmpricingcalculator_bill_estimate`
* **New Data Source:** `awscc_bcmpricingcalculator_bill_estimates`
* **New Data Source:** `awscc_bedrock_retrieval_instruction`
* **New Data Source:** `awscc_bedrock_retrieval_instructions`
* **New Data Source:** `awscc_cloudfront_field_level_encryption_config`
* **New Data Source:** `awscc_cloudfront_field_level_encryption_configs`
* **New Data Source:** `awscc_ec2_ipam_internet_registry_association`
* **New Data Source:** `awscc_ec2_ipam_internet_registry_associations`
* **New Data Source:** `awscc_ecs_gateway`
* **New Data Source:** `awscc_ecs_gateway_cluster_associations`
* **New Data Source:** `awscc_ecs_gateway_cluster_associations_plural`
* **New Data Source:** `awscc_ecs_gateways`
* **New Data Source:** `awscc_mediaconvert_certificate_association`
* **New Data Source:** `awscc_mediaconvert_certificate_associations`
* **New Data Source:** `awscc_medialive_input`
* **New Data Source:** `awscc_medialive_input_security_group`
* **New Data Source:** `awscc_medialive_input_security_groups`
* **New Data Source:** `awscc_medialive_inputs`
* **New Data Source:** `awscc_route53resolver_firewall_config`
* **New Data Source:** `awscc_route53resolver_firewall_configs`
* **New Data Source:** `awscc_sagemaker_compute_quota`
* **New Data Source:** `awscc_sagemaker_compute_quota_plural`
* **New Data Source:** `awscc_securityhub_action_target`
* **New Data Source:** `awscc_securityhub_action_targets`
* **New List Resource:** `awscc_autoscalingplans_scaling_plan`
* **New List Resource:** `awscc_bcmpricingcalculator_bill_estimate`
* **New List Resource:** `awscc_bedrock_retrieval_instruction`
* **New List Resource:** `awscc_cloudfront_field_level_encryption_config`
* **New List Resource:** `awscc_ec2_ipam_internet_registry_association`
* **New List Resource:** `awscc_ecs_gateway`
* **New List Resource:** `awscc_ecs_gateway_cluster_associations`
* **New List Resource:** `awscc_mediaconvert_certificate_association`
* **New List Resource:** `awscc_medialive_input`
* **New List Resource:** `awscc_medialive_input_security_group`
* **New List Resource:** `awscc_route53resolver_firewall_config`
* **New List Resource:** `awscc_sagemaker_compute_quota`
* **New List Resource:** `awscc_securityhub_action_target`
* **New Resource:** `awscc_autoscalingplans_scaling_plan`
* **New Resource:** `awscc_bcmpricingcalculator_bill_estimate`
* **New Resource:** `awscc_bedrock_retrieval_instruction`
* **New Resource:** `awscc_cloudfront_field_level_encryption_config`
* **New Resource:** `awscc_ec2_ipam_internet_registry_association`
* **New Resource:** `awscc_ecs_gateway`
* **New Resource:** `awscc_ecs_gateway_cluster_associations`
* **New Resource:** `awscc_mediaconvert_certificate_association`
* **New Resource:** `awscc_medialive_input`
* **New Resource:** `awscc_medialive_input_security_group`
* **New Resource:** `awscc_route53resolver_firewall_config`
* **New Resource:** `awscc_sagemaker_compute_quota`
* **New Resource:** `awscc_securityhub_action_target`

## 1.106.0 (October 14, 2026)

FEATURES:

* **New Data Source:** `awscc_appfabric_app_authorization`
* **New Data Source:** `awscc_appfabric_ingestion_destination`
* **New Data Source:** `awscc_bedrockagentcore_consent_portal`
* **New Data Source:** `awscc_bedrockagentcore_consent_portals`
* **New Data Source:** `awscc_cloudwatch_integration`
* **New Data Source:** `awscc_cloudwatch_integrations`
* **New Data Source:** `awscc_customerprofiles_recommender_filter`
* **New Data Source:** `awscc_ec2_client_vpn_authorization_rule`
* **New Data Source:** `awscc_fsx_snapshot`
* **New Data Source:** `awscc_fsx_snapshots`
* **New Data Source:** `awscc_fsx_storage_virtual_machine`
* **New Data Source:** `awscc_fsx_storage_virtual_machines`
* **New Data Source:** `awscc_glue_table`
* **New Data Source:** `awscc_licensemanager_license_configuration`
* **New Data Source:** `awscc_licensemanager_license_configurations`
* **New Data Source:** `awscc_licensemanagerlinuxsubscriptions_subscription_provider`
* **New Data Source:** `awscc_licensemanagerlinuxsubscriptions_subscription_providers`
* **New Data Source:** `awscc_licensemanagerusersubscriptions_license_server_endpoint`
* **New Data Source:** `awscc_licensemanagerusersubscriptions_license_server_endpoints`
* **New Data Source:** `awscc_polly_lexicon`
* **New Data Source:** `awscc_polly_lexicons`
* **New Data Source:** `awscc_quicksight_assignment`
* **New Data Source:** `awscc_quicksight_brand`
* **New Data Source:** `awscc_quicksight_brands`
* **New Data Source:** `awscc_quicksight_group`
* **New Data Source:** `awscc_rds_deployment`
* **New Data Source:** `awscc_rds_deployments`
* **New Data Source:** `awscc_securityagent_integration`
* **New Data Source:** `awscc_securityagent_integrations`
* **New Data Source:** `awscc_storagegateway_nfs_file_share`
* **New Data Source:** `awscc_storagegateway_nfs_file_shares`
* **New Data Source:** `awscc_storagegateway_smb_file_share`
* **New Data Source:** `awscc_storagegateway_smb_file_shares`
* **New Data Source:** `awscc_timestream_influx_db_backup`
* **New Data Source:** `awscc_timestream_influx_db_backups`
* **New List Resource:** `awscc_bedrockagentcore_consent_portal`
* **New List Resource:** `awscc_cloudwatch_integration`
* **New List Resource:** `awscc_fsx_snapshot`
* **New List Resource:** `awscc_fsx_storage_virtual_machine`
* **New List Resource:** `awscc_licensemanager_license_configuration`
* **New List Resource:** `awscc_licensemanagerlinuxsubscriptions_subscription_provider`
* **New List Resource:** `awscc_licensemanagerusersubscriptions_license_server_endpoint`
* **New List Resource:** `awscc_polly_lexicon`
* **New List Resource:** `awscc_quicksight_brand`
* **New List Resource:** `awscc_rds_deployment`
* **New List Resource:** `awscc_securityagent_integration`
* **New List Resource:** `awscc_storagegateway_nfs_file_share`
* **New List Resource:** `awscc_storagegateway_smb_file_share`
* **New List Resource:** `awscc_timestream_influx_db_backup`
* **New Resource:** `awscc_appfabric_app_authorization`
* **New Resource:** `awscc_appfabric_ingestion_destination`
* **New Resource:** `awscc_bedrockagentcore_consent_portal`
* **New Resource:** `awscc_cloudwatch_integration`
* **New Resource:** `awscc_customerprofiles_recommender_filter`
* **New Resource:** `awscc_ec2_client_vpn_authorization_rule`
* **New Resource:** `awscc_fsx_snapshot`
* **New Resource:** `awscc_fsx_storage_virtual_machine`
* **New Resource:** `awscc_glue_table`
* **New Resource:** `awscc_licensemanager_license_configuration`
* **New Resource:** `awscc_licensemanagerlinuxsubscriptions_subscription_provider`
* **New Resource:** `awscc_licensemanagerusersubscriptions_license_server_endpoint`
* **New Resource:** `awscc_polly_lexicon`
* **New Resource:** `awscc_quicksight_assignment`
* **New Resource:** `awscc_quicksight_brand`
* **New Resource:** `awscc_quicksight_group`
* **New Resource:** `awscc_rds_deployment`
* **New Resource:** `awscc_securityagent_integration`
* **New Resource:** `awscc_storagegateway_nfs_file_share`
* **New Resource:** `awscc_storagegateway_smb_file_share`
* **New Resource:** `awscc_timestream_influx_db_backup`

## 1.105.0 (October 7, 2026)

NOTES:

* resource/awscc_s3_bucket: Remove resource suppression due to `SSEAlgorithm` name collision ([#3355](https://github.com/hashicorp/terraform-provider-awscc/pull/3355))

FEATURES:

* **New Data Source:** `awscc_applicationsignals_instrumentation_config`
* **New Data Source:** `awscc_cloudwatch_anomaly_detector`
* **New Data Source:** `awscc_cloudwatch_anomaly_detectors`
* **New Data Source:** `awscc_cloudwatch_resource_metrics_configuration`
* **New Data Source:** `awscc_config_organization_config_rule`
* **New Data Source:** `awscc_config_organization_config_rules`
* **New Data Source:** `awscc_directoryservice_microsoft_ad`
* **New Data Source:** `awscc_directoryservice_microsoft_ads`
* **New Data Source:** `awscc_drs_recovery_plan`
* **New Data Source:** `awscc_drs_recovery_plans`
* **New Data Source:** `awscc_ec2_client_vpn_route`
* **New Data Source:** `awscc_ec2_secondary_network`
* **New Data Source:** `awscc_ec2_secondary_networks`
* **New Data Source:** `awscc_iot_policy_principal_attachment`
* **New Data Source:** `awscc_ivs_ad_configuration`
* **New Data Source:** `awscc_ivs_ad_configurations`
* **New Data Source:** `awscc_lambda_web_function`
* **New Data Source:** `awscc_lambda_web_function_endpoint`
* **New Data Source:** `awscc_lambda_web_function_revision`
* **New Data Source:** `awscc_lambda_web_functions`
* **New Data Source:** `awscc_licensemanager_report_generator`
* **New Data Source:** `awscc_licensemanager_report_generators`
* **New Data Source:** `awscc_networksecuritymanager_deployment`
* **New Data Source:** `awscc_networksecuritymanager_deployments`
* **New Data Source:** `awscc_networksecuritymanager_policies`
* **New Data Source:** `awscc_networksecuritymanager_policy`
* **New Data Source:** `awscc_networksecuritymanager_template`
* **New Data Source:** `awscc_networksecuritymanager_templates`
* **New Data Source:** `awscc_personalize_campaign`
* **New Data Source:** `awscc_personalize_campaigns`
* **New Data Source:** `awscc_rds_db_cluster_endpoint`
* **New Data Source:** `awscc_rds_db_cluster_endpoints`
* **New Data Source:** `awscc_scn_instance`
* **New Data Source:** `awscc_scn_instances`
* **New Data Source:** `awscc_smsvoice_notify_configuration`
* **New Data Source:** `awscc_smsvoice_notify_configurations`
* **New Data Source:** `awscc_smsvoice_rcs_agent`
* **New Data Source:** `awscc_smsvoice_rcs_agents`
* **New Data Source:** `awscc_translate_terminologies`
* **New Data Source:** `awscc_translate_terminology`
* **New Data Source:** `awscc_workspaces_directories`
* **New Data Source:** `awscc_workspaces_directory`
* **New List Resource:** `awscc_cloudwatch_anomaly_detector`
* **New List Resource:** `awscc_config_organization_config_rule`
* **New List Resource:** `awscc_directoryservice_microsoft_ad`
* **New List Resource:** `awscc_drs_recovery_plan`
* **New List Resource:** `awscc_ec2_secondary_network`
* **New List Resource:** `awscc_ivs_ad_configuration`
* **New List Resource:** `awscc_lambda_web_function`
* **New List Resource:** `awscc_licensemanager_report_generator`
* **New List Resource:** `awscc_networksecuritymanager_deployment`
* **New List Resource:** `awscc_networksecuritymanager_policy`
* **New List Resource:** `awscc_networksecuritymanager_template`
* **New List Resource:** `awscc_personalize_campaign`
* **New List Resource:** `awscc_rds_db_cluster_endpoint`
* **New List Resource:** `awscc_scn_instance`
* **New List Resource:** `awscc_smsvoice_notify_configuration`
* **New List Resource:** `awscc_smsvoice_rcs_agent`
* **New List Resource:** `awscc_translate_terminology`
* **New List Resource:** `awscc_workspaces_directory`
* **New Resource:** `awscc_applicationsignals_instrumentation_config`
* **New Resource:** `awscc_cloudwatch_anomaly_detector`
* **New Resource:** `awscc_cloudwatch_resource_metrics_configuration`
* **New Resource:** `awscc_config_organization_config_rule`
* **New Resource:** `awscc_directoryservice_microsoft_ad`
* **New Resource:** `awscc_drs_recovery_plan`
* **New Resource:** `awscc_ec2_client_vpn_route`
* **New Resource:** `awscc_ec2_secondary_network`
* **New Resource:** `awscc_iot_policy_principal_attachment`
* **New Resource:** `awscc_ivs_ad_configuration`
* **New Resource:** `awscc_lambda_web_function`
* **New Resource:** `awscc_lambda_web_function_endpoint`
* **New Resource:** `awscc_lambda_web_function_revision`
* **New Resource:** `awscc_licensemanager_report_generator`
* **New Resource:** `awscc_networksecuritymanager_deployment`
* **New Resource:** `awscc_networksecuritymanager_policy`
* **New Resource:** `awscc_networksecuritymanager_template`
* **New Resource:** `awscc_personalize_campaign`
* **New Resource:** `awscc_rds_db_cluster_endpoint`
* **New Resource:** `awscc_scn_instance`
* **New Resource:** `awscc_smsvoice_notify_configuration`
* **New Resource:** `awscc_smsvoice_rcs_agent`
* **New Resource:** `awscc_translate_terminology`
* **New Resource:** `awscc_workspaces_directory`

## 1.104.0 (September 30, 2026)

FEATURES:

* **New Data Source:** `awscc_appstream_fleet`
* **New Data Source:** `awscc_appstream_fleets`
* **New Data Source:** `awscc_appsync_api_cache`
* **New Data Source:** `awscc_cloud9_environment_ec2`
* **New Data Source:** `awscc_cloud9_environment_ec2s`
* **New Data Source:** `awscc_cloudfront_field_level_encryption_profile`
* **New Data Source:** `awscc_cloudfront_field_level_encryption_profiles`
* **New Data Source:** `awscc_cloudwatch_view`
* **New Data Source:** `awscc_cloudwatch_views`
* **New Data Source:** `awscc_comprehend_entity_recognizer`
* **New Data Source:** `awscc_comprehend_entity_recognizer_endpoint`
* **New Data Source:** `awscc_comprehend_entity_recognizer_endpoints`
* **New Data Source:** `awscc_comprehend_entity_recognizers`
* **New Data Source:** `awscc_config_configuration_recorder`
* **New Data Source:** `awscc_config_configuration_recorders`
* **New Data Source:** `awscc_connect_use_case`
* **New Data Source:** `awscc_elasticache_snapshot`
* **New Data Source:** `awscc_elasticache_snapshots`
* **New Data Source:** `awscc_eventsv2_event_bus`
* **New Data Source:** `awscc_eventsv2_event_buses`
* **New Data Source:** `awscc_eventsv2_event_source`
* **New Data Source:** `awscc_eventsv2_event_sources`
* **New Data Source:** `awscc_eventsv2_resource_policies`
* **New Data Source:** `awscc_eventsv2_resource_policy`
* **New Data Source:** `awscc_eventsv2_subscriber`
* **New Data Source:** `awscc_eventsv2_subscribers`
* **New Data Source:** `awscc_mediaconnect_flow_media_stream`
* **New Data Source:** `awscc_mediatailor_program`
* **New Data Source:** `awscc_mgn_launch_configuration_templates`
* **New Data Source:** `awscc_networkflowmonitor_scope`
* **New Data Source:** `awscc_networkflowmonitor_scopes`
* **New Data Source:** `awscc_networkmonitor_monitor`
* **New Data Source:** `awscc_networkmonitor_monitors`
* **New Data Source:** `awscc_networksecuritymanager_rule`
* **New Data Source:** `awscc_networksecuritymanager_rules`
* **New Data Source:** `awscc_networksecuritymanager_scope`
* **New Data Source:** `awscc_networksecuritymanager_scopes`
* **New Data Source:** `awscc_observabilityadmin_dataset_integration`
* **New Data Source:** `awscc_observabilityadmin_dataset_integrations`
* **New Data Source:** `awscc_ram_permission_association`
* **New Data Source:** `awscc_ram_permission_associations`
* **New Data Source:** `awscc_ram_principal_association`
* **New Data Source:** `awscc_ram_principal_associations`
* **New Data Source:** `awscc_ram_resource_association`
* **New Data Source:** `awscc_ram_resource_associations`
* **New Data Source:** `awscc_ram_source_association`
* **New Data Source:** `awscc_ram_source_associations`
* **New Data Source:** `awscc_redshift_redshift_idc_application`
* **New Data Source:** `awscc_redshift_redshift_idc_applications`
* **New Data Source:** `awscc_sagemaker_workteam`
* **New Data Source:** `awscc_sagemaker_workteams`
* **New Data Source:** `awscc_scn_data_integration_flow`
* **New Data Source:** `awscc_ses_email_identity_certificate`
* **New Data Source:** `awscc_smsvoice_registration_attachment`
* **New Data Source:** `awscc_smsvoice_registration_attachments`
* **New Data Source:** `awscc_transcribe_medical_vocabularies`
* **New Data Source:** `awscc_transcribe_medical_vocabulary`
* **New Data Source:** `awscc_wisdom_content`
* **New Data Source:** `awscc_wisdom_content_association`
* **New List Resource:** `awscc_appstream_fleet`
* **New List Resource:** `awscc_cloud9_environment_ec2`
* **New List Resource:** `awscc_cloudfront_field_level_encryption_profile`
* **New List Resource:** `awscc_cloudwatch_view`
* **New List Resource:** `awscc_comprehend_entity_recognizer`
* **New List Resource:** `awscc_comprehend_entity_recognizer_endpoint`
* **New List Resource:** `awscc_config_configuration_recorder`
* **New List Resource:** `awscc_elasticache_snapshot`
* **New List Resource:** `awscc_eventsv2_event_bus`
* **New List Resource:** `awscc_eventsv2_event_source`
* **New List Resource:** `awscc_eventsv2_resource_policy`
* **New List Resource:** `awscc_eventsv2_subscriber`
* **New List Resource:** `awscc_networkflowmonitor_scope`
* **New List Resource:** `awscc_networkmonitor_monitor`
* **New List Resource:** `awscc_networksecuritymanager_rule`
* **New List Resource:** `awscc_networksecuritymanager_scope`
* **New List Resource:** `awscc_observabilityadmin_dataset_integration`
* **New List Resource:** `awscc_ram_permission_association`
* **New List Resource:** `awscc_ram_principal_association`
* **New List Resource:** `awscc_ram_resource_association`
* **New List Resource:** `awscc_ram_source_association`
* **New List Resource:** `awscc_redshift_redshift_idc_application`
* **New List Resource:** `awscc_sagemaker_workteam`
* **New List Resource:** `awscc_smsvoice_registration_attachment`
* **New List Resource:** `awscc_transcribe_medical_vocabulary`
* **New Resource:** `awscc_appstream_fleet`
* **New Resource:** `awscc_appsync_api_cache`
* **New Resource:** `awscc_cloud9_environment_ec2`
* **New Resource:** `awscc_cloudfront_field_level_encryption_profile`
* **New Resource:** `awscc_cloudwatch_view`
* **New Resource:** `awscc_comprehend_entity_recognizer`
* **New Resource:** `awscc_comprehend_entity_recognizer_endpoint`
* **New Resource:** `awscc_config_configuration_recorder`
* **New Resource:** `awscc_connect_use_case`
* **New Resource:** `awscc_elasticache_snapshot`
* **New Resource:** `awscc_eventsv2_event_bus`
* **New Resource:** `awscc_eventsv2_event_source`
* **New Resource:** `awscc_eventsv2_resource_policy`
* **New Resource:** `awscc_eventsv2_subscriber`
* **New Resource:** `awscc_mediaconnect_flow_media_stream`
* **New Resource:** `awscc_mediatailor_program`
* **New Resource:** `awscc_networkflowmonitor_scope`
* **New Resource:** `awscc_networkmonitor_monitor`
* **New Resource:** `awscc_networksecuritymanager_rule`
* **New Resource:** `awscc_networksecuritymanager_scope`
* **New Resource:** `awscc_observabilityadmin_dataset_integration`
* **New Resource:** `awscc_ram_permission_association`
* **New Resource:** `awscc_ram_principal_association`
* **New Resource:** `awscc_ram_resource_association`
* **New Resource:** `awscc_ram_source_association`
* **New Resource:** `awscc_redshift_redshift_idc_application`
* **New Resource:** `awscc_sagemaker_workteam`
* **New Resource:** `awscc_scn_data_integration_flow`
* **New Resource:** `awscc_ses_email_identity_certificate`
* **New Resource:** `awscc_smsvoice_registration_attachment`
* **New Resource:** `awscc_transcribe_medical_vocabulary`
* **New Resource:** `awscc_wisdom_content`
* **New Resource:** `awscc_wisdom_content_association`

## 1.103.0 (September 24, 2026)

Release PR: [#3339](https://github.com/hashicorp/terraform-provider-awscc/pull/3339)

FEATURES:

* **New Data Source:** `awscc_appsync_api_key`
* **New Data Source:** `awscc_bcm_scheduled_report`
* **New Data Source:** `awscc_bcm_scheduled_reports`
* **New Data Source:** `awscc_bcmpricingcalculator_workload_estimate`
* **New Data Source:** `awscc_bcmpricingcalculator_workload_estimates`
* **New Data Source:** `awscc_cases_related_item`
* **New Data Source:** `awscc_chime_channel`
* **New Data Source:** `awscc_connect_vocabulary`
* **New Data Source:** `awscc_drs_replication_configuration_template`
* **New Data Source:** `awscc_drs_replication_configuration_templates`
* **New Data Source:** `awscc_ec2_i_pv_4_pool`
* **New Data Source:** `awscc_ec2_i_pv_4_pools`
* **New Data Source:** `awscc_ec2_instance_event_window`
* **New Data Source:** `awscc_ec2_instance_event_windows`
* **New Data Source:** `awscc_ec2_subnet_cidr_reservation`
* **New Data Source:** `awscc_glue_partition`
* **New Data Source:** `awscc_iot_thing_principal_attachment`
* **New Data Source:** `awscc_iotsitewise_application`
* **New Data Source:** `awscc_iotsitewise_applications`
* **New Data Source:** `awscc_licensemanager_license_asset_group`
* **New Data Source:** `awscc_licensemanager_license_asset_groups`
* **New Data Source:** `awscc_mediaconvert_job_template`
* **New Data Source:** `awscc_mediaconvert_job_templates`
* **New Data Source:** `awscc_mediaconvert_queue`
* **New Data Source:** `awscc_mediaconvert_queues`
* **New Data Source:** `awscc_mgn_connector`
* **New Data Source:** `awscc_mgn_connectors`
* **New Data Source:** `awscc_networkfirewall_container_association`
* **New Data Source:** `awscc_networkfirewall_container_associations`
* **New Data Source:** `awscc_personalize_filter`
* **New Data Source:** `awscc_personalize_filters`
* **New Data Source:** `awscc_pi_perf_reports`
* **New Data Source:** `awscc_quicksight_customization`
* **New Data Source:** `awscc_route53_delegation_set`
* **New Data Source:** `awscc_route53_delegation_sets`
* **New Data Source:** `awscc_route53_query_logging_config`
* **New Data Source:** `awscc_route53_query_logging_configs`
* **New Data Source:** `awscc_sagemaker_cluster_scheduler_config`
* **New Data Source:** `awscc_sagemaker_cluster_scheduler_configs`
* **New Data Source:** `awscc_sagemaker_code_repositories`
* **New Data Source:** `awscc_sagemaker_code_repository`
* **New Data Source:** `awscc_sagemaker_notebook_instance_lifecycle_config`
* **New Data Source:** `awscc_sagemaker_notebook_instance_lifecycle_configs`
* **New Data Source:** `awscc_smsvoice_verified_destination_number`
* **New Data Source:** `awscc_smsvoice_verified_destination_numbers`
* **New Data Source:** `awscc_storagegateway_volume`
* **New Data Source:** `awscc_wellarchitected_agent_context`
* **New Data Source:** `awscc_wellarchitected_agent_goal`
* **New Data Source:** `awscc_wellarchitected_agent_profile`
* **New Data Source:** `awscc_wellarchitected_agent_profiles`
* **New List Resource:** `awscc_bcm_scheduled_report`
* **New List Resource:** `awscc_bcmpricingcalculator_workload_estimate`
* **New List Resource:** `awscc_drs_replication_configuration_template`
* **New List Resource:** `awscc_ec2_i_pv_4_pool`
* **New List Resource:** `awscc_ec2_instance_event_window`
* **New List Resource:** `awscc_iotsitewise_application`
* **New List Resource:** `awscc_licensemanager_license_asset_group`
* **New List Resource:** `awscc_mediaconvert_job_template`
* **New List Resource:** `awscc_mediaconvert_queue`
* **New List Resource:** `awscc_mgn_connector`
* **New List Resource:** `awscc_networkfirewall_container_association`
* **New List Resource:** `awscc_personalize_filter`
* **New List Resource:** `awscc_route53_delegation_set`
* **New List Resource:** `awscc_route53_query_logging_config`
* **New List Resource:** `awscc_sagemaker_cluster_scheduler_config`
* **New List Resource:** `awscc_sagemaker_code_repository`
* **New List Resource:** `awscc_sagemaker_notebook_instance_lifecycle_config`
* **New List Resource:** `awscc_smsvoice_verified_destination_number`
* **New List Resource:** `awscc_wellarchitected_agent_profile`
* **New Resource:** `awscc_appsync_api_key`
* **New Resource:** `awscc_bcm_scheduled_report`
* **New Resource:** `awscc_bcmpricingcalculator_workload_estimate`
* **New Resource:** `awscc_cases_related_item`
* **New Resource:** `awscc_chime_channel`
* **New Resource:** `awscc_connect_vocabulary`
* **New Resource:** `awscc_drs_replication_configuration_template`
* **New Resource:** `awscc_ec2_i_pv_4_pool`
* **New Resource:** `awscc_ec2_instance_event_window`
* **New Resource:** `awscc_ec2_subnet_cidr_reservation`
* **New Resource:** `awscc_glue_partition`
* **New Resource:** `awscc_iot_thing_principal_attachment`
* **New Resource:** `awscc_iotsitewise_application`
* **New Resource:** `awscc_licensemanager_license_asset_group`
* **New Resource:** `awscc_mediaconvert_job_template`
* **New Resource:** `awscc_mediaconvert_queue`
* **New Resource:** `awscc_mgn_connector`
* **New Resource:** `awscc_networkfirewall_container_association`
* **New Resource:** `awscc_personalize_filter`
* **New Resource:** `awscc_pi_perf_reports`
* **New Resource:** `awscc_quicksight_customization`
* **New Resource:** `awscc_route53_delegation_set`
* **New Resource:** `awscc_route53_query_logging_config`
* **New Resource:** `awscc_sagemaker_cluster_scheduler_config`
* **New Resource:** `awscc_sagemaker_code_repository`
* **New Resource:** `awscc_sagemaker_notebook_instance_lifecycle_config`
* **New Resource:** `awscc_smsvoice_verified_destination_number`
* **New Resource:** `awscc_storagegateway_volume`
* **New Resource:** `awscc_wellarchitected_agent_context`
* **New Resource:** `awscc_wellarchitected_agent_goal`
* **New Resource:** `awscc_wellarchitected_agent_profile`

## 1.102.0 (September 16, 2026)

Release PR: [#3332](https://github.com/hashicorp/terraform-provider-awscc/pull/3332)

FEATURES:

* **New Data Source:** `awscc_chime_media_insights_pipeline_configuration`
* **New Data Source:** `awscc_chime_media_insights_pipeline_configurations`
* **New Data Source:** `awscc_chime_sip_media_application`
* **New Data Source:** `awscc_chime_sip_media_applications`
* **New Data Source:** `awscc_chime_voice_connector`
* **New Data Source:** `awscc_chime_voice_connectors`
* **New Data Source:** `awscc_comprehend_document_classifier_endpoint`
* **New Data Source:** `awscc_comprehend_document_classifier_endpoints`
* **New Data Source:** `awscc_config_delivery_channel`
* **New Data Source:** `awscc_config_delivery_channels`
* **New Data Source:** `awscc_docdbelastic_cluster_snapshot`
* **New Data Source:** `awscc_docdbelastic_cluster_snapshots`
* **New Data Source:** `awscc_drs_launch_configuration_template`
* **New Data Source:** `awscc_drs_launch_configuration_templates`
* **New Data Source:** `awscc_fms_applications_list`
* **New Data Source:** `awscc_fms_applications_lists`
* **New Data Source:** `awscc_fms_protocols_list`
* **New Data Source:** `awscc_fms_protocols_lists`
* **New Data Source:** `awscc_fsx_backups`
* **New Data Source:** `awscc_fsx_file_caches`
* **New Data Source:** `awscc_glue_connection_type`
* **New Data Source:** `awscc_glue_connection_types`
* **New Data Source:** `awscc_healthagent_domain`
* **New Data Source:** `awscc_healthagent_domains`
* **New Data Source:** `awscc_invoicing_procurement_portal_preference`
* **New Data Source:** `awscc_invoicing_procurement_portal_preferences`
* **New Data Source:** `awscc_kendra_featured_results_set`
* **New Data Source:** `awscc_kinesis_channel`
* **New Data Source:** `awscc_kinesis_channels`
* **New Data Source:** `awscc_lightsail_key_pair`
* **New Data Source:** `awscc_lightsail_key_pairs`
* **New Data Source:** `awscc_macie_member`
* **New Data Source:** `awscc_macie_members`
* **New Data Source:** `awscc_memorydb_snapshot`
* **New Data Source:** `awscc_memorydb_snapshots`
* **New Data Source:** `awscc_outposts_outpost`
* **New Data Source:** `awscc_outposts_outposts`
* **New Data Source:** `awscc_redshift_qev2_idc_application`
* **New Data Source:** `awscc_redshift_qev2_idc_applications`
* **New Data Source:** `awscc_redshift_snapshot`
* **New Data Source:** `awscc_redshift_snapshot_copy_grant`
* **New Data Source:** `awscc_redshift_snapshot_copy_grants`
* **New Data Source:** `awscc_redshift_snapshots`
* **New Data Source:** `awscc_redshift_usage_limit`
* **New Data Source:** `awscc_redshift_usage_limits`
* **New Data Source:** `awscc_route53_traffic_policies`
* **New Data Source:** `awscc_route53_traffic_policy`
* **New Data Source:** `awscc_route53_traffic_policy_instance`
* **New Data Source:** `awscc_route53_traffic_policy_instances`
* **New Data Source:** `awscc_sagemaker_ai_workload_config`
* **New Data Source:** `awscc_sagemaker_ai_workload_configs`
* **New Data Source:** `awscc_sagemaker_notebook_instance`
* **New Data Source:** `awscc_sagemaker_notebook_instances`
* **New Data Source:** `awscc_servicediscovery_instance`
* **New Data Source:** `awscc_storagegateway_tape`
* **New Data Source:** `awscc_storagegateway_tapes`
* **New Data Source:** `awscc_transcribe_call_analytics_categories`
* **New Data Source:** `awscc_transcribe_call_analytics_category`
* **New Data Source:** `awscc_transcribe_vocabularies`
* **New Data Source:** `awscc_transcribe_vocabulary`
* **New List Resource:** `awscc_chime_media_insights_pipeline_configuration`
* **New List Resource:** `awscc_chime_sip_media_application`
* **New List Resource:** `awscc_chime_voice_connector`
* **New List Resource:** `awscc_comprehend_document_classifier_endpoint`
* **New List Resource:** `awscc_config_delivery_channel`
* **New List Resource:** `awscc_docdbelastic_cluster_snapshot`
* **New List Resource:** `awscc_drs_launch_configuration_template`
* **New List Resource:** `awscc_fms_applications_list`
* **New List Resource:** `awscc_fms_protocols_list`
* **New List Resource:** `awscc_glue_connection_type`
* **New List Resource:** `awscc_healthagent_domain`
* **New List Resource:** `awscc_invoicing_procurement_portal_preference`
* **New List Resource:** `awscc_kinesis_channel`
* **New List Resource:** `awscc_lightsail_key_pair`
* **New List Resource:** `awscc_macie_member`
* **New List Resource:** `awscc_memorydb_snapshot`
* **New List Resource:** `awscc_outposts_outpost`
* **New List Resource:** `awscc_redshift_qev2_idc_application`
* **New List Resource:** `awscc_redshift_snapshot`
* **New List Resource:** `awscc_redshift_snapshot_copy_grant`
* **New List Resource:** `awscc_redshift_usage_limit`
* **New List Resource:** `awscc_route53_traffic_policy`
* **New List Resource:** `awscc_route53_traffic_policy_instance`
* **New List Resource:** `awscc_sagemaker_ai_workload_config`
* **New List Resource:** `awscc_sagemaker_notebook_instance`
* **New List Resource:** `awscc_storagegateway_tape`
* **New List Resource:** `awscc_transcribe_call_analytics_category`
* **New List Resource:** `awscc_transcribe_vocabulary`
* **New Resource:** `awscc_chime_media_insights_pipeline_configuration`
* **New Resource:** `awscc_chime_sip_media_application`
* **New Resource:** `awscc_chime_voice_connector`
* **New Resource:** `awscc_comprehend_document_classifier_endpoint`
* **New Resource:** `awscc_config_delivery_channel`
* **New Resource:** `awscc_docdbelastic_cluster_snapshot`
* **New Resource:** `awscc_drs_launch_configuration_template`
* **New Resource:** `awscc_fms_applications_list`
* **New Resource:** `awscc_fms_protocols_list`
* **New Resource:** `awscc_glue_connection_type`
* **New Resource:** `awscc_healthagent_domain`
* **New Resource:** `awscc_invoicing_procurement_portal_preference`
* **New Resource:** `awscc_kendra_featured_results_set`
* **New Resource:** `awscc_kinesis_channel`
* **New Resource:** `awscc_lightsail_key_pair`
* **New Resource:** `awscc_macie_member`
* **New Resource:** `awscc_memorydb_snapshot`
* **New Resource:** `awscc_outposts_outpost`
* **New Resource:** `awscc_redshift_qev2_idc_application`
* **New Resource:** `awscc_redshift_snapshot`
* **New Resource:** `awscc_redshift_snapshot_copy_grant`
* **New Resource:** `awscc_redshift_usage_limit`
* **New Resource:** `awscc_route53_traffic_policy`
* **New Resource:** `awscc_route53_traffic_policy_instance`
* **New Resource:** `awscc_sagemaker_ai_workload_config`
* **New Resource:** `awscc_sagemaker_notebook_instance`
* **New Resource:** `awscc_servicediscovery_instance`
* **New Resource:** `awscc_storagegateway_tape`
* **New Resource:** `awscc_transcribe_call_analytics_category`
* **New Resource:** `awscc_transcribe_vocabulary`

## 1.101.0 (September 9, 2026)

FEATURES:

* **New Data Source:** `awscc_dlm_lifecycle_policies`
* **New Data Source:** `awscc_dlm_lifecycle_policy`
* **New Data Source:** `awscc_dms_replication_task`
* **New Data Source:** `awscc_dms_replication_tasks`
* **New Data Source:** `awscc_ec2_application_status_check`
* **New Data Source:** `awscc_ec2_application_status_checks`
* **New Data Source:** `awscc_iotsitewise_pipeline`
* **New Data Source:** `awscc_iotsitewise_task`
* **New Data Source:** `awscc_iotsitewise_workspace`
* **New Data Source:** `awscc_iotsitewise_workspaces`
* **New Data Source:** `awscc_servicediscovery_http_namespace`
* **New Data Source:** `awscc_servicediscovery_http_namespaces`
* **New List Resource:** `awscc_dlm_lifecycle_policy`
* **New List Resource:** `awscc_dms_replication_task`
* **New List Resource:** `awscc_ec2_application_status_check`
* **New List Resource:** `awscc_iotsitewise_workspace`
* **New List Resource:** `awscc_servicediscovery_http_namespace`
* **New Resource:** `awscc_dlm_lifecycle_policy`
* **New Resource:** `awscc_dms_replication_task`
* **New Resource:** `awscc_ec2_application_status_check`
* **New Resource:** `awscc_iotsitewise_pipeline`
* **New Resource:** `awscc_iotsitewise_task`
* **New Resource:** `awscc_iotsitewise_workspace`
* **New Resource:** `awscc_servicediscovery_http_namespace`

## 1.100.0 (September 2, 2026)

NOTES:

* provider: The client level handing for `ThrottlingException` has been reverted while keeping the retry for the `cloudcontrol` waiter. This is being tracked in an [upstream Go SDK issue](https://github.com/aws/aws-sdk-go-v2/issues/3248). Once this addressed upstream, the provider retry handling will be reverted ([#3298](https://github.com/hashicorp/terraform-provider-awscc/pull/3298))

FEATURES:

* **New Data Source:** `awscc_appconfig_experiment_run`
* **New Data Source:** `awscc_chime_media_pipeline_kinesis_video_stream_pool`
* **New Data Source:** `awscc_chime_media_pipeline_kinesis_video_stream_pools`
* **New Data Source:** `awscc_codebuild_report_group`
* **New Data Source:** `awscc_codebuild_report_groups`
* **New Data Source:** `awscc_ec2_ipam_external_resource_verification_token`
* **New Data Source:** `awscc_ec2_ipam_external_resource_verification_tokens`
* **New Data Source:** `awscc_fsx_volume`
* **New Data Source:** `awscc_fsx_volumes`
* **New Data Source:** `awscc_pricingplanmanager_subscription`
* **New Data Source:** `awscc_pricingplanmanager_subscriptions`
* **New Data Source:** `awscc_sagemaker_endpoint_config`
* **New Data Source:** `awscc_sagemaker_endpoint_configs`
* **New List Resource:** `awscc_chime_media_pipeline_kinesis_video_stream_pool`
* **New List Resource:** `awscc_codebuild_report_group`
* **New List Resource:** `awscc_ec2_ipam_external_resource_verification_token`
* **New List Resource:** `awscc_fsx_volume`
* **New List Resource:** `awscc_pricingplanmanager_subscription`
* **New List Resource:** `awscc_sagemaker_endpoint_config`
* **New Resource:** `awscc_appconfig_experiment_run`
* **New Resource:** `awscc_chime_media_pipeline_kinesis_video_stream_pool`
* **New Resource:** `awscc_codebuild_report_group`
* **New Resource:** `awscc_ec2_ipam_external_resource_verification_token`
* **New Resource:** `awscc_fsx_volume`
* **New Resource:** `awscc_pricingplanmanager_subscription`
* **New Resource:** `awscc_sagemaker_endpoint_config`

## 1.99.0 (August 28, 2026)

NOTES:

* provider: Schema generation can now deduplicate schema code when a schema requires it, enabling support for very large or deeply-nested resources that previously could not be generated. The capability is unused in this release and, on its own, introduces no change to generated code or runtime behavior. ([#3270](https://github.com/hashicorp/terraform-provider-awscc/pull/3270))

FEATURES:

* **New Data Source:** `awscc_amplify_webhook`
* **New Data Source:** `awscc_appstream_user`
* **New Data Source:** `awscc_appstream_users`
* **New Data Source:** `awscc_appsync_type`
* **New Data Source:** `awscc_bedrock_session`
* **New Data Source:** `awscc_bedrock_sessions`
* **New Data Source:** `awscc_cases_case`
* **New Data Source:** `awscc_chime_app_instance_user`
* **New Data Source:** `awscc_cloudformation_change_set`
* **New Data Source:** `awscc_codebuild_source_credential`
* **New Data Source:** `awscc_codebuild_source_credentials`
* **New Data Source:** `awscc_codecommit_repositories`
* **New Data Source:** `awscc_codecommit_repository`
* **New Data Source:** `awscc_codeconnections_host`
* **New Data Source:** `awscc_codeconnections_hosts`
* **New Data Source:** `awscc_dataexchange_event_action`
* **New Data Source:** `awscc_dataexchange_event_actions`
* **New Data Source:** `awscc_dax_parameter_group`
* **New Data Source:** `awscc_dax_parameter_groups`
* **New Data Source:** `awscc_deadline_budget`
* **New Data Source:** `awscc_deadline_worker`
* **New Data Source:** `awscc_docdb_db_cluster_parameter_group`
* **New Data Source:** `awscc_docdb_db_cluster_parameter_groups`
* **New Data Source:** `awscc_ec2_fpga_image`
* **New Data Source:** `awscc_ec2_fpga_images`
* **New Data Source:** `awscc_ecs_daemon_task_definition`
* **New Data Source:** `awscc_ecs_daemon_task_definitions`
* **New Data Source:** `awscc_glue_connection`
* **New Data Source:** `awscc_glue_session`
* **New Data Source:** `awscc_glue_sessions`
* **New Data Source:** `awscc_guardduty_custom_detection_rule_association`
* **New Data Source:** `awscc_guardduty_custom_detection_rule_associations`
* **New Data Source:** `awscc_identitystore_user`
* **New Data Source:** `awscc_iot_stream`
* **New Data Source:** `awscc_iot_streams`
* **New Data Source:** `awscc_iotsecuretunneling_tunnel`
* **New Data Source:** `awscc_iotsecuretunneling_tunnels`
* **New Data Source:** `awscc_kendra_query_suggestions_block_list`
* **New Data Source:** `awscc_kendra_thesaurus`
* **New Data Source:** `awscc_lambda_resource_policy`
* **New Data Source:** `awscc_lightsail_contact_method`
* **New Data Source:** `awscc_lightsail_contact_methods`
* **New Data Source:** `awscc_mediatailor_prefetch_schedule`
* **New Data Source:** `awscc_mgn_network_migration_definition`
* **New Data Source:** `awscc_mgn_network_migration_definitions`
* **New Data Source:** `awscc_omics_run_cache`
* **New Data Source:** `awscc_omics_run_caches`
* **New Data Source:** `awscc_personalize_metric_attribution`
* **New Data Source:** `awscc_personalize_metric_attributions`
* **New Data Source:** `awscc_quicksight_flow`
* **New Data Source:** `awscc_quicksight_flows`
* **New Data Source:** `awscc_rds_cluster_snapshot`
* **New Data Source:** `awscc_rds_cluster_snapshots`
* **New Data Source:** `awscc_rds_db_snapshot`
* **New Data Source:** `awscc_rds_db_snapshots`
* **New Data Source:** `awscc_sdb_domain`
* **New Data Source:** `awscc_sdb_domains`
* **New Data Source:** `awscc_supportauthz_support_permit`
* **New Data Source:** `awscc_supportauthz_support_permits`
* **New Data Source:** `awscc_textract_adapter`
* **New Data Source:** `awscc_textract_adapters`
* **New Data Source:** `awscc_translate_parallel_data`
* **New Data Source:** `awscc_translate_parallel_data_plural`
* **New List Resource:** `awscc_appstream_user`
* **New List Resource:** `awscc_bedrock_session`
* **New List Resource:** `awscc_codebuild_source_credential`
* **New List Resource:** `awscc_codecommit_repository`
* **New List Resource:** `awscc_codeconnections_host`
* **New List Resource:** `awscc_dataexchange_event_action`
* **New List Resource:** `awscc_dax_parameter_group`
* **New List Resource:** `awscc_docdb_db_cluster_parameter_group`
* **New List Resource:** `awscc_ec2_fpga_image`
* **New List Resource:** `awscc_ecs_daemon_task_definition`
* **New List Resource:** `awscc_glue_session`
* **New List Resource:** `awscc_guardduty_custom_detection_rule_association`
* **New List Resource:** `awscc_iot_stream`
* **New List Resource:** `awscc_iotsecuretunneling_tunnel`
* **New List Resource:** `awscc_lightsail_contact_method`
* **New List Resource:** `awscc_mgn_network_migration_definition`
* **New List Resource:** `awscc_omics_run_cache`
* **New List Resource:** `awscc_personalize_metric_attribution`
* **New List Resource:** `awscc_quicksight_flow`
* **New List Resource:** `awscc_rds_cluster_snapshot`
* **New List Resource:** `awscc_rds_db_snapshot`
* **New List Resource:** `awscc_sdb_domain`
* **New List Resource:** `awscc_supportauthz_support_permit`
* **New List Resource:** `awscc_textract_adapter`
* **New List Resource:** `awscc_translate_parallel_data`
* **New Resource:** `awscc_amplify_webhook`
* **New Resource:** `awscc_appstream_user`
* **New Resource:** `awscc_appsync_type`
* **New Resource:** `awscc_bedrock_session`
* **New Resource:** `awscc_cases_case`
* **New Resource:** `awscc_chime_app_instance_user`
* **New Resource:** `awscc_cloudformation_change_set`
* **New Resource:** `awscc_codebuild_source_credential`
* **New Resource:** `awscc_codecommit_repository`
* **New Resource:** `awscc_codeconnections_host`
* **New Resource:** `awscc_dataexchange_event_action`
* **New Resource:** `awscc_dax_parameter_group`
* **New Resource:** `awscc_deadline_budget`
* **New Resource:** `awscc_deadline_worker`
* **New Resource:** `awscc_docdb_db_cluster_parameter_group`
* **New Resource:** `awscc_ec2_fpga_image`
* **New Resource:** `awscc_ecs_daemon_task_definition`
* **New Resource:** `awscc_glue_connection`
* **New Resource:** `awscc_glue_session`
* **New Resource:** `awscc_guardduty_custom_detection_rule_association`
* **New Resource:** `awscc_identitystore_user`
* **New Resource:** `awscc_iot_stream`
* **New Resource:** `awscc_iotsecuretunneling_tunnel`
* **New Resource:** `awscc_kendra_query_suggestions_block_list`
* **New Resource:** `awscc_kendra_thesaurus`
* **New Resource:** `awscc_lambda_resource_policy`
* **New Resource:** `awscc_lightsail_contact_method`
* **New Resource:** `awscc_mediatailor_prefetch_schedule`
* **New Resource:** `awscc_mgn_network_migration_definition`
* **New Resource:** `awscc_omics_run_cache`
* **New Resource:** `awscc_personalize_metric_attribution`
* **New Resource:** `awscc_quicksight_flow`
* **New Resource:** `awscc_rds_cluster_snapshot`
* **New Resource:** `awscc_rds_db_snapshot`
* **New Resource:** `awscc_sdb_domain`
* **New Resource:** `awscc_supportauthz_support_permit`
* **New Resource:** `awscc_textract_adapter`
* **New Resource:** `awscc_translate_parallel_data`

BUG FIXES:

* provider: Fix `UpdateResource` patches for order-unstable list attributes (CloudFormation `insertionOrder: false`, represented as Terraform sets). When Cloud Control returned elements in a different order than state, generated patches could pair fields with the wrong element or fail with an index out-of-bound error (e.g. `awscc_connect_hours_of_operation`, `awscc_connect_security_profile`). ([#3275](https://github.com/hashicorp/terraform-provider-awscc/pull/3275))

## 1.98.0 (August 19, 2026)

NOTES:

* provider: The provider level retry handling added for `ThrottlingException` errors is a temporary measure to work around the absence of retry handling in the upstream AWS service SDK. This is being tracked in an [upstream Go SDK issue](https://github.com/aws/aws-sdk-go-v2/issues/3248). Once this addressed upstream, the provider retry handling will be reverted.

FEATURES:

* **New Data Source:** `awscc_accountaccess_application`
* **New Data Source:** `awscc_accountaccess_applications`
* **New Data Source:** `awscc_accountaccess_entitlement`
* **New Data Source:** `awscc_agentregistry_registries`
* **New Data Source:** `awscc_agentregistry_registry`
* **New Data Source:** `awscc_agentregistry_registry_record`
* **New Data Source:** `awscc_apigatewayv2_api_gateway_managed_overrides`
* **New Data Source:** `awscc_chime_channel_flow`
* **New Data Source:** `awscc_connect_metric`
* **New Data Source:** `awscc_connect_metrics`
* **New Data Source:** `awscc_devopsagent_asset`
* **New Data Source:** `awscc_devopsagent_trigger`
* **New Data Source:** `awscc_dms_replication_subnet_group`
* **New Data Source:** `awscc_dms_replication_subnet_groups`
* **New Data Source:** `awscc_docdb_db_subnet_group`
* **New Data Source:** `awscc_docdb_db_subnet_groups`
* **New Data Source:** `awscc_drs_source_network`
* **New Data Source:** `awscc_drs_source_networks`
* **New Data Source:** `awscc_dynamodb_backup`
* **New Data Source:** `awscc_dynamodb_backups`
* **New Data Source:** `awscc_eks_certificate_authority`
* **New Data Source:** `awscc_glue_ml_transform`
* **New Data Source:** `awscc_glue_ml_transforms`
* **New Data Source:** `awscc_inspectorv2_connector`
* **New Data Source:** `awscc_inspectorv2_connectors`
* **New Data Source:** `awscc_logs_storage_tier_policies`
* **New Data Source:** `awscc_logs_storage_tier_policy`
* **New Data Source:** `awscc_quicksight_dlp_setting`
* **New Data Source:** `awscc_quicksight_dlp_settings`
* **New Data Source:** `awscc_quicksight_limits_profile`
* **New Data Source:** `awscc_quicksight_limits_profiles`
* **New Data Source:** `awscc_servicediscovery_private_dns_namespace`
* **New Data Source:** `awscc_servicediscovery_private_dns_namespaces`
* **New Data Source:** `awscc_servicediscovery_public_dns_namespace`
* **New Data Source:** `awscc_servicediscovery_public_dns_namespaces`
* **New Data Source:** `awscc_ses_receipt_filter`
* **New Data Source:** `awscc_ses_receipt_filters`
* **New Data Source:** `awscc_ses_receipt_rule_set`
* **New Data Source:** `awscc_ses_receipt_rule_sets`
* **New Data Source:** `awscc_wellarchitected_workload`
* **New Data Source:** `awscc_wellarchitected_workloads`
* **New List Resource:** `awscc_accountaccess_application`
* **New List Resource:** `awscc_agentregistry_registry`
* **New List Resource:** `awscc_connect_metric`
* **New List Resource:** `awscc_dms_replication_subnet_group`
* **New List Resource:** `awscc_docdb_db_subnet_group`
* **New List Resource:** `awscc_drs_source_network`
* **New List Resource:** `awscc_dynamodb_backup`
* **New List Resource:** `awscc_glue_ml_transform`
* **New List Resource:** `awscc_inspectorv2_connector`
* **New List Resource:** `awscc_logs_storage_tier_policy`
* **New List Resource:** `awscc_quicksight_dlp_setting`
* **New List Resource:** `awscc_quicksight_limits_profile`
* **New List Resource:** `awscc_servicediscovery_private_dns_namespace`
* **New List Resource:** `awscc_servicediscovery_public_dns_namespace`
* **New List Resource:** `awscc_ses_receipt_filter`
* **New List Resource:** `awscc_ses_receipt_rule_set`
* **New List Resource:** `awscc_wellarchitected_workload`
* **New Resource:** `awscc_accountaccess_application`
* **New Resource:** `awscc_accountaccess_entitlement`
* **New Resource:** `awscc_agentregistry_registry`
* **New Resource:** `awscc_agentregistry_registry_record`
* **New Resource:** `awscc_apigatewayv2_api_gateway_managed_overrides`
* **New Resource:** `awscc_chime_channel_flow`
* **New Resource:** `awscc_connect_metric`
* **New Resource:** `awscc_devopsagent_asset`
* **New Resource:** `awscc_devopsagent_trigger`
* **New Resource:** `awscc_dms_replication_subnet_group`
* **New Resource:** `awscc_docdb_db_subnet_group`
* **New Resource:** `awscc_drs_source_network`
* **New Resource:** `awscc_dynamodb_backup`
* **New Resource:** `awscc_eks_certificate_authority`
* **New Resource:** `awscc_glue_ml_transform`
* **New Resource:** `awscc_inspectorv2_connector`
* **New Resource:** `awscc_logs_storage_tier_policy`
* **New Resource:** `awscc_quicksight_dlp_setting`
* **New Resource:** `awscc_quicksight_limits_profile`
* **New Resource:** `awscc_servicediscovery_private_dns_namespace`
* **New Resource:** `awscc_servicediscovery_public_dns_namespace`
* **New Resource:** `awscc_ses_receipt_filter`
* **New Resource:** `awscc_ses_receipt_rule_set`
* **New Resource:** `awscc_wellarchitected_workload`

BUG FIXES:

* provider: Add retry handling for CloudControl `ThrottlingException` errors

## 1.97.0 (August 12, 2026)

FEATURES:

* **New Data Source:** `awscc_accessanalyzer_archive_rule`
* **New Data Source:** `awscc_apigatewayv2_portal_product`
* **New Data Source:** `awscc_apigatewayv2_portal_products`
* **New Data Source:** `awscc_appconfig_experiment_definition`
* **New Data Source:** `awscc_bedrockagentcore_capacity_provider`
* **New Data Source:** `awscc_bedrockagentcore_capacity_providers`
* **New Data Source:** `awscc_bedrockagentcore_gateway_rate_limit`
* **New Data Source:** `awscc_bedrockagentcore_gateway_rule`
* **New Data Source:** `awscc_cloudhsm_cluster`
* **New Data Source:** `awscc_cloudhsm_clusters`
* **New Data Source:** `awscc_dataexchange_data_set`
* **New Data Source:** `awscc_dataexchange_data_sets`
* **New Data Source:** `awscc_elasticache_serverless_cache_snapshot`
* **New Data Source:** `awscc_elasticache_serverless_cache_snapshots`
* **New Data Source:** `awscc_glue_classifier`
* **New Data Source:** `awscc_glue_classifiers`
* **New Data Source:** `awscc_glue_custom_entity_type`
* **New Data Source:** `awscc_glue_custom_entity_types`
* **New Data Source:** `awscc_glue_data_quality_ruleset`
* **New Data Source:** `awscc_glue_data_quality_rulesets`
* **New Data Source:** `awscc_glue_security_configuration`
* **New Data Source:** `awscc_glue_security_configurations`
* **New Data Source:** `awscc_glue_table_optimizer`
* **New Data Source:** `awscc_iot_job`
* **New Data Source:** `awscc_iot_jobs`
* **New Data Source:** `awscc_mediatailor_function`
* **New Data Source:** `awscc_mediatailor_functions`
* **New Data Source:** `awscc_opensearch_data_source`
* **New Data Source:** `awscc_personalize_event_tracker`
* **New Data Source:** `awscc_personalize_event_trackers`
* **New Data Source:** `awscc_rekognition_dataset`
* **New Data Source:** `awscc_sagemaker_artifact`
* **New Data Source:** `awscc_sagemaker_artifacts`
* **New Data Source:** `awscc_sagemaker_human_task_ui`
* **New Data Source:** `awscc_sagemaker_human_task_uis`
* **New Data Source:** `awscc_sagemaker_workforce`
* **New Data Source:** `awscc_sagemaker_workforces`
* **New Data Source:** `awscc_securityagent_artifact`
* **New Data Source:** `awscc_serverlessrepo_application`
* **New Data Source:** `awscc_serverlessrepo_applications`
* **New Data Source:** `awscc_ssm_cloud_connector`
* **New Data Source:** `awscc_ssm_cloud_connectors`
* **New Data Source:** `awscc_transfer_host_key`
* **New Data Source:** `awscc_wickr_network`
* **New Data Source:** `awscc_wickr_networks`
* **New List Resource:** `awscc_apigatewayv2_portal_product`
* **New List Resource:** `awscc_bedrockagentcore_capacity_provider`
* **New List Resource:** `awscc_cloudhsm_cluster`
* **New List Resource:** `awscc_dataexchange_data_set`
* **New List Resource:** `awscc_elasticache_serverless_cache_snapshot`
* **New List Resource:** `awscc_glue_classifier`
* **New List Resource:** `awscc_glue_custom_entity_type`
* **New List Resource:** `awscc_glue_data_quality_ruleset`
* **New List Resource:** `awscc_glue_security_configuration`
* **New List Resource:** `awscc_iot_job`
* **New List Resource:** `awscc_mediatailor_function`
* **New List Resource:** `awscc_personalize_event_tracker`
* **New List Resource:** `awscc_sagemaker_artifact`
* **New List Resource:** `awscc_sagemaker_human_task_ui`
* **New List Resource:** `awscc_sagemaker_workforce`
* **New List Resource:** `awscc_serverlessrepo_application`
* **New List Resource:** `awscc_ssm_cloud_connector`
* **New List Resource:** `awscc_wickr_network`
* **New Resource:** `awscc_accessanalyzer_archive_rule`
* **New Resource:** `awscc_apigatewayv2_portal_product`
* **New Resource:** `awscc_appconfig_experiment_definition`
* **New Resource:** `awscc_bedrockagentcore_capacity_provider`
* **New Resource:** `awscc_bedrockagentcore_gateway_rate_limit`
* **New Resource:** `awscc_bedrockagentcore_gateway_rule`
* **New Resource:** `awscc_cloudhsm_cluster`
* **New Resource:** `awscc_dataexchange_data_set`
* **New Resource:** `awscc_elasticache_serverless_cache_snapshot`
* **New Resource:** `awscc_glue_classifier`
* **New Resource:** `awscc_glue_custom_entity_type`
* **New Resource:** `awscc_glue_data_quality_ruleset`
* **New Resource:** `awscc_glue_security_configuration`
* **New Resource:** `awscc_glue_table_optimizer`
* **New Resource:** `awscc_iot_job`
* **New Resource:** `awscc_mediatailor_function`
* **New Resource:** `awscc_opensearch_data_source`
* **New Resource:** `awscc_personalize_event_tracker`
* **New Resource:** `awscc_rekognition_dataset`
* **New Resource:** `awscc_sagemaker_artifact`
* **New Resource:** `awscc_sagemaker_human_task_ui`
* **New Resource:** `awscc_sagemaker_workforce`
* **New Resource:** `awscc_securityagent_artifact`
* **New Resource:** `awscc_serverlessrepo_application`
* **New Resource:** `awscc_ssm_cloud_connector`
* **New Resource:** `awscc_transfer_host_key`
* **New Resource:** `awscc_wickr_network`

## 1.96.0 (August 6, 2026)

BUG FIXES:

* data-source/awscc_bedrockagentcore_gateway: Set correct schema type `protocol_type` attribute ([#3255](https://github.com/hashicorp/terraform-provider-awscc/pull/3255))
* data-source/awscc_ses_mail_manager_ingress_point: Set correct schema type for `network_configuration.public_network_configuration.ip_type` attribute ([#3255](https://github.com/hashicorp/terraform-provider-awscc/pull/3255))
* resource/awscc_bedrockagentcore_gateway: Set correct schema type `protocol_type` argument ([#3255](https://github.com/hashicorp/terraform-provider-awscc/pull/3255))
* resource/awscc_ses_mail_manager_ingress_point: Set correct schema type for `network_configuration.public_network_configuration.ip_type` argument ([#3255](https://github.com/hashicorp/terraform-provider-awscc/pull/3255))

FEATURES:

* **New Data Source:** `awscc_bedrockagentcore_harness_endpoint`
* **New Data Source:** `awscc_dms_endpoint`
* **New Data Source:** `awscc_dms_endpoints`
* **New Data Source:** `awscc_dms_event_subscription`
* **New Data Source:** `awscc_dms_event_subscriptions`
* **New Data Source:** `awscc_glue_workflow`
* **New Data Source:** `awscc_glue_workflows`
* **New Data Source:** `awscc_licensemanager_license_asset_rule_set`
* **New Data Source:** `awscc_licensemanager_license_asset_rule_sets`
* **New Data Source:** `awscc_mediaconvert_preset`
* **New Data Source:** `awscc_mediaconvert_presets`
* **New Data Source:** `awscc_quicksight_topic_v2`
* **New Data Source:** `awscc_quicksight_topic_v2s`
* **New Data Source:** `awscc_redshift_snapshot_schedule`
* **New Data Source:** `awscc_redshift_snapshot_schedules`
* **New Data Source:** `awscc_ssm_service_setting`
* **New List Resource:** `awscc_dms_endpoint`
* **New List Resource:** `awscc_dms_event_subscription`
* **New List Resource:** `awscc_glue_workflow`
* **New List Resource:** `awscc_licensemanager_license_asset_rule_set`
* **New List Resource:** `awscc_mediaconvert_preset`
* **New List Resource:** `awscc_quicksight_topic_v2`
* **New List Resource:** `awscc_redshift_snapshot_schedule`
* **New Resource:** `awscc_bedrockagentcore_harness_endpoint`
* **New Resource:** `awscc_dms_endpoint`
* **New Resource:** `awscc_dms_event_subscription`
* **New Resource:** `awscc_glue_workflow`
* **New Resource:** `awscc_licensemanager_license_asset_rule_set`
* **New Resource:** `awscc_mediaconvert_preset`
* **New Resource:** `awscc_quicksight_topic_v2`
* **New Resource:** `awscc_redshift_snapshot_schedule`
* **New Resource:** `awscc_ssm_service_setting`

## 1.95.0 (July 30, 2026)

FEATURES:

* **New Data Source:** `awscc_backup_legal_hold`
* **New Data Source:** `awscc_backup_legal_holds`
* **New Data Source:** `awscc_certificatemanager_certificate`
* **New Data Source:** `awscc_certificatemanager_certificates`
* **New Data Source:** `awscc_ec2_transit_gateway_policy_table_entry`
* **New Data Source:** `awscc_msk_channel`
* **New Data Source:** `awscc_msk_channels`
* **New Data Source:** `awscc_networkflowmonitor_monitor`
* **New Data Source:** `awscc_networkflowmonitor_monitors`
* **New Data Source:** `awscc_quicksight_agent`
* **New Data Source:** `awscc_quicksight_space`
* **New Data Source:** `awscc_scn_dataset`
* **New Data Source:** `awscc_scn_namespace`
* **New Data Source:** `awscc_servicediscovery_service`
* **New Data Source:** `awscc_servicediscovery_services`
* **New Data Source:** `awscc_ssm_ops_item`
* **New Data Source:** `awscc_ssm_ops_items`
* **New List Resource:** `awscc_backup_legal_hold`
* **New List Resource:** `awscc_certificatemanager_certificate`
* **New List Resource:** `awscc_msk_channel`
* **New List Resource:** `awscc_networkflowmonitor_monitor`
* **New List Resource:** `awscc_servicediscovery_service`
* **New List Resource:** `awscc_ssm_ops_item`
* **New Resource:** `awscc_backup_legal_hold`
* **New Resource:** `awscc_certificatemanager_certificate`
* **New Resource:** `awscc_ec2_transit_gateway_policy_table_entry`
* **New Resource:** `awscc_msk_channel`
* **New Resource:** `awscc_networkflowmonitor_monitor`
* **New Resource:** `awscc_quicksight_agent`
* **New Resource:** `awscc_quicksight_space`
* **New Resource:** `awscc_scn_dataset`
* **New Resource:** `awscc_scn_namespace`
* **New Resource:** `awscc_servicediscovery_service`
* **New Resource:** `awscc_ssm_ops_item`

## 1.94.0 (July 22, 2026)

FEATURES:

* **New Data Source:** `awscc_auditmanager_assessment_framework`
* **New Data Source:** `awscc_auditmanager_assessment_frameworks`
* **New Data Source:** `awscc_bedrock_knowledge_base_policy`
* **New Data Source:** `awscc_cloudformation_generated_template`
* **New Data Source:** `awscc_cloudformation_generated_templates`
* **New Data Source:** `awscc_dms_certificate`
* **New Data Source:** `awscc_dms_certificates`
* **New Data Source:** `awscc_docdb_event_subscription`
* **New Data Source:** `awscc_docdb_event_subscriptions`
* **New Data Source:** `awscc_ec2_transit_gateway_policy_table_association`
* **New Data Source:** `awscc_glue_blueprint`
* **New Data Source:** `awscc_glue_blueprints`
* **New Data Source:** `awscc_glue_user_defined_function`
* **New Data Source:** `awscc_healthlake_data_transformation_profile`
* **New Data Source:** `awscc_quicksight_knowledge_base`
* **New Data Source:** `awscc_quicksight_knowledge_bases`
* **New Data Source:** `awscc_sagemaker_action`
* **New Data Source:** `awscc_sagemaker_actions`
* **New Data Source:** `awscc_sagemaker_context`
* **New Data Source:** `awscc_sagemaker_contexts`
* **New Data Source:** `awscc_sagemaker_experiment`
* **New Data Source:** `awscc_sagemaker_experiment_trial_component`
* **New Data Source:** `awscc_sagemaker_experiment_trial_components`
* **New Data Source:** `awscc_sagemaker_experiments`
* **New Data Source:** `awscc_sagemaker_trial_component`
* **New Data Source:** `awscc_sagemaker_trial_components`
* **New Data Source:** `awscc_smsvoice_registration`
* **New Data Source:** `awscc_smsvoice_registrations`
* **New Data Source:** `awscc_storagegateway_tape_pool`
* **New Data Source:** `awscc_storagegateway_tape_pools`
* **New Data Source:** `awscc_transcribe_vocabulary_filter`
* **New Data Source:** `awscc_transcribe_vocabulary_filters`
* **New Data Source:** `awscc_wellarchitected_lens`
* **New Data Source:** `awscc_wellarchitected_lenses`
* **New Data Source:** `awscc_wellarchitected_profile`
* **New Data Source:** `awscc_wellarchitected_profiles`
* **New Data Source:** `awscc_wellarchitected_review_template`
* **New Data Source:** `awscc_wellarchitected_review_templates`
* **New Data Source:** `awscc_workspaces_workspace_ip_group`
* **New Data Source:** `awscc_workspaces_workspace_ip_groups`
* **New List Resource:** `awscc_auditmanager_assessment_framework`
* **New List Resource:** `awscc_cloudformation_generated_template`
* **New List Resource:** `awscc_dms_certificate`
* **New List Resource:** `awscc_docdb_event_subscription`
* **New List Resource:** `awscc_glue_blueprint`
* **New List Resource:** `awscc_quicksight_knowledge_base`
* **New List Resource:** `awscc_sagemaker_action`
* **New List Resource:** `awscc_sagemaker_context`
* **New List Resource:** `awscc_sagemaker_experiment`
* **New List Resource:** `awscc_sagemaker_experiment_trial_component`
* **New List Resource:** `awscc_sagemaker_trial_component`
* **New List Resource:** `awscc_smsvoice_registration`
* **New List Resource:** `awscc_storagegateway_tape_pool`
* **New List Resource:** `awscc_transcribe_vocabulary_filter`
* **New List Resource:** `awscc_wellarchitected_lens`
* **New List Resource:** `awscc_wellarchitected_profile`
* **New List Resource:** `awscc_wellarchitected_review_template`
* **New List Resource:** `awscc_workspaces_workspace_ip_group`
* **New Resource:** `awscc_auditmanager_assessment_framework`
* **New Resource:** `awscc_bedrock_knowledge_base_policy`
* **New Resource:** `awscc_cloudformation_generated_template`
* **New Resource:** `awscc_dms_certificate`
* **New Resource:** `awscc_docdb_event_subscription`
* **New Resource:** `awscc_ec2_transit_gateway_policy_table_association`
* **New Resource:** `awscc_glue_blueprint`
* **New Resource:** `awscc_glue_user_defined_function`
* **New Resource:** `awscc_healthlake_data_transformation_profile`
* **New Resource:** `awscc_quicksight_knowledge_base`
* **New Resource:** `awscc_sagemaker_action`
* **New Resource:** `awscc_sagemaker_context`
* **New Resource:** `awscc_sagemaker_experiment`
* **New Resource:** `awscc_sagemaker_experiment_trial_component`
* **New Resource:** `awscc_sagemaker_trial_component`
* **New Resource:** `awscc_smsvoice_registration`
* **New Resource:** `awscc_storagegateway_tape_pool`
* **New Resource:** `awscc_transcribe_vocabulary_filter`
* **New Resource:** `awscc_wellarchitected_lens`
* **New Resource:** `awscc_wellarchitected_profile`
* **New Resource:** `awscc_wellarchitected_review_template`
* **New Resource:** `awscc_workspaces_workspace_ip_group`

## 1.93.0 (July 15, 2026)

FEATURES:

* **New Data Source:** `awscc_cleanrooms_intermediate_table`
* **New Data Source:** `awscc_connect_data_lake_association`
* **New Data Source:** `awscc_ec2_transit_gateway_policy_table`
* **New Data Source:** `awscc_ec2_transit_gateway_policy_tables`
* **New Data Source:** `awscc_securityhub_connector`
* **New Data Source:** `awscc_securityhub_connectors`
* **New List Resource:** `awscc_ec2_transit_gateway_policy_table`
* **New List Resource:** `awscc_securityhub_connector`
* **New Resource:** `awscc_cleanrooms_intermediate_table`
* **New Resource:** `awscc_connect_data_lake_association`
* **New Resource:** `awscc_ec2_transit_gateway_policy_table`
* **New Resource:** `awscc_securityhub_connector`

## 1.92.0 (July 8, 2026)

FEATURES:

* **New Data Source:** `awscc_cloudwatch_insight_rule`
* **New Data Source:** `awscc_cloudwatch_insight_rules`
* **New Data Source:** `awscc_cognito_user_pool_regional_configuration_attachment`
* **New Data Source:** `awscc_cognito_user_pool_replica`
* **New Data Source:** `awscc_config_connector`
* **New Data Source:** `awscc_config_connectors`
* **New Data Source:** `awscc_connect_test_case`
* **New Data Source:** `awscc_customerprofiles_domain_object_type`
* **New Data Source:** `awscc_servicecatalog_accepted_portfolio_share`
* **New Data Source:** `awscc_servicecatalog_accepted_portfolio_shares`
* **New List Resource:** `awscc_cloudwatch_insight_rule`
* **New List Resource:** `awscc_config_connector`
* **New List Resource:** `awscc_servicecatalog_accepted_portfolio_share`
* **New Resource:** `awscc_cloudwatch_insight_rule`
* **New Resource:** `awscc_cognito_user_pool_regional_configuration_attachment`
* **New Resource:** `awscc_cognito_user_pool_replica`
* **New Resource:** `awscc_config_connector`
* **New Resource:** `awscc_connect_test_case`
* **New Resource:** `awscc_customerprofiles_domain_object_type`
* **New Resource:** `awscc_servicecatalog_accepted_portfolio_share`

## 1.91.0 (July 1, 2026)

FEATURES:

* **New Data Source:** `awscc_certificatemanager_acme_domain_validation`
* **New Data Source:** `awscc_certificatemanager_acme_endpoint`
* **New Data Source:** `awscc_certificatemanager_acme_endpoints`
* **New Data Source:** `awscc_certificatemanager_acme_external_account_binding`
* **New Data Source:** `awscc_certificatemanager_acme_external_account_bindings`
* **New Data Source:** `awscc_config_remediation_configuration`
* **New Data Source:** `awscc_config_remediation_configurations`
* **New Data Source:** `awscc_glue_data_catalog_encryption_settings`
* **New Data Source:** `awscc_medialive_node`
* **New Data Source:** `awscc_outposts_site`
* **New Data Source:** `awscc_outposts_sites`
* **New Data Source:** `awscc_quicksight_o_auth_client_application`
* **New Data Source:** `awscc_quicksight_o_auth_client_applications`
* **New Data Source:** `awscc_sagemaker_algorithm`
* **New Data Source:** `awscc_sagemaker_algorithms`
* **New Data Source:** `awscc_sagemaker_hub`
* **New Data Source:** `awscc_sagemaker_hubs`
* **New Data Source:** `awscc_securityagent_security_requirement_pack`
* **New Data Source:** `awscc_securityagent_security_requirement_packs`
* **New List Resource:** `awscc_certificatemanager_acme_endpoint`
* **New List Resource:** `awscc_certificatemanager_acme_external_account_binding`
* **New List Resource:** `awscc_config_remediation_configuration`
* **New List Resource:** `awscc_outposts_site`
* **New List Resource:** `awscc_quicksight_o_auth_client_application`
* **New List Resource:** `awscc_sagemaker_algorithm`
* **New List Resource:** `awscc_sagemaker_hub`
* **New List Resource:** `awscc_securityagent_security_requirement_pack`
* **New Resource:** `awscc_certificatemanager_acme_domain_validation`
* **New Resource:** `awscc_certificatemanager_acme_endpoint`
* **New Resource:** `awscc_certificatemanager_acme_external_account_binding`
* **New Resource:** `awscc_config_remediation_configuration`
* **New Resource:** `awscc_glue_data_catalog_encryption_settings`
* **New Resource:** `awscc_medialive_node`
* **New Resource:** `awscc_outposts_site`
* **New Resource:** `awscc_quicksight_o_auth_client_application`
* **New Resource:** `awscc_sagemaker_algorithm`
* **New Resource:** `awscc_sagemaker_hub`
* **New Resource:** `awscc_securityagent_security_requirement_pack`

## 1.90.0 (June 24, 2026)

BREAKING CHANGES:

* data-source/awscc_omics_annotation_store: The attribute `store_options.tsv_store_options.schema` now returns a list of key-value pairs instead of a list of strings. ([#30207](https://github.com/hashicorp/terraform-provider-awscc/pull/3207))
* data-source/awscc_scheduler_schedule: The attribute `target.ecs_parameters.tags` now returns a list of key-value pairs instead of a list of strings. ([#30207](https://github.com/hashicorp/terraform-provider-awscc/pull/3207))
* resource/awscc_omics_annotation_store: The argument `store_options.tsv_store_options.schema` now expects a list of key-value pairs instead of a list of strings. ([#30207](https://github.com/hashicorp/terraform-provider-awscc/pull/3207))
* resource/awscc_scheduler_schedule: The argument `target.ecs_parameters.tags` now expects a list of key-value pairs instead of a list of strings. ([#30207](https://github.com/hashicorp/terraform-provider-awscc/pull/3207))

FEATURES:

* **New Data Source:** `awscc_devopsagent_service`
* **New Data Source:** `awscc_lambda_microvm_image`
* **New Data Source:** `awscc_lambda_microvm_images`
* **New Data Source:** `awscc_lambda_network_connector`
* **New Data Source:** `awscc_lambda_network_connectors`
* **New List Resource:** `awscc_lambda_microvm_image`
* **New List Resource:** `awscc_lambda_network_connector`
* **New Resource:** `awscc_devopsagent_service`
* **New Resource:** `awscc_lambda_microvm_image`
* **New Resource:** `awscc_lambda_network_connector`

## 1.89.0 (June 17, 2026)

FEATURES:

* **New Data Source:** `awscc_awsexternalanthropic_workspace`
* **New Data Source:** `awscc_awsexternalanthropic_workspaces`
* **New Data Source:** `awscc_bedrockagentcore_configuration_bundle`
* **New Data Source:** `awscc_bedrockagentcore_configuration_bundles`
* **New Data Source:** `awscc_cloudwatch_log_alarm`
* **New Data Source:** `awscc_cloudwatch_log_alarms`
* **New Data Source:** `awscc_elasticloadbalancing_load_balancer`
* **New Data Source:** `awscc_elasticloadbalancing_load_balancers`
* **New Data Source:** `awscc_elementalinference_dictionaries`
* **New Data Source:** `awscc_elementalinference_dictionary`
* **New Data Source:** `awscc_neptune_global_cluster`
* **New Data Source:** `awscc_neptune_global_clusters`
* **New Data Source:** `awscc_sagemaker_mlflow_app`
* **New Data Source:** `awscc_sagemaker_mlflow_apps`
* **New List Resource:** `awscc_awsexternalanthropic_workspace`
* **New List Resource:** `awscc_bedrockagentcore_configuration_bundle`
* **New List Resource:** `awscc_cloudwatch_log_alarm`
* **New List Resource:** `awscc_elasticloadbalancing_load_balancer`
* **New List Resource:** `awscc_elementalinference_dictionary`
* **New List Resource:** `awscc_neptune_global_cluster`
* **New List Resource:** `awscc_sagemaker_mlflow_app`
* **New Resource:** `awscc_awsexternalanthropic_workspace`
* **New Resource:** `awscc_bedrockagentcore_configuration_bundle`
* **New Resource:** `awscc_cloudwatch_log_alarm`
* **New Resource:** `awscc_elasticloadbalancing_load_balancer`
* **New Resource:** `awscc_elementalinference_dictionary`
* **New Resource:** `awscc_neptune_global_cluster`
* **New Resource:** `awscc_sagemaker_mlflow_app`

## 1.88.0 (June 10, 2026)

FEATURES:

* **New Data Source:** `awscc_appstream_stack_fleet_association`
* **New Data Source:** `awscc_bedrockagentcore_payment_manager`
* **New Data Source:** `awscc_bedrockagentcore_payment_managers`
* **New Data Source:** `awscc_bedrockagentcore_resource_policy`
* **New Data Source:** `awscc_resiliencehubv2_service_function`
* **New Data Source:** `awscc_resiliencehubv2_user_journey`
* **New Data Source:** `awscc_rtbfabric_link_routing_rule`
* **New List Resource:** `awscc_bedrockagentcore_payment_manager`
* **New Resource:** `awscc_appstream_stack_fleet_association`
* **New Resource:** `awscc_bedrockagentcore_payment_manager`
* **New Resource:** `awscc_bedrockagentcore_resource_policy`
* **New Resource:** `awscc_resiliencehubv2_service_function`
* **New Resource:** `awscc_resiliencehubv2_user_journey`
* **New Resource:** `awscc_rtbfabric_link_routing_rule`

## 1.87.0 (June 3, 2026)

FEATURES:

* **New Data Source:** `awscc_bedrockagentcore_payment_connector`
* **New Data Source:** `awscc_opensearchserverless_collection_index`
* **New Data Source:** `awscc_resiliencehubv2_policies`
* **New Data Source:** `awscc_resiliencehubv2_policy`
* **New Data Source:** `awscc_resiliencehubv2_service`
* **New Data Source:** `awscc_resiliencehubv2_services`
* **New Data Source:** `awscc_resiliencehubv2_system`
* **New Data Source:** `awscc_resiliencehubv2_systems`
* **New Data Source:** `awscc_verifiedpermissions_policy_store_alias`
* **New Data Source:** `awscc_verifiedpermissions_policy_store_aliases`
* **New List Resource:** `awscc_resiliencehubv2_policy`
* **New List Resource:** `awscc_resiliencehubv2_service`
* **New List Resource:** `awscc_resiliencehubv2_system`
* **New List Resource:** `awscc_verifiedpermissions_policy_store_alias`
* **New Resource:** `awscc_bedrockagentcore_payment_connector`
* **New Resource:** `awscc_opensearchserverless_collection_index`
* **New Resource:** `awscc_resiliencehubv2_policy`
* **New Resource:** `awscc_resiliencehubv2_service`
* **New Resource:** `awscc_resiliencehubv2_system`
* **New Resource:** `awscc_verifiedpermissions_policy_store_alias`

## 1.86.0 (May 27, 2026)

FEATURES:

* **New Data Source:** `awscc_appstream_stack_user_association`
* **New Data Source:** `awscc_bedrockagentcore_harness`
* **New Data Source:** `awscc_bedrockagentcore_harnesses`
* **New List Resource:** `awscc_bedrockagentcore_harness`
* **New Resource:** `awscc_appstream_stack_user_association`
* **New Resource:** `awscc_bedrockagentcore_harness`

## 1.85.0 (May 20, 2026)

BUG FIXES:

* provider: Fix diff showing after upgrade for resources whose list-type attributes (e.g. `tags`, `vpc_config.subnet_ids`, `load_balancer_attributes`) were stored in a different order than CloudFormation returns them. ([#3059](https://github.com/hashicorp/terraform-provider-awscc/issues/3059))

FEATURES:

* **New Data Source:** `awscc_bedrockagentcore_payment_credential_provider`
* **New Data Source:** `awscc_bedrockagentcore_payment_credential_providers`
* **New List Resource:** `awscc_bedrockagentcore_payment_credential_provider`
* **New Resource:** `awscc_bedrockagentcore_payment_credential_provider`

## 1.84.0 (May 13, 2026)

FEATURES:

* No new data sources, list resources, or resources.
* Updated schemas.

## 1.83.0 (May 6, 2026)

FEATURES:

* **New Data Source:** `awscc_chime_app_instance_bot`
* **New Data Source:** `awscc_chime_app_instance_bots`
* **New Data Source:** `awscc_elasticache_cache_cluster`
* **New Data Source:** `awscc_elasticache_cache_clusters`
* **New List Resource:** `awscc_chime_app_instance_bot`
* **New List Resource:** `awscc_elasticache_cache_cluster`
* **New Resource:** `awscc_chime_app_instance_bot`
* **New Resource:** `awscc_elasticache_cache_cluster`

## 1.82.0 (April 29, 2026)

FEATURES:

* **New Data Source:** `awscc_chime_app_instance`
* **New Data Source:** `awscc_chime_app_instances`
* **New Data Source:** `awscc_cloudwatch_otel_enrichment`
* **New Data Source:** `awscc_cloudwatch_otel_enrichments`
* **New Data Source:** `awscc_devopsagent_private_connection`
* **New Data Source:** `awscc_devopsagent_private_connections`
* **New Data Source:** `awscc_workspaces_connection_aliases`
* **New List Resource:** `awscc_chime_app_instance`
* **New List Resource:** `awscc_cloudwatch_otel_enrichment`
* **New List Resource:** `awscc_devopsagent_private_connection`
* **New List Resource:** `awscc_mediaconnect_flow_vpc_interface`
* **New List Resource:** `awscc_workspaces_connection_alias`
* **New Resource:** `awscc_chime_app_instance`
* **New Resource:** `awscc_cloudwatch_otel_enrichment`
* **New Resource:** `awscc_devopsagent_private_connection`

## 1.81.0 (April 22, 2026)

FEATURES:

* No new data sources, list resources, or resources.
* Updated schemas.

## 1.80.0 (April 15, 2026)

FEATURES:

* **New Data Source:** `awscc_neptunegraph_graph_snapshot`
* **New Data Source:** `awscc_neptunegraph_graph_snapshots`
* **New List Resource:** `awscc_neptunegraph_graph_snapshot`
* **New Resource:** `awscc_neptunegraph_graph_snapshot`

## 1.79.0 (April 8, 2026)

FEATURES:

* **New Data Source:** `awscc_bcmpricingcalculator_bill_scenario`
* **New Data Source:** `awscc_bcmpricingcalculator_bill_scenarios`
* **New Data Source:** `awscc_bedrock_data_automation_libraries`
* **New Data Source:** `awscc_bedrock_data_automation_library`
* **New Data Source:** `awscc_bedrock_enforced_guardrail_configuration`
* **New Data Source:** `awscc_bedrock_enforced_guardrail_configurations`
* **New Data Source:** `awscc_bedrock_resource_policy`
* **New Data Source:** `awscc_bedrockagentcore_api_key_credential_provider`
* **New Data Source:** `awscc_bedrockagentcore_api_key_credential_providers`
* **New Data Source:** `awscc_bedrockagentcore_o_auth_2_credential_provider`
* **New Data Source:** `awscc_bedrockagentcore_o_auth_2_credential_providers`
* **New Data Source:** `awscc_braket_spending_limit`
* **New Data Source:** `awscc_braket_spending_limits`
* **New Data Source:** `awscc_ecs_daemon`
* **New Data Source:** `awscc_ecs_daemons`
* **New Data Source:** `awscc_s3files_access_point`
* **New Data Source:** `awscc_s3files_file_system`
* **New Data Source:** `awscc_s3files_file_system_policies`
* **New Data Source:** `awscc_s3files_file_system_policy`
* **New Data Source:** `awscc_s3files_file_systems`
* **New Data Source:** `awscc_s3files_mount_target`
* **New List Resource:** `awscc_bcmpricingcalculator_bill_scenario`
* **New List Resource:** `awscc_bedrock_data_automation_library`
* **New List Resource:** `awscc_bedrock_enforced_guardrail_configuration`
* **New List Resource:** `awscc_bedrockagentcore_api_key_credential_provider`
* **New List Resource:** `awscc_bedrockagentcore_o_auth_2_credential_provider`
* **New List Resource:** `awscc_braket_spending_limit`
* **New List Resource:** `awscc_ecs_daemon`
* **New List Resource:** `awscc_s3files_file_system`
* **New List Resource:** `awscc_s3files_file_system_policy`
* **New Resource:** `awscc_bcmpricingcalculator_bill_scenario`
* **New Resource:** `awscc_bedrock_data_automation_library`
* **New Resource:** `awscc_bedrock_enforced_guardrail_configuration`
* **New Resource:** `awscc_bedrock_resource_policy`
* **New Resource:** `awscc_bedrockagentcore_api_key_credential_provider`
* **New Resource:** `awscc_bedrockagentcore_o_auth_2_credential_provider`
* **New Resource:** `awscc_braket_spending_limit`
* **New Resource:** `awscc_ecs_daemon`
* **New Resource:** `awscc_s3files_access_point`
* **New Resource:** `awscc_s3files_file_system`
* **New Resource:** `awscc_s3files_file_system_policy`
* **New Resource:** `awscc_s3files_mount_target`

## 1.78.0 (April 1, 2026)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_stage`
* **New Data Source:** `awscc_apigatewayv2_stages`
* **New Data Source:** `awscc_appstream_stack`
* **New Data Source:** `awscc_appstream_stacks`
* **New Data Source:** `awscc_customerprofiles_recommender`
* **New Data Source:** `awscc_customerprofiles_recommenders`
* **New Data Source:** `awscc_novaact_workflow_definition`
* **New Data Source:** `awscc_omics_configuration`
* **New Data Source:** `awscc_omics_configurations`
* **New Data Source:** `awscc_sagemaker_model`
* **New Data Source:** `awscc_sagemaker_models`
* **New Data Source:** `awscc_securityagent_agent_space`
* **New Data Source:** `awscc_securityagent_agent_spaces`
* **New Data Source:** `awscc_securityagent_application`
* **New Data Source:** `awscc_securityagent_applications`
* **New Data Source:** `awscc_securityagent_pentest`
* **New Data Source:** `awscc_securityagent_target_domain`
* **New Data Source:** `awscc_securityagent_target_domains`
* **New List Resource:** `awscc_apigatewayv2_stage`
* **New List Resource:** `awscc_appstream_stack`
* **New List Resource:** `awscc_customerprofiles_recommender`
* **New List Resource:** `awscc_omics_configuration`
* **New List Resource:** `awscc_sagemaker_model`
* **New List Resource:** `awscc_securityagent_agent_space`
* **New List Resource:** `awscc_securityagent_application`
* **New List Resource:** `awscc_securityagent_target_domain`
* **New Resource:** `awscc_apigatewayv2_stage`
* **New Resource:** `awscc_appstream_stack`
* **New Resource:** `awscc_customerprofiles_recommender`
* **New Resource:** `awscc_omics_configuration`
* **New Resource:** `awscc_sagemaker_model`
* **New Resource:** `awscc_securityagent_agent_space`
* **New Resource:** `awscc_securityagent_application`
* **New Resource:** `awscc_securityagent_pentest`
* **New Resource:** `awscc_securityagent_target_domain`

## 1.77.0 (March 25, 2026)

FEATURES:

* **New Data Source:** `awscc_batch_quota_share`
* **New Data Source:** `awscc_batch_quota_shares`
* **New Data Source:** `awscc_ec2_ipam_prefix_list_resolver_target`
* **New Data Source:** `awscc_ec2_ipam_prefix_list_resolver_targets`
* **New Data Source:** `awscc_ec2_sql_ha_standby_detected_instance`
* **New Data Source:** `awscc_ec2_sql_ha_standby_detected_instances`
* **New Data Source:** `awscc_interconnect_connection`
* **New Data Source:** `awscc_interconnect_connections`
* **New Data Source:** `awscc_uxc_account_customization`
* **New List Resource:** `awscc_batch_quota_share`
* **New List Resource:** `awscc_ec2_ipam_prefix_list_resolver_target`
* **New List Resource:** `awscc_ec2_sql_ha_standby_detected_instance`
* **New List Resource:** `awscc_interconnect_connection`
* **New Resource:** `awscc_batch_quota_share`
* **New Resource:** `awscc_ec2_ipam_prefix_list_resolver_target`
* **New Resource:** `awscc_ec2_sql_ha_standby_detected_instance`
* **New Resource:** `awscc_interconnect_connection`
* **New Resource:** `awscc_uxc_account_customization`

## 1.76.0 (March 18, 2026)

FEATURES:

* **New Data Source:** `awscc_elementalinference_feed`
* **New Data Source:** `awscc_elementalinference_feeds`
* **New Data Source:** `awscc_glue_catalog`
* **New Data Source:** `awscc_glue_catalogs`
* **New Data Source:** `awscc_observabilityadmin_telemetry_enrichment`
* **New Data Source:** `awscc_observabilityadmin_telemetry_enrichments`
* **New List Resource:** `awscc_elementalinference_feed`
* **New List Resource:** `awscc_glue_catalog`
* **New List Resource:** `awscc_observabilityadmin_telemetry_enrichment`
* **New Resource:** `awscc_elementalinference_feed`
* **New Resource:** `awscc_glue_catalog`
* **New Resource:** `awscc_observabilityadmin_telemetry_enrichment`

## 1.75.0 (March 11, 2026)

FEATURES:

* **New Data Source:** `awscc_cleanroomsml_configured_model_algorithm`
* **New Data Source:** `awscc_cleanroomsml_configured_model_algorithm_association`
* **New Data Source:** `awscc_cleanroomsml_configured_model_algorithm_associations`
* **New Data Source:** `awscc_cleanroomsml_configured_model_algorithms`
* **New Data Source:** `awscc_elasticache_replication_group`
* **New Data Source:** `awscc_elasticache_replication_groups`
* **New Data Source:** `awscc_route53globalresolver_access_source`
* **New Data Source:** `awscc_route53globalresolver_access_token`
* **New Data Source:** `awscc_route53globalresolver_dns_view`
* **New Data Source:** `awscc_route53globalresolver_firewall_domain_list`
* **New Data Source:** `awscc_route53globalresolver_firewall_domain_lists`
* **New Data Source:** `awscc_route53globalresolver_firewall_rule`
* **New Data Source:** `awscc_route53globalresolver_global_resolver`
* **New Data Source:** `awscc_route53globalresolver_global_resolvers`
* **New Data Source:** `awscc_route53globalresolver_hosted_zone_association`
* **New Data Source:** `awscc_servicecatalog_stack_set_constraint`
* **New List Resource:** `awscc_cleanroomsml_configured_model_algorithm`
* **New List Resource:** `awscc_cleanroomsml_configured_model_algorithm_association`
* **New List Resource:** `awscc_elasticache_replication_group`
* **New List Resource:** `awscc_route53globalresolver_firewall_domain_list`
* **New List Resource:** `awscc_route53globalresolver_global_resolver`
* **New Resource:** `awscc_cleanroomsml_configured_model_algorithm`
* **New Resource:** `awscc_cleanroomsml_configured_model_algorithm_association`
* **New Resource:** `awscc_elasticache_replication_group`
* **New Resource:** `awscc_route53globalresolver_access_source`
* **New Resource:** `awscc_route53globalresolver_access_token`
* **New Resource:** `awscc_route53globalresolver_dns_view`
* **New Resource:** `awscc_route53globalresolver_firewall_domain_list`
* **New Resource:** `awscc_route53globalresolver_firewall_rule`
* **New Resource:** `awscc_route53globalresolver_global_resolver`
* **New Resource:** `awscc_route53globalresolver_hosted_zone_association`
* **New Resource:** `awscc_servicecatalog_stack_set_constraint`

## 1.74.0 (March 4, 2026)

FEATURES:

* **New Data Source:** `awscc_bedrockagentcore_browser_profile`
* **New Data Source:** `awscc_bedrockagentcore_browser_profiles`
* **New Data Source:** `awscc_bedrockagentcore_evaluator`
* **New Data Source:** `awscc_bedrockagentcore_evaluators`
* **New Data Source:** `awscc_bedrockagentcore_online_evaluation_config`
* **New Data Source:** `awscc_bedrockagentcore_online_evaluation_configs`
* **New Data Source:** `awscc_bedrockagentcore_policy`
* **New Data Source:** `awscc_bedrockagentcore_policy_engine`
* **New Data Source:** `awscc_bedrockagentcore_policy_engines`
* **New Data Source:** `awscc_bedrockmantle_project`
* **New Data Source:** `awscc_bedrockmantle_projects`
* **New Data Source:** `awscc_connect_contact_flow_module_alias`
* **New Data Source:** `awscc_connect_contact_flow_module_version`
* **New Data Source:** `awscc_connect_contact_flow_module_versions`
* **New Data Source:** `awscc_directconnect_connection`
* **New Data Source:** `awscc_directconnect_connections`
* **New Data Source:** `awscc_directconnect_direct_connect_gateway`
* **New Data Source:** `awscc_directconnect_direct_connect_gateway_association`
* **New Data Source:** `awscc_directconnect_direct_connect_gateways`
* **New Data Source:** `awscc_directconnect_lag`
* **New Data Source:** `awscc_directconnect_lags`
* **New Data Source:** `awscc_directconnect_private_virtual_interface`
* **New Data Source:** `awscc_directconnect_private_virtual_interfaces`
* **New Data Source:** `awscc_directconnect_public_virtual_interface`
* **New Data Source:** `awscc_directconnect_public_virtual_interfaces`
* **New Data Source:** `awscc_directconnect_transit_virtual_interface`
* **New Data Source:** `awscc_directconnect_transit_virtual_interfaces`
* **New Data Source:** `awscc_servicecatalog_portfolio`
* **New Data Source:** `awscc_servicecatalog_portfolios`
* **New List Resource:** `awscc_bedrockagentcore_browser_profile`
* **New List Resource:** `awscc_bedrockagentcore_evaluator`
* **New List Resource:** `awscc_bedrockagentcore_online_evaluation_config`
* **New List Resource:** `awscc_bedrockagentcore_policy_engine`
* **New List Resource:** `awscc_bedrockmantle_project`
* **New List Resource:** `awscc_connect_contact_flow_module_version`
* **New List Resource:** `awscc_directconnect_connection`
* **New List Resource:** `awscc_directconnect_direct_connect_gateway`
* **New List Resource:** `awscc_directconnect_lag`
* **New List Resource:** `awscc_directconnect_private_virtual_interface`
* **New List Resource:** `awscc_directconnect_public_virtual_interface`
* **New List Resource:** `awscc_directconnect_transit_virtual_interface`
* **New List Resource:** `awscc_servicecatalog_portfolio`
* **New Resource:** `awscc_bedrockagentcore_browser_profile`
* **New Resource:** `awscc_bedrockagentcore_evaluator`
* **New Resource:** `awscc_bedrockagentcore_online_evaluation_config`
* **New Resource:** `awscc_bedrockagentcore_policy`
* **New Resource:** `awscc_bedrockagentcore_policy_engine`
* **New Resource:** `awscc_bedrockmantle_project`
* **New Resource:** `awscc_connect_contact_flow_module_alias`
* **New Resource:** `awscc_connect_contact_flow_module_version`
* **New Resource:** `awscc_directconnect_connection`
* **New Resource:** `awscc_directconnect_direct_connect_gateway`
* **New Resource:** `awscc_directconnect_direct_connect_gateway_association`
* **New Resource:** `awscc_directconnect_lag`
* **New Resource:** `awscc_directconnect_private_virtual_interface`
* **New Resource:** `awscc_directconnect_public_virtual_interface`
* **New Resource:** `awscc_directconnect_transit_virtual_interface`
* **New Resource:** `awscc_servicecatalog_portfolio`

## 1.73.0 (Feburary 25, 2026)

FEATURES:

* **New Data Source:** `awscc_computeoptimizer_automation_rule`
* **New Data Source:** `awscc_computeoptimizer_automation_rules`
* **New Data Source:** `awscc_servicecatalog_launch_role_constraint`
* **New Data Source:** `awscc_ssm_maintenance_window`
* **New Data Source:** `awscc_ssm_maintenance_windows`
* **New List Resource:** `awscc_computeoptimizer_automation_rule`
* **New List Resource:** `awscc_ssm_maintenance_window`
* **New Resource:** `awscc_computeoptimizer_automation_rule`
* **New Resource:** `awscc_servicecatalog_launch_role_constraint`
* **New Resource:** `awscc_ssm_maintenance_window`

## 1.72.0 (Feburary 18, 2026)

FEATURES:

* **New Data Source:** `awscc_cloudwatch_alarm_mute_rule`
* **New Data Source:** `awscc_cloudwatch_alarm_mute_rules`
* **New Data Source:** `awscc_connect_notification`
* **New Data Source:** `awscc_ec2_ipam_prefix_list_resolver`
* **New Data Source:** `awscc_ec2_ipam_prefix_list_resolvers`
* **New Data Source:** `awscc_ses_custom_verification_email_template`
* **New Data Source:** `awscc_ses_custom_verification_email_templates`
* **New Data Source:** `awscc_timestream_influx_db_cluster`
* **New Data Source:** `awscc_timestream_influx_db_clusters`
* **New Resource:** `awscc_cloudwatch_alarm_mute_rule`
* **New Resource:** `awscc_connect_notification`
* **New Resource:** `awscc_ec2_ipam_prefix_list_resolver`
* **New Resource:** `awscc_ses_custom_verification_email_template`
* **New Resource:** `awscc_timestream_influx_db_cluster`

## 1.71.0 (Feburary 11, 2026)

FEATURES:

* **New Data Source:** `awscc_codedeploy_deployment_group`
* **New Data Source:** `awscc_logs_scheduled_queries`
* **New Data Source:** `awscc_logs_scheduled_query`
* **New Data Source:** `awscc_msk_topic`
* **New Data Source:** `awscc_msk_topics`
* **New List Resource:** `awscc_logs_scheduled_query`
* **New List Resource:** `awscc_msk_topic`
* **New Resource:** `awscc_codedeploy_deployment_group`
* **New Resource:** `awscc_logs_scheduled_query`
* **New Resource:** `awscc_msk_topic`

## 1.70.0 (February 4, 2026)

FEATURES:

* No new data sources, list resources, or resources.
* Update attributes and documentation for data sources and resources in Connect, DynamoDB, EC2, GameLift, Lambda, License Manager, Notifications, OSS, PCS, SES, and Transfer.

## 1.69.0 (January 28, 2026)

FEATURES:

* **New Data Source:** `awscc_backup_tiering_configuration`
* **New Data Source:** `awscc_backup_tiering_configurations`
* **New Data Source:** `awscc_docdb_global_cluster`
* **New Data Source:** `awscc_docdb_global_clusters`
* **New Data Source:** `awscc_emrcontainers_security_configurations`
* **New Data Source:** `awscc_lightsail_database_snapshot`
* **New Data Source:** `awscc_lightsail_database_snapshots`
* **New Data Source:** `awscc_mwaaserverless_workflow`
* **New Data Source:** `awscc_mwaaserverless_workflows`
* **New Data Source:** `awscc_opensearchserverless_collection_group`
* **New Data Source:** `awscc_opensearchserverless_collection_groups`
* **New Data Source:** `awscc_quicksight_action_connector`
* **New Data Source:** `awscc_quicksight_action_connectors`
* **New List Resource:** `awscc_backup_tiering_configuration`
* **New List Resource:** `awscc_docdb_global_cluster`
* **New List Resource:** `awscc_lightsail_database_snapshot`
* **New List Resource:** `awscc_mwaaserverless_workflow`
* **New List Resource:** `awscc_opensearchserverless_collection_group`
* **New List Resource:** `awscc_quicksight_action_connector`
* **New Resource:** `awscc_backup_tiering_configuration`
* **New Resource:** `awscc_docdb_global_cluster`
* **New Resource:** `awscc_lightsail_database_snapshot`
* **New Resource:** `awscc_mwaaserverless_workflow`
* **New Resource:** `awscc_opensearchserverless_collection_group`
* **New Resource:** `awscc_quicksight_action_connector`

## 1.68.0 (January 7, 2026)

BUG FIXES:

* provider: Fix handling of `provider_meta` `user_agent` values where the product name contains a forward slash ([#2959](https://github.com/hashicorp/terraform-provider-awscc/issues/2959))

FEATURES:

* **New Data Source:** `awscc_cases_case_rule`
* **New Data Source:** `awscc_cases_domain`
* **New Data Source:** `awscc_cases_domains`
* **New Data Source:** `awscc_cases_field`
* **New Data Source:** `awscc_cases_layout`
* **New Data Source:** `awscc_cases_template`
* **New Resource:** `awscc_cases_case_rule`
* **New Resource:** `awscc_cases_domain`
* **New Resource:** `awscc_cases_field`
* **New Resource:** `awscc_cases_layout`
* **New Resource:** `awscc_cases_template`

## 1.67.0 (December 17, 2025)

FEATURES:

* provider: The [`provider_meta` block](https://developer.hashicorp.com/terraform/internals/provider-meta) is now supported. The `user_agent` argument enables module authors to include additional product information in the `User-Agent` header sent during all AWS API requests made during Create, Read, Update, and Delete operations.
* **New Data Source:** `awscc_connect_data_table_record`
* **New Data Source:** `awscc_connect_workspace`
* **New Data Source:** `awscc_connect_workspaces`
* **New Data Source:** `awscc_dax_subnet_group`
* **New Data Source:** `awscc_dax_subnet_groups`
* **New Data Source:** `awscc_glue_identity_center_configuration`
* **New Data Source:** `awscc_groundstation_dataflow_endpoint_group_v2`
* **New Data Source:** `awscc_groundstation_dataflow_endpoint_group_v2s`
* **New Data Source:** `awscc_networkmanager_core_network_prefix_list_association`
* **New Data Source:** `awscc_ses_tenant`
* **New Data Source:** `awscc_ses_tenants`
* **New Data Source:** `awscc_ssm_maintenance_window_target`
* **New Data Source:** `awscc_ssm_maintenance_window_task`
* **New List Resource:** `awscc_connect_workspace`
* **New List Resource:** `awscc_dax_subnet_group`
* **New List Resource:** `awscc_groundstation_dataflow_endpoint_group_v2`
* **New List Resource:** `awscc_ses_tenant`
* **New Resource:** `awscc_connect_data_table_record`
* **New Resource:** `awscc_connect_workspace`
* **New Resource:** `awscc_dax_subnet_group`
* **New Resource:** `awscc_glue_identity_center_configuration`
* **New Resource:** `awscc_groundstation_dataflow_endpoint_group_v2`
* **New Resource:** `awscc_networkmanager_core_network_prefix_list_association`
* **New Resource:** `awscc_ses_tenant`
* **New Resource:** `awscc_ssm_maintenance_window_target`
* **New Resource:** `awscc_ssm_maintenance_window_task`

## 1.66.0 (December 4, 2025)

BUG FIXES:

* provider: Fix `Missing Resource Identity After Read` error during refresh when a resource is tainted on create ([#2905](https://github.com/hashicorp/terraform-provider-awscc/pull/2905))

FEATURES:

* **New Data Source:** `awscc_connect_data_table`
* **New Data Source:** `awscc_connect_data_table_attribute`
* **New Data Source:** `awscc_devopsagent_agent_space`
* **New Data Source:** `awscc_devopsagent_agent_spaces`
* **New Data Source:** `awscc_devopsagent_association`
* **New Data Source:** `awscc_eks_capability`
* **New Data Source:** `awscc_lambda_capacity_provider`
* **New Data Source:** `awscc_lambda_capacity_providers`
* **New Data Source:** `awscc_observabilityadmin_s3_table_integration`
* **New Data Source:** `awscc_observabilityadmin_s3_table_integrations`
* **New Data Source:** `awscc_rtbfabric_outbound_external_link`
* **New Data Source:** `awscc_securityhub_connector_v2`
* **New Data Source:** `awscc_securityhub_connector_v2s`
* **New List Resource:** `awscc_devopsagent_agent_space`
* **New List Resource:** `awscc_lambda_capacity_provider`
* **New List Resource:** `awscc_observabilityadmin_s3_table_integration`
* **New List Resource:** `awscc_securityhub_connector_v2`
* **New Resource:** `awscc_connect_data_table`
* **New Resource:** `awscc_connect_data_table_attribute`
* **New Resource:** `awscc_devopsagent_agent_space`
* **New Resource:** `awscc_devopsagent_association`
* **New Resource:** `awscc_eks_capability`
* **New Resource:** `awscc_lambda_capacity_provider`
* **New Resource:** `awscc_observabilityadmin_s3_table_integration`
* **New Resource:** `awscc_rtbfabric_outbound_external_link`
* **New Resource:** `awscc_securityhub_connector_v2`

## 1.65.0 (November 24, 2025)

FEATURES:

* **New Data Source:** `awscc_cloudfront_connection_function`
* **New Data Source:** `awscc_cloudfront_connection_functions`
* **New Data Source:** `awscc_cloudfront_trust_store`
* **New Data Source:** `awscc_cloudfront_trust_stores`
* **New Data Source:** `awscc_cognito_terms`
* **New Data Source:** `awscc_ec2_transit_gateway_metering_policies`
* **New Data Source:** `awscc_ec2_transit_gateway_metering_policy`
* **New Data Source:** `awscc_ec2_transit_gateway_metering_policy_entry`
* **New Data Source:** `awscc_ec2_vpc_encryption_control`
* **New Data Source:** `awscc_ec2_vpc_encryption_controls`
* **New Data Source:** `awscc_ec2_vpn_concentrator`
* **New Data Source:** `awscc_ec2_vpn_concentrators`
* **New Data Source:** `awscc_ecr_pull_time_update_exclusion`
* **New Data Source:** `awscc_ecr_pull_time_update_exclusions`
* **New Data Source:** `awscc_ecr_signing_configuration`
* **New Data Source:** `awscc_ecr_signing_configurations`
* **New Data Source:** `awscc_ecs_express_gateway_service`
* **New Data Source:** `awscc_glue_integration`
* **New Data Source:** `awscc_glue_integrations`
* **New List Resource:** `awscc_cloudfront_connection_function`
* **New List Resource:** `awscc_cloudfront_trust_store`
* **New List Resource:** `awscc_ec2_transit_gateway_metering_policy`
* **New List Resource:** `awscc_ec2_vpc_encryption_control`
* **New List Resource:** `awscc_ec2_vpn_concentrator`
* **New List Resource:** `awscc_ecr_pull_time_update_exclusion`
* **New List Resource:** `awscc_ecr_signing_configuration`
* **New List Resource:** `awscc_glue_integration`
* **New Resource:** `awscc_cloudfront_connection_function`
* **New Resource:** `awscc_cloudfront_trust_store`
* **New Resource:** `awscc_cognito_terms`
* **New Resource:** `awscc_ec2_transit_gateway_metering_policy`
* **New Resource:** `awscc_ec2_transit_gateway_metering_policy_entry`
* **New Resource:** `awscc_ec2_vpc_encryption_control`
* **New Resource:** `awscc_ec2_vpn_concentrator`
* **New Resource:** `awscc_ecr_pull_time_update_exclusion`
* **New Resource:** `awscc_ecr_signing_configuration`
* **New Resource:** `awscc_ecs_express_gateway_service`
* **New Resource:** `awscc_glue_integration`

## 1.64.0 (November 14, 2025)

FEATURES:

* **New Data Source:** `awscc_mediaconnect_router_input`
* **New Data Source:** `awscc_mediaconnect_router_inputs`
* **New Data Source:** `awscc_mediaconnect_router_network_interface`
* **New Data Source:** `awscc_mediaconnect_router_network_interfaces`
* **New Data Source:** `awscc_mediaconnect_router_output`
* **New Data Source:** `awscc_mediaconnect_router_outputs`
* **New Data Source:** `awscc_rtbfabric_inbound_external_link`
* **New Resource:** `awscc_mediaconnect_router_input`
* **New Resource:** `awscc_mediaconnect_router_network_interface`
* **New Resource:** `awscc_mediaconnect_router_output`
* **New Resource:** `awscc_rtbfabric_inbound_external_link`

## 1.63.0 (November 7, 2025)

FEATURES:

* **New Data Source:** `awscc_bedrockagentcore_workload_identities`
* **New Data Source:** `awscc_bedrockagentcore_workload_identity`
* **New Data Source:** `awscc_glue_integration_resource_properties`
* **New Data Source:** `awscc_glue_integration_resource_property`
* **New Data Source:** `awscc_servicecatalog_cloudformation_product`
* **New Data Source:** `awscc_servicecatalog_cloudformation_products`
* **New Data Source:** `awscc_servicecatalog_portfolio_principal_association`
* **New Data Source:** `awscc_ses_multi_region_endpoint`
* **New Data Source:** `awscc_ses_multi_region_endpoints`
* **New Resource:** `awscc_bedrockagentcore_workload_identity`
* **New Resource:** `awscc_glue_integration_resource_property`
* **New Resource:** `awscc_servicecatalog_cloudformation_product`
* **New Resource:** `awscc_servicecatalog_portfolio_principal_association`

## 1.62.0 (October 31, 2025)

FEATURES:

* **New Data Source:** `awscc_ec2_capacity_manager_data_export`
* **New Data Source:** `awscc_ec2_capacity_manager_data_exports`
* **New Data Source:** `awscc_rtbfabric_link`
* **New Data Source:** `awscc_rtbfabric_responder_gateway`
* **New Data Source:** `awscc_rtbfabric_responder_gateways`
* **New Data Source:** `awscc_s3vectors_index`
* **New Data Source:** `awscc_s3vectors_vector_bucket`
* **New Data Source:** `awscc_s3vectors_vector_buckets`
* **New Data Source:** `awscc_s3vectors_vector_bucket_policies`
* **New Data Source:** `awscc_s3vectors_vector_bucket_policy`
* **New List Resource:** `awscc_ec2_capacity_manager_data_export`
* **New List Resource:** `awscc_rtbfabric_responder_gateway`
* **New List Resource:** `awscc_s3vectors_vector_bucket_policy`
* **New List Resource:** `awscc_s3vectors_vector_bucket`
* **New Resource:** `awscc_ec2_capacity_manager_data_export`
* **New Resource:** `awscc_rtbfabric_link`
* **New Resource:** `awscc_rtbfabric_responder_gateway`
* **New Resource:** `awscc_s3vectors_index`
* **New Resource:** `awscc_s3vectors_vector_bucket_policy`
* **New Resource:** `awscc_s3vectors_vector_bucket`

## 1.61.0 (October 24, 2025)

ENHANCEMENTS:

* provider: Include CloudFormation hook failure details in error messages for better debugging

FEATURES:

* **New Data Source:** `awscc_aps_anomaly_detector`
* **New Data Source:** `awscc_events_event_bus_policies`
* **New Data Source:** `awscc_events_event_bus_policy`
* **New Data Source:** `awscc_rtbfabric_requester_gateway`
* **New Data Source:** `awscc_rtbfabric_requester_gateways`
* **New List Resource:** `awscc_events_event_bus_policy`
* **New List Resource:** `awscc_rtbfabric_requester_gateway`
* **New Resource:** `awscc_aps_anomaly_detector`
* **New Resource:** `awscc_events_event_bus_policy`
* **New Resource:** `awscc_rtbfabric_requester_gateway`

## 1.60.0 (October 16, 2025)

FEATURES:

* **New Data Source:** `awscc_datazone_project_profile`
* **New Data Source:** `awscc_servicecatalog_launch_notification_constraint`
* **New Data Source:** `awscc_servicecatalog_launch_notification_constraints`
* **New Data Source:** `awscc_servicecatalog_tag_option_association`
* **New Data Source:** `awscc_ssmquicksetup_lifecycle_automation`
* **New List Resource:** `awscc_datazone_project_profile`
* **New List Resource:** `awscc_servicecatalog_launch_notification_constraint`
* **New Resource:** `awscc_datazone_project_profile`
* **New Resource:** `awscc_servicecatalog_launch_notification_constraint`
* **New Resource:** `awscc_servicecatalog_tag_option_association`
* **New Resource:** `awscc_ssmquicksetup_lifecycle_automation`

## 1.59.0 (October 9, 2025)

BUG FIXES:

* provider: Fix `Missing Resource Identity After Update` error when using Terraform version without identity support ([#2833](https://github.com/hashicorp/terraform-provider-awscc/pull/2833))
* provider: Fix ordering of array indices in patch operations ([#2823](https://github.com/hashicorp/terraform-provider-awscc/pull/2823))

FEATURES:

* **New Data Source:** `awscc_bedrockagentcore_memories`
* **New Data Source:** `awscc_bedrockagentcore_memory`
* **New Data Source:** `awscc_lightsail_disk_snapshot`
* **New Data Source:** `awscc_lightsail_disk_snapshots`
* **New Data Source:** `awscc_neptune_event_subscription`
* **New Data Source:** `awscc_neptune_event_subscriptions`
* **New Data Source:** `awscc_observabilityadmin_organization_centralization_rule`
* **New Data Source:** `awscc_observabilityadmin_organization_centralization_rules`
* **New Data Source:** `awscc_servicecatalog_resource_update_constraint`
* **New Resource:** `awscc_bedrockagentcore_memory`
* **New Resource:** `awscc_lightsail_disk_snapshot`
* **New Resource:** `awscc_neptune_event_subscription`
* **New Resource:** `awscc_observabilityadmin_organization_centralization_rule`
* **New Resource:** `awscc_servicecatalog_resource_update_constraint`

## 1.58.0 (October 2, 2025)

FEATURES:

* **New Data Source:** `awscc_amazonmq_brokers`
* **New Data Source:** `awscc_applicationsignals_grouping_configuration`
* **New Data Source:** `awscc_applicationsignals_grouping_configurations`
* **New Data Source:** `awscc_bedrockagentcore_gateway`
* **New Data Source:** `awscc_bedrockagentcore_gateways`
* **New Data Source:** `awscc_datazone_form_type`
* **New Data Source:** `awscc_ec2_local_gateway_virtual_interface`
* **New Data Source:** `awscc_ec2_local_gateway_virtual_interface_group`
* **New Data Source:** `awscc_ec2_local_gateway_virtual_interface_groups`
* **New Data Source:** `awscc_ec2_local_gateway_virtual_interfaces`
* **New Data Source:** `awscc_servicecatalog_portfolio_share`
* **New Resource:** `awscc_applicationsignals_grouping_configuration`
* **New Resource:** `awscc_bedrockagentcore_gateway`
* **New Resource:** `awscc_datazone_form_type`
* **New Resource:** `awscc_ec2_local_gateway_virtual_interface`
* **New Resource:** `awscc_ec2_local_gateway_virtual_interface_group`
* **New Resource:** `awscc_servicecatalog_portfolio_share`

## 1.57.0 (September 22, 2025)

NOTE:

* provider: The List Resource feature is currently in beta. The interface and behavior may change as the feature evolves, and breaking changes are possible. It is offered as a technical preview without compatibility guarantees until Terraform 1.14 is generally available.

FEATURES:

* provider: Add `List` support. ([#2801](https://github.com/hashicorp/terraform-provider-awscc/pull/2801))
* **New Data Source:** `awscc_bedrockagentcore_browser_custom`
* **New Data Source:** `awscc_bedrockagentcore_browser_customs`
* **New Data Source:** `awscc_bedrockagentcore_code_interpreter_custom`
* **New Data Source:** `awscc_bedrockagentcore_code_interpreter_customs`
* **New Data Source:** `awscc_bedrockagentcore_runtime_endpoint`
* **New Data Source:** `awscc_bedrockagentcore_runtime`
* **New Data Source:** `awscc_bedrockagentcore_runtimes`
* **New Data Source:** `awscc_odb_odb_peering_connection`
* **New Data Source:** `awscc_odb_odb_peering_connections`
* **New Data Source:** `awscc_servicecatalog_launch_template_constraint`
* **New Data Source:** `awscc_servicecatalog_portfolio_product_association`
* **New Resource:** `awscc_bedrockagentcore_browser_custom`
* **New Resource:** `awscc_bedrockagentcore_code_interpreter_custom`
* **New Resource:** `awscc_bedrockagentcore_runtime_endpoint`
* **New Resource:** `awscc_bedrockagentcore_runtime`
* **New Resource:** `awscc_odb_odb_peering_connection`
* **New Resource:** `awscc_servicecatalog_launch_template_constraint`
* **New Resource:** `awscc_servicecatalog_portfolio_product_association`

## 1.56.0 (September 11, 2025)

FEATURES:

* provider: Add [Resource Identity](https://developer.hashicorp.com/terraform/plugin/framework/resources/identity) support. ([#2373](https://github.com/hashicorp/terraform-provider-awscc/pull/2373))
* **New Data Source:** `awscc_smsvoice_configuration_set`
* **New Data Source:** `awscc_smsvoice_configuration_sets`
* **New Data Source:** `awscc_smsvoice_opt_out_list`
* **New Data Source:** `awscc_smsvoice_opt_out_lists`
* **New Data Source:** `awscc_smsvoice_phone_number`
* **New Data Source:** `awscc_smsvoice_phone_numbers`
* **New Data Source:** `awscc_smsvoice_pool`
* **New Data Source:** `awscc_smsvoice_pools`
* **New Data Source:** `awscc_smsvoice_protect_configuration`
* **New Data Source:** `awscc_smsvoice_protect_configurations`
* **New Data Source:** `awscc_smsvoice_resource_policies`
* **New Data Source:** `awscc_smsvoice_resource_policy`
* **New Data Source:** `awscc_smsvoice_sender_id`
* **New Data Source:** `awscc_smsvoice_sender_ids`
* **New Resource:** `awscc_smsvoice_configuration_set`
* **New Resource:** `awscc_smsvoice_opt_out_list`
* **New Resource:** `awscc_smsvoice_phone_number`
* **New Resource:** `awscc_smsvoice_pool`
* **New Resource:** `awscc_smsvoice_protect_configuration`
* **New Resource:** `awscc_smsvoice_resource_policy`
* **New Resource:** `awscc_smsvoice_sender_id`

## 1.55.0 (September 4, 2025)

FEATURES:

* **New Data Source:** `awscc_bedrock_automated_reasoning_policies`
* **New Data Source:** `awscc_bedrock_automated_reasoning_policy`
* **New Data Source:** `awscc_bedrock_automated_reasoning_policy_version`
* **New Data Source:** `awscc_bedrock_automated_reasoning_policy_versions`
* **New Data Source:** `awscc_notifications_organizational_unit_association`
* **New Resource:** `awscc_bedrock_automated_reasoning_policy`
* **New Resource:** `awscc_bedrock_automated_reasoning_policy_version`
* **New Resource:** `awscc_notifications_organizational_unit_association`

## 1.54.0 (August 28, 2025)

FEATURES:

* **New Data Source:** `awscc_datazone_policy_grant`
* **New Data Source:** `awscc_datazone_policy_grants`
* **New Data Source:** `awscc_iot_encryption_configuration`
* **New Data Source:** `awscc_iot_encryption_configurations`
* **New Data Source:** `awscc_servicecatalog_tag_option`
* **New Data Source:** `awscc_servicecatalog_tag_options`
* **New Resource:** `awscc_datazone_policy_grant`
* **New Resource:** `awscc_iot_encryption_configuration`
* **New Resource:** `awscc_servicecatalog_tag_option`

## 1.53.0 (August 21, 2025)

FEATURES:

* **New Data Source:** `awscc_aps_resource_policy`
* **New Data Source:** `awscc_aps_resource_policies`
* **New Data Source:** `awscc_codepipeline_webhook`
* **New Data Source:** `awscc_codepipeline_webhooks`
* **New Data Source:** `awscc_guardduty_threat_entity_set`
* **New Data Source:** `awscc_guardduty_threat_entity_sets`
* **New Data Source:** `awscc_guardduty_trusted_entity_set`
* **New Data Source:** `awscc_guardduty_trusted_entity_sets`
* **New Data Source:** `awscc_inspectorv2_code_security_integration`
* **New Data Source:** `awscc_inspectorv2_code_security_integrations`
* **New Data Source:** `awscc_inspectorv2_code_security_scan_configuration`
* **New Data Source:** `awscc_inspectorv2_code_security_scan_configurations`
* **New Resource:** `aws_aps_resource_policy`
* **New Resource:** `aws_codepipeline_webhook`
* **New Resource:** `aws_guardduty_threat_entity_set`
* **New Resource:** `aws_guardduty_trusted_entity_set`
* **New Resource:** `aws_inspectorv2_code_security_integration`
* **New Resource:** `aws_inspectorv2_code_security_scan_configuration`

## 1.52.0 (August 14, 2025)

FEATURES:

* **New Data Source:** `awscc_ec2_ip_pool_route_table_association`
* **New Data Source:** `awscc_ec2_ip_pool_route_table_associations`
* **New Data Source:** `awscc_ec2_transit_gateway_connect_peer`
* **New Data Source:** `awscc_ec2_transit_gateway_connect_peers`
* **New Data Source:** `awscc_observabilityadmin_organization_telemetry_rule`
* **New Data Source:** `awscc_observabilityadmin_organization_telemetry_rules`
* **New Data Source:** `awscc_observabilityadmin_telemetry_rule`
* **New Data Source:** `awscc_observabilityadmin_telemetry_rules`
* **New Data Source:** `awscc_omics_annotation_store`
* **New Data Source:** `awscc_omics_annotation_stores`
* **New Data Source:** `awscc_scheduler_schedule`
* **New Data Source:** `awscc_scheduler_schedules`
* **New Data Source:** `awscc_workspacesweb_session_logger`
* **New Data Source:** `awscc_workspacesweb_session_loggers`
* **New Resource:** `awscc_ec2_ip_pool_route_table_association`
* **New Resource:** `awscc_ec2_transit_gateway_connect_peer`
* **New Resource:** `awscc_observabilityadmin_organization_telemetry_rule`
* **New Resource:** `awscc_observabilityadmin_telemetry_rule`
* **New Resource:** `awscc_omics_annotation_store`
* **New Resource:** `awscc_scheduler_schedule`
* **New Resource:** `awscc_workspacesweb_session_logger`

## 1.51.0 (July 31, 2025)

FEATURES:

* **New Data Source:** `awscc_batch_service_environment`
* **New Data Source:** `awscc_batch_service_environments`
* **New Data Source:** `awscc_sagemaker_processing_job`
* **New Data Source:** `awscc_sagemaker_processing_jobs`
* **New Resource:** `awscc_batch_service_environment`
* **New Resource:** `awscc_sagemaker_processing_job`

BUG FIXES:

* provider: Preseve known `null` values in state when a `UseStateForUnknown` plan modifier is used. ([#2726](https://github.com/hashicorp/terraform-provider-awscc/pull/2726))

## 1.50.0 (July 28, 2025)

FEATURES:

* **New Data Source:** `awscc_accessanalyzer_analyzer`
* **New Data Source:** `awscc_billing_billing_view`
* **New Data Source:** `awscc_billing_billing_views`
* **New Data Source:** `awscc_ec2_traffic_mirror_session`
* **New Data Source:** `awscc_ec2_traffic_mirror_sessions`
* **New Data Source:** `awscc_lightsail_domain`
* **New Data Source:** `awscc_lightsail_domains`
* **New Data Source:** `awscc_s3tables_table_policy`
* **New Data Source:** `awscc_wisdom_quick_response`
* **New Resource:** `awscc_accessanalyzer_analyzer`
* **New Resource:** `awscc_billing_billing_view`
* **New Resource:** `awscc_ec2_traffic_mirror_session`
* **New Resource:** `awscc_lightsail_domain`
* **New Resource:** `awscc_s3tables_table_policy`
* **New Resource:** `awscc_wisdom_quick_response`

## 1.49.0 (July 10, 2025)

FEATURES:

* **New Data Source:** `awscc_ec2_traffic_mirror_target`
* **New Data Source:** `awscc_ec2_traffic_mirror_targets`
* **New Data Source:** `awscc_s3tables_table`
* **New Resource:** `awscc_ec2_traffic_mirror_target`
* **New Resource:** `awscc_s3tables_table`

## 1.48.0 (July 2, 2025)

FEATURES:

* **New Data Source:** `awscc_ec2_traffic_mirror_filter_rule`
* **New Data Source:** `awscc_ec2_traffic_mirror_filter_rules`
* **New Data Source:** `awscc_kinesis_stream_consumer`
* **New Data Source:** `awscc_kinesis_stream_consumers`
* **New Data Source:** `awscc_neptune_db_instance`
* **New Data Source:** `awscc_neptune_db_instances`
* **New Data Source:** `awscc_odb_cloud_autonomous_vm_cluster`
* **New Data Source:** `awscc_odb_cloud_autonomous_vm_clusters`
* **New Data Source:** `awscc_odb_cloud_exadata_infrastructure`
* **New Data Source:** `awscc_odb_cloud_exadata_infrastructures`
* **New Data Source:** `awscc_odb_cloud_vm_cluster`
* **New Data Source:** `awscc_odb_cloud_vm_clusters`
* **New Data Source:** `awscc_odb_odb_network`
* **New Data Source:** `awscc_odb_odb_networks`
* **New Data Source:** `awscc_redshiftserverless_snapshot`
* **New Data Source:** `awscc_redshiftserverless_snapshots`
* **New Resource:** `awscc_ec2_traffic_mirror_filter_rule`
* **New Resource:** `awscc_kinesis_stream_consumer`
* **New Resource:** `awscc_neptune_db_instance`
* **New Resource:** `awscc_odb_cloud_autonomous_vm_cluster`
* **New Resource:** `awscc_odb_cloud_exadata_infrastructure`
* **New Resource:** `awscc_odb_cloud_vm_cluster`
* **New Resource:** `awscc_odb_odb_network`
* **New Resource:** `awscc_redshiftserverless_snapshot`

## 1.47.0 (June 26, 2025)

FEATURES:

* **New Data Source:** `awscc_aiops_investigation_group`
* **New Data Source:** `awscc_aiops_investigation_groups`
* **New Data Source:** `awscc_fsx_s3_access_point_attachment`
* **New Data Source:** `awscc_fsx_s3_access_point_attachments`
* **New Data Source:** `awscc_s3tables_namespace`
* **New Data Source:** `awscc_workspacesinstances_volume`
* **New Data Source:** `awscc_workspacesinstances_volume_association`
* **New Data Source:** `awscc_workspacesinstances_volume_associations`
* **New Data Source:** `awscc_workspacesinstances_volumes`
* **New Data Source:** `awscc_workspacesinstances_workspace_instance`
* **New Data Source:** `awscc_workspacesinstances_workspace_instances`
* **New Resource:** `awscc_aiops_investigation_group`
* **New Resource:** `awscc_fsx_s3_access_point_attachment`
* **New Resource:** `awscc_s3tables_namespace`
* **New Resource:** `awscc_workspacesinstances_volume`
* **New Resource:** `awscc_workspacesinstances_volume_association`
* **New Resource:** `awscc_workspacesinstances_workspace_instance`

## 1.46.0 (June 19, 2025)

FEATURES:

* **New Data Source:** `awscc_ec2_traffic_mirror_filter`
* **New Data Source:** `awscc_ec2_traffic_mirror_filters`
* **New Data Source:** `awscc_mpa_identity_source`
* **New Data Source:** `awscc_mpa_identity_sources`
* **New Data Source:** `awscc_securityhub_aggregator_v2`
* **New Data Source:** `awscc_securityhub_aggregator_v2s`
* **New Data Source:** `awscc_securityhub_automation_rule_v2`
* **New Data Source:** `awscc_securityhub_automation_rule_v2s`
* **New Data Source:** `awscc_securityhub_hub_v2`
* **New Data Source:** `awscc_securityhub_hub_v2s`
* **New Resource:** `awscc_ec2_traffic_mirror_filter`
* **New Resource:** `awscc_mpa_identity_source`
* **New Resource:** `awscc_securityhub_aggregator_v2`
* **New Resource:** `awscc_securityhub_automation_rule_v2`
* **New Resource:** `awscc_securityhub_hub_v2`

## 1.45.0 (June 12, 2025)

FEATURES:

* provider: Updated resource schemas

## 1.44.0 (June 5, 2025)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_routing_rule`
* **New Data Source:** `awscc_evs_environment`
* **New Data Source:** `awscc_evs_environments`
* **New Data Source:** `awscc_lightsail_instance_snapshot`
* **New Data Source:** `awscc_lightsail_instance_snapshots`
* **New Data Source:** `awscc_networkfirewall_vpc_endpoint_association`
* **New Data Source:** `awscc_networkfirewall_vpc_endpoint_associations`
* **New Data Source:** `awscc_s3express_access_point`
* **New Data Source:** `awscc_s3express_access_points`
* **New Resource:** `awscc_apigatewayv2_routing_rule`
* **New Resource:** `awscc_evs_environment`
* **New Resource:** `awscc_lightsail_instance_snapshot`
* **New Resource:** `awscc_networkfirewall_vpc_endpoint_association`
* **New Resource:** `awscc_s3express_access_point`

## 1.43.0 (May 29, 2025)

FEATURES:

* **New Data Source:** `awscc_datazone_project_profile`
* **New Data Source:** `awscc_datazone_project_profiles`
* **New Data Source:** `awscc_dsql_cluster`
* **New Data Source:** `awscc_dsql_clusters`
* **New Data Source:** `awscc_route53resolver_resolver_endpoint`
* **New Data Source:** `awscc_route53resolver_resolver_endpoints`
* **New Resource:** `awscc_datazone_project_profile`
* **New Resource:** `awscc_dsql_cluster`
* **New Resource:** `awscc_route53resolver_resolver_endpoint`

## 1.42.0 (May 22, 2025)

FEATURES:

* **New Data Source:** `awscc_ses_mail_manager_address_list`
* **New Data Source:** `awscc_ses_mail_manager_address_lists`
* **New Resource:** `awscc_ses_mail_manager_address_list`

## 1.41.0 (May 15, 2025)

FEATURES:

* **New Data Source:** `awscc_omics_workflow_version`
* **New Data Source:** `awscc_omics_workflow_versions`
* **New Resource:** `awscc_omics_workflow_version`

## 1.40.0 (May 8, 2025)

FEATURES:

* **New Data Source:** `awscc_bedrock_intelligent_prompt_router`
* **New Data Source:** `awscc_bedrock_intelligent_prompt_routers`
* **New Data Source:** `awscc_datazone_domain_unit`
* **New Data Source:** `awscc_datazone_owner`
* **New Data Source:** `awscc_ssmguiconnect_preferences`
* **New Resource:** `awscc_bedrock_intelligent_prompt_router`
* **New Resource:** `awscc_datazone_domain_unit`
* **New Resource:** `awscc_datazone_owner`
* **New Resource:** `awscc_ssmguiconnect_preferences`

## 1.39.0 (May 1, 2025)

FEATURES:

* **New Data Source:** `awscc_ecr_registry_scanning_configuration`
* **New Data Source:** `awscc_ecr_registry_scanning_configurations`
* **New Resource:** `awscc_ecr_registry_scanning_configuration`

## 1.39.0-alpha1 (April 29, 2025)

NOTES:

* provider: This release is being used to test new build and release actions.

## 1.38.0 (April 24, 2025)

FEATURES:

* **New Data Source:** `awscc_cloudfront_connection_group`
* **New Data Source:** `awscc_cloudfront_connection_groups`
* **New Data Source:** `awscc_cloudfront_distribution_tenant`
* **New Data Source:** `awscc_cloudfront_distribution_tenants`
* **New Data Source:** `awscc_emr_step`
* **New Resource:** `awscc_cloudfront_connection_group`
* **New Resource:** `awscc_cloudfront_distribution_tenant`
* **New Resource:** `awscc_emr_step`

## 1.37.0 (April 17, 2025)

FEATURES:

* **New Data Source:** `awscc_neptune_db_cluster_parameter_group`
* **New Data Source:** `awscc_neptune_db_cluster_parameter_groups`
* **New Data Source:** `awscc_neptune_db_parameter_group`
* **New Data Source:** `awscc_neptune_db_parameter_groups`
* **New Resource:** `awscc_neptune_db_cluster_parameter_group`
* **New Resource:** `awscc_neptune_db_parameter_group`

## 1.36.0 (April  3, 2025)

FEATURES:

* **New Data Source:** `awscc_ec2_route_server`
* **New Data Source:** `awscc_ec2_route_server_association`
* **New Data Source:** `awscc_ec2_route_server_associations`
* **New Data Source:** `awscc_ec2_route_server_endpoint`
* **New Data Source:** `awscc_ec2_route_server_endpoints`
* **New Data Source:** `awscc_ec2_route_server_peer`
* **New Data Source:** `awscc_ec2_route_server_peers`
* **New Data Source:** `awscc_ec2_route_server_propagation`
* **New Data Source:** `awscc_ec2_route_server_propagations`
* **New Data Source:** `awscc_ec2_route_servers`
* **New Data Source:** `awscc_neptune_db_subnet_group`
* **New Data Source:** `awscc_neptune_db_subnet_groups`
* **New Resource:** `awscc_ec2_route_server`
* **New Resource:** `awscc_ec2_route_server_association`
* **New Resource:** `awscc_ec2_route_server_endpoint`
* **New Resource:** `awscc_ec2_route_server_peer`
* **New Resource:** `awscc_ec2_route_server_propagation`
* **New Resource:** `awscc_neptune_db_subnet_group`

## 1.35.0 (March 27, 2025)

FEATURES:

* **New Resource:** `awscc_iotsitewise_dataset`
* **New Data Source:** `awscc_iotsitewise_dataset`
* **New Data Source:** `awscc_iotsitewise_datasets`

## 1.34.0 (March 20, 2025)

FEATURES:

* **New Resource:** `awscc_datazone_connection`
* **New Resource:** `awscc_pcs_compute_node_group`
* **New Data Source:** `awscc_datazone_connection`
* **New Data Source:** `awscc_pcs_compute_node_group`

## 1.33.0 (March 13, 2025)

FEATURES:

* **New Data Source:** `awscc_applicationsignals_discoveries`
* **New Data Source:** `awscc_applicationsignals_discovery`
* **New Data Source:** `awscc_xray_transaction_search_config`
* **New Data Source:** `awscc_xray_transaction_search_configs`
* **New Resource:** `awscc_applicationsignals_discovery`
* **New Resource:** `awscc_xray_transaction_search_config`

## 1.32.0 (March  6, 2025)

FEATURES:

* **New Data Source:** `awscc_bedrock_blueprint`
* **New Data Source:** `awscc_bedrock_blueprints`
* **New Data Source:** `awscc_bedrock_data_automation_project`
* **New Data Source:** `awscc_bedrock_data_automation_projects`
* **New Resource:** `awscc_bedrock_blueprint`
* **New Resource:** `awscc_bedrock_data_automation_project`

## 1.31.0 (February 27, 2025)

FEATURES:

* **New Data Source:** `awscc_batch_consumable_resource`
* **New Data Source:** `awscc_batch_consumable_resources`
* **New Data Source:** `awscc_guardduty_publishing_destination`
* **New Data Source:** `awscc_guardduty_publishing_destinations`
* **New Resource:** `awscc_batch_consumable_resource`
* **New Resource:** `awscc_guardduty_publishing_destination`

## 1.30.0 (February 20, 2025)

FEATURES:

* provider: Updated resource schemas

## 1.29.0 (February 14, 2025)

FEATURES:

* **New Data Source:** `awscc_cognito_user_pool_domain`
* **New Data Source:** `awscc_connect_contact_flow_version`
* **New Data Source:** `awscc_transfer_web_apps`
* **New Data Source:** `awscc_transfer_web_app`
* **New Resource:** `awscc_cognito_user_pool_domain`
* **New Resource:** `awscc_connect_contact_flow_version`
* **New Resource:** `awscc_transfer_web_app`

## 1.28.0 (February  6, 2025)

FEATURES:

* **New Data Source:** `awscc_deadline_limit`
* **New Data Source:** `awscc_deadline_queue_limit_association`
* **New Resource:** `awscc_deadline_limit`
* **New Resource:** `awscc_deadline_queue_limit_association`

## 1.27.0 (January 30, 2025)

FEATURES:

* **New Data Source:** `awscc_cloudfront_vpc_origin`
* **New Data Source:** `awscc_notifications_managed_notification_account_contact_association`
* **New Data Source:** `awscc_notifications_managed_notification_account_contact_associations`
* **New Data Source:** `awscc_notifications_managed_notification_additional_channel_association`
* **New Resource:** `awscc_cloudfront_vpc_origin`
* **New Resource:** `awscc_notifications_managed_notification_account_contact_association`
* **New Resource:** `awscc_notifications_managed_notification_additional_channel_association`

## 1.26.0 (January 16, 2025)

FEATURES:

* **New Data Source:** `awscc_notifications_channel_association`
* **New Data Source:** `awscc_notifications_event_rule`
* **New Data Source:** `awscc_notifications_notification_configuration`
* **New Data Source:** `awscc_notifications_notification_configurations`
* **New Data Source:** `awscc_notifications_notification_hub`
* **New Data Source:** `awscc_notifications_notification_hubs`
* **New Data Source:** `awscc_notificationscontacts_email_contact`
* **New Data Source:** `awscc_notificationscontacts_email_contacts`
* **New Resource:** `awscc_notifications_channel_association`
* **New Resource:** `awscc_notifications_event_rule`
* **New Resource:** `awscc_notifications_notification_configuration`
* **New Resource:** `awscc_notifications_notification_hub`
* **New Resource:** `awscc_notificationscontacts_email_contact`

## 1.25.0 (January  9, 2025)

FEATURES:

* **New Data Source:** `awscc_appconfig_deployment`
* **New Data Source:** `awscc_cloudfront_anycast_ip_lists`
* **New Data Source:** `awscc_customerprofiles_event_trigger`
* **New Data Source:** `awscc_quicksight_custom_permissions`
* **New Data Source:** `awscc_quicksight_custom_permissions_plural`
* **New Data Source:** `awscc_sagemaker_partner_app`
* **New Data Source:** `awscc_sagemaker_partner_apps`
* **New Resource:** `awscc_appconfig_deployment`
* **New Resource:** `awscc_customerprofiles_event_trigger`
* **New Resource:** `awscc_quicksight_custom_permissions`
* **New Resource:** `awscc_sagemaker_partner_app`

## 1.24.0 (December 19, 2024)

FEATURES:

* **New Data Source:** `awscc_batch_job_definition`
* **New Data Source:** `awscc_batch_job_definitions`
* **New Data Source:** `awscc_cassandra_type`
* **New Data Source:** `awscc_cassandra_types`
* **New Data Source:** `awscc_iot_command`
* **New Data Source:** `awscc_iot_commands`
* **New Data Source:** `awscc_networkmanager_direct_connect_gateway_attachment`
* **New Data Source:** `awscc_networkmanager_direct_connect_gateway_attachments`
* **New Data Source:** `awscc_pcs_cluster`
* **New Data Source:** `awscc_pcs_clusters`
* **New Data Source:** `awscc_pcs_compute_node_group`
* **New Data Source:** `awscc_pcs_queue`
* **New Data Source:** `awscc_qbusiness_permission`
* **New Data Source:** `awscc_ram_resource_share`
* **New Data Source:** `awscc_ram_resource_shares`
* **New Data Source:** `awscc_s3tables_table_bucket`
* **New Data Source:** `awscc_s3tables_table_bucket_policies`
* **New Data Source:** `awscc_s3tables_table_bucket_policy`
* **New Data Source:** `awscc_s3tables_table_buckets`
* **New Data Source:** `awscc_vpclattice_resource_configuration`
* **New Data Source:** `awscc_vpclattice_resource_configurations`
* **New Data Source:** `awscc_vpclattice_resource_gateway`
* **New Data Source:** `awscc_vpclattice_resource_gateways`
* **New Data Source:** `awscc_vpclattice_service_network_resource_association`
* **New Data Source:** `awscc_vpclattice_service_network_resource_associations`
* **New Data Source:** `awscc_wisdom_ai_guardrail`
* **New Data Source:** `awscc_wisdom_ai_guardrail_version`
* **New Resource:** `awscc_batch_job_definition`
* **New Resource:** `awscc_cassandra_type`
* **New Resource:** `awscc_iot_command`
* **New Resource:** `awscc_networkmanager_direct_connect_gateway_attachment`
* **New Resource:** `awscc_pcs_cluster`
* **New Resource:** `awscc_pcs_compute_node_group`
* **New Resource:** `awscc_pcs_queue`
* **New Resource:** `awscc_qbusiness_permission`
* **New Resource:** `awscc_ram_resource_share`
* **New Resource:** `awscc_s3tables_table_bucket`
* **New Resource:** `awscc_s3tables_table_bucket_policy`
* **New Resource:** `awscc_vpclattice_resource_configuration`
* **New Resource:** `awscc_vpclattice_resource_gateway`
* **New Resource:** `awscc_vpclattice_service_network_resource_association`
* **New Resource:** `awscc_wisdom_ai_guardrail`
* **New Resource:** `awscc_wisdom_ai_guardrail_version`

## 1.23.0 (December  5, 2024)

FEATURES:

* **New Data Source:** `awscc_invoicing_invoice_unit`
* **New Data Source:** `awscc_invoicing_invoice_units`
* **New Data Source:** `awscc_logs_integration`
* **New Data Source:** `awscc_logs_integrations`
* **New Data Source:** `awscc_memorydb_multi_region_cluster`
* **New Data Source:** `awscc_memorydb_multi_region_clusters`
* **New Resource:** `awscc_invoicing_invoice_unit`
* **New Resource:** `awscc_logs_integration`
* **New Resource:** `awscc_memorydb_multi_region_cluster`

## 1.22.0 (November 27, 2024)

FEATURES:

* **New Data Source:** `awscc_cognito_managed_login_branding`
* **New Data Source:** `awscc_ec2_vpc_block_public_access_exclusion`
* **New Data Source:** `awscc_ec2_vpc_block_public_access_exclusions`
* **New Data Source:** `awscc_ec2_vpc_block_public_access_options`
* **New Resource:** `awscc_cognito_managed_login_branding`
* **New Resource:** `awscc_ec2_vpc_block_public_access_exclusion`
* **New Resource:** `awscc_ec2_vpc_block_public_access_options`

## 1.21.0 (November 22, 2024)

FEATURES:

* **New Data Source:** `awscc_apigateway_base_path_mapping_v2`
* **New Data Source:** `awscc_apigateway_domain_name_access_association`
* **New Data Source:** `awscc_apigateway_domain_name_access_associations`
* **New Data Source:** `awscc_apigateway_domain_name_v2`
* **New Data Source:** `awscc_apigateway_domain_name_v2s`
* **New Data Source:** `awscc_chatbot_custom_action`
* **New Data Source:** `awscc_chatbot_custom_actions`
* **New Data Source:** `awscc_cloudformation_guard_hook`
* **New Data Source:** `awscc_cloudformation_guard_hooks`
* **New Data Source:** `awscc_cloudformation_lambda_hook`
* **New Data Source:** `awscc_cloudformation_lambda_hooks`
* **New Data Source:** `awscc_cloudtrail_dashboard`
* **New Data Source:** `awscc_cloudtrail_dashboards`
* **New Data Source:** `awscc_connect_email_address`
* **New Data Source:** `awscc_connectcampaignsv2_campaign`
* **New Data Source:** `awscc_customerprofiles_segment_definition`
* **New Data Source:** `awscc_gamelift_container_fleet`
* **New Data Source:** `awscc_gamelift_container_fleets`
* **New Data Source:** `awscc_iotfleetwise_state_template`
* **New Data Source:** `awscc_iotfleetwise_state_templates`
* **New Data Source:** `awscc_ivs_ingest_configuration`
* **New Data Source:** `awscc_ivs_ingest_configurations`
* **New Data Source:** `awscc_m2_deployment`
* **New Data Source:** `awscc_rbin_rule`
* **New Data Source:** `awscc_resourcegroups_tag_sync_task`
* **New Data Source:** `awscc_resourcegroups_tag_sync_tasks`
* **New Data Source:** `awscc_wisdom_message_template`
* **New Data Source:** `awscc_wisdom_message_template_version`
* **New Data Source:** `awscc_workspacesweb_data_protection_settings`
* **New Data Source:** `awscc_workspacesweb_data_protection_settings_plural`
* **New Resource:** `awscc_apigateway_base_path_mapping_v2`
* **New Resource:** `awscc_apigateway_domain_name_access_association`
* **New Resource:** `awscc_apigateway_domain_name_v2`
* **New Resource:** `awscc_chatbot_custom_action`
* **New Resource:** `awscc_cloudformation_guard_hook`
* **New Resource:** `awscc_cloudformation_lambda_hook`
* **New Resource:** `awscc_cloudtrail_dashboard`
* **New Resource:** `awscc_connect_email_address`
* **New Resource:** `awscc_connectcampaignsv2_campaign`
* **New Resource:** `awscc_customerprofiles_segment_definition`
* **New Resource:** `awscc_gamelift_container_fleet`
* **New Resource:** `awscc_iotfleetwise_state_template`
* **New Resource:** `awscc_ivs_ingest_configuration`
* **New Resource:** `awscc_m2_deployment`
* **New Resource:** `awscc_rbin_rule`
* **New Resource:** `awscc_resourcegroups_tag_sync_task`
* **New Resource:** `awscc_wisdom_message_template`
* **New Resource:** `awscc_wisdom_message_template_version`
* **New Resource:** `awscc_workspacesweb_data_protection_settings`

## 1.20.0 (November  8, 2024)

FEATURES:

* **New Data Source:** `awscc_appsync_channel_namespace`
* **New Data Source:** `awscc_bedrock_application_inference_profile`
* **New Data Source:** `awscc_bedrock_application_inference_profiles`
* **New Data Source:** `awscc_ec2_security_group_vpc_association`
* **New Data Source:** `awscc_ec2_security_group_vpc_associations`
* **New Data Source:** `awscc_rds_db_shard_group`
* **New Data Source:** `awscc_rds_db_shard_groups`
* **New Data Source:** `awscc_wisdom_ai_agent`
* **New Data Source:** `awscc_wisdom_ai_agent_version`
* **New Data Source:** `awscc_wisdom_ai_prompt_version`
* **New Resource:** `awscc_appsync_channel_namespace`
* **New Resource:** `awscc_bedrock_application_inference_profile`
* **New Resource:** `awscc_ec2_security_group_vpc_association`
* **New Resource:** `awscc_rds_db_shard_group`
* **New Resource:** `awscc_wisdom_ai_agent`
* **New Resource:** `awscc_wisdom_ai_agent_version`
* **New Resource:** `awscc_wisdom_ai_prompt_version`

## 1.19.0 (October 31, 2024)

FEATURES:

* **New Data Source:** `awscc_appconfig_deployment_strategies`
* **New Data Source:** `awscc_appconfig_deployment_strategy`
* **New Data Source:** `awscc_appsync_api`
* **New Data Source:** `awscc_appsync_apis`
* **New Data Source:** `awscc_dms_data_migration`
* **New Data Source:** `awscc_dms_data_migrations`
* **New Data Source:** `awscc_opensearchservice_application`
* **New Data Source:** `awscc_opensearchservice_applications`
* **New Data Source:** `awscc_secretsmanager_rotation_schedule`
* **New Data Source:** `awscc_secretsmanager_rotation_schedules`
* **New Resource:** `awscc_appconfig_deployment_strategy`
* **New Resource:** `awscc_appsync_api`
* **New Resource:** `awscc_dms_data_migration`
* **New Resource:** `awscc_opensearchservice_application`
* **New Resource:** `awscc_secretsmanager_rotation_schedule`

## 1.18.0 (October 25, 2024)

FEATURES:

* **New Data Source:** `awscc_appsync_graph_ql_api`
* **New Data Source:** `awscc_appsync_graph_ql_apis`
* **New Data Source:** `awscc_backup_logically_air_gapped_backup_vault`
* **New Data Source:** `awscc_backup_logically_air_gapped_backup_vaults`
* **New Data Source:** `awscc_cognito_user_pool_identity_provider`
* **New Data Source:** `awscc_controltower_landing_zone`
* **New Data Source:** `awscc_controltower_landing_zones`
* **New Data Source:** `awscc_redshift_integration`
* **New Data Source:** `awscc_redshift_integrations`
* **New Data Source:** `awscc_route53_record_set`
* **New Data Source:** `awscc_sagemaker_endpoint`
* **New Data Source:** `awscc_sagemaker_endpoints`
* **New Resource:** `awscc_appsync_graph_ql_api`
* **New Resource:** `awscc_backup_logically_air_gapped_backup_vault`
* **New Resource:** `awscc_cognito_user_pool_identity_provider`
* **New Resource:** `awscc_controltower_landing_zone`
* **New Resource:** `awscc_redshift_integration`
* **New Resource:** `awscc_route53_record_set`
* **New Resource:** `awscc_sagemaker_endpoint`

## 1.17.0 (October 17, 2024)

BUG FIXES:

* provider: Prevent crash when create waiter returns a nil progress event ([#2027](https://github.com/hashicorp/terraform-provider-awscc/pull/2027))

FEATURES:

* **New Data Source:** `awscc_appsync_data_source`
* **New Data Source:** `awscc_glue_crawler`
* **New Data Source:** `awscc_glue_crawlers`
* **New Data Source:** `awscc_glue_job`
* **New Data Source:** `awscc_glue_jobs`
* **New Data Source:** `awscc_kinesis_resource_policy`
* **New Data Source:** `awscc_quicksight_folder`
* **New Data Source:** `awscc_quicksight_folders`
* **New Data Source:** `awscc_secretsmanager_secret_target_attachment`
* **New Data Source:** `awscc_secretsmanager_secret_target_attachments`
* **New Data Source:** `awscc_transfer_server`
* **New Data Source:** `awscc_transfer_servers`
* **New Data Source:** `awscc_wisdom_ai_prompt`
* **New Resource:** `awscc_appsync_data_source`
* **New Resource:** `awscc_glue_crawler`
* **New Resource:** `awscc_glue_job`
* **New Resource:** `awscc_kinesis_resource_policy`
* **New Resource:** `awscc_quicksight_folder`
* **New Resource:** `awscc_secretsmanager_secret_target_attachment`
* **New Resource:** `awscc_transfer_server`
* **New Resource:** `awscc_wisdom_ai_prompt`

## 1.16.1 (September 27, 2024)

BUG FIXES:

* provider: Rolls back breaking change introduced in #2029. IAM role chaining is no longer supported, but will be reintroduced in a future version. ([#2043](https://github.com/hashicorp/terraform-provider-awscc/pull/2043))

## 1.16.0 (September 26, 2024)

FEATURES:

* provider: Adds support for IAM role chaining. The provider attribute `assume_role` now accepts multiple elements. ([#2029](https://github.com/hashicorp/terraform-provider-awscc/pull/2029))

* **New Data Source:** `awscc_amazonmq_configuration`
* **New Data Source:** `awscc_amazonmq_configurations`
* **New Resource:** `awscc_amazonmq_configuration`
* **New Resource:** `awscc_events_connection`
* **New Data Source:** `awscc_events_connection`

## 1.15.0 (September 19, 2024)

BUG FIXES:

* Prevent resource drift when default value is not set on a `required` attribute during refresh ([#2022](https://github.com/hashicorp/terraform-provider-awscc/pull/2022))

FEATURES:

* **New Data Source:** `awscc_connect_agent_status`
* **New Data Source:** `awscc_connect_user_hierarchy_structure`
* **New Data Source:** `awscc_datazone_environment_actions`
* **New Resource:** `awscc_connect_agent_status`
* **New Resource:** `awscc_connect_user_hierarchy_structure`
* **New Resource:** `awscc_datazone_environment_actions`

## 1.14.0 (September 12, 2024)

FEATURES:

* **New Data Source:** `awscc_medialive_channel_placement_group`
* **New Data Source:** `awscc_medialive_cloudwatch_alarm_template`
* **New Data Source:** `awscc_medialive_cloudwatch_alarm_template_group`
* **New Data Source:** `awscc_medialive_cloudwatch_alarm_template_groups`
* **New Data Source:** `awscc_medialive_cloudwatch_alarm_templates`
* **New Data Source:** `awscc_medialive_cluster`
* **New Data Source:** `awscc_medialive_clusters`
* **New Data Source:** `awscc_medialive_event_bridge_rule_template`
* **New Data Source:** `awscc_medialive_event_bridge_rule_template_group`
* **New Data Source:** `awscc_medialive_event_bridge_rule_template_groups`
* **New Data Source:** `awscc_medialive_event_bridge_rule_templates`
* **New Data Source:** `awscc_medialive_network`
* **New Data Source:** `awscc_medialive_networks`
* **New Data Source:** `awscc_medialive_sdi_source`
* **New Data Source:** `awscc_medialive_sdi_sources`
* **New Data Source:** `awscc_medialive_signal_map`
* **New Data Source:** `awscc_medialive_signal_maps`
* **New Data Source:** `awscc_pcaconnectorscep_challenge`
* **New Data Source:** `awscc_pcaconnectorscep_connector`
* **New Data Source:** `awscc_pcaconnectorscep_connectors`
* **New Data Source:** `awscc_sagemaker_cluster`
* **New Data Source:** `awscc_sagemaker_clusters`
* **New Data Source:** `awscc_sns_subscription`
* **New Data Source:** `awscc_sns_subscriptions`
* **New Resource:** `awscc_medialive_channel_placement_group`
* **New Resource:** `awscc_medialive_cloudwatch_alarm_template`
* **New Resource:** `awscc_medialive_cloudwatch_alarm_template_group`
* **New Resource:** `awscc_medialive_cluster`
* **New Resource:** `awscc_medialive_event_bridge_rule_template`
* **New Resource:** `awscc_medialive_event_bridge_rule_template_group`
* **New Resource:** `awscc_medialive_network`
* **New Resource:** `awscc_medialive_sdi_source`
* **New Resource:** `awscc_medialive_signal_map`
* **New Resource:** `awscc_pcaconnectorscep_challenge`
* **New Resource:** `awscc_pcaconnectorscep_connector`
* **New Resource:** `awscc_sagemaker_cluster`
* **New Resource:** `awscc_sns_subscription`

## 1.13.0 (September  5, 2024)

FEATURES:

* provider: Updated resource schemas

## 1.12.0 (August 29, 2024)

FEATURES:

* **New Data Source:** `awscc_ssmquicksetup_configuration_manager`
* **New Data Source:** `awscc_ssmquicksetup_configuration_managers`
* **New Resource:** `awscc_ssmquicksetup_configuration_manager`

## 1.11.0 (August 22, 2024)

FEATURES:

* **New Data Source:** `awscc_glue_database`
* **New Data Source:** `awscc_glue_databases`
* **New Data Source:** `awscc_ivs_public_key`
* **New Data Source:** `awscc_ivs_public_keys`
* **New Resource:** `awscc_glue_database`
* **New Resource:** `awscc_ivs_public_key`

## 1.10.0 (August 15, 2024)

FEATURES:

* **New Data Source:** `awscc_timestream_influx_db_instance`
* **New Data Source:** `awscc_timestream_influx_db_instances`
* **New Resource:** `awscc_timestream_influx_db_instance`

## 1.9.0 (August  8, 2024)

FEATURES:

* provider: Updated resource schemas

## 1.8.0 (August  1, 2024)

FEATURES:

* provider: Add `endpoints` argument
* **New Data Source:** `awscc_arczonalshift_autoshift_observer_notification_status`
* **New Data Source:** `awscc_arczonalshift_autoshift_observer_notification_statuses`
* **New Data Source:** `awscc_cleanrooms_id_mapping_table`
* **New Data Source:** `awscc_sagemaker_studio_lifecycle_config`
* **New Data Source:** `awscc_sagemaker_studio_lifecycle_configs`
* **New Resource:** `awscc_arczonalshift_autoshift_observer_notification_status`
* **New Resource:** `awscc_cleanrooms_id_mapping_table`
* **New Resource:** `awscc_sagemaker_studio_lifecycle_config`

## 1.7.0 (July 25, 2024)

FEATURES:

* **New Data Source:** `awscc_bedrock_flow_alias`
* **New Data Source:** `awscc_bedrock_flow_version`
* **New Data Source:** `awscc_bedrock_prompt`
* **New Data Source:** `awscc_bedrock_prompt_version`
* **New Data Source:** `awscc_bedrock_prompts`
* **New Data Source:** `awscc_glue_trigger`
* **New Data Source:** `awscc_glue_triggers`
* **New Data Source:** `awscc_secretsmanager_resource_policies`
* **New Data Source:** `awscc_secretsmanager_resource_policy`
* **New Resource:** `awscc_bedrock_flow_alias`
* **New Resource:** `awscc_bedrock_flow_version`
* **New Resource:** `awscc_bedrock_prompt`
* **New Resource:** `awscc_bedrock_prompt_version`
* **New Resource:** `awscc_glue_trigger`
* **New Resource:** `awscc_secretsmanager_resource_policy`

## 1.6.0 (July 18, 2024)

FEATURES:

* **New Data Source:** `awscc_lambda_alias`
* **New Data Source:** `awscc_sagemaker_mlflow_tracking_server`
* **New Data Source:** `awscc_sagemaker_mlflow_tracking_servers`
* **New Resource:** `awscc_lambda_alias`
* **New Resource:** `awscc_sagemaker_mlflow_tracking_server`

## 1.5.0 (July 11, 2024)

FEATURES:

* **New Data Source:** `awscc_cloudwatch_dashboard`
* **New Data Source:** `awscc_cloudwatch_dashboards`
* **New Data Source:** `awscc_codepipeline_pipeline`
* **New Data Source:** `awscc_codepipeline_pipelines`
* **New Data Source:** `awscc_cognito_user_pool_ui_customization_attachment`
* **New Data Source:** `awscc_launchwizard_deployment`
* **New Data Source:** `awscc_launchwizard_deployments`
* **New Data Source:** `awscc_ses_mail_manager_addon_instance`
* **New Data Source:** `awscc_ses_mail_manager_addon_instances`
* **New Data Source:** `awscc_ses_mail_manager_addon_subscription`
* **New Data Source:** `awscc_ses_mail_manager_addon_subscriptions`
* **New Data Source:** `awscc_ses_mail_manager_archive`
* **New Data Source:** `awscc_ses_mail_manager_archives`
* **New Data Source:** `awscc_ses_mail_manager_ingress_point`
* **New Data Source:** `awscc_ses_mail_manager_ingress_points`
* **New Data Source:** `awscc_ses_mail_manager_relay`
* **New Data Source:** `awscc_ses_mail_manager_relays`
* **New Data Source:** `awscc_ses_mail_manager_rule_set`
* **New Data Source:** `awscc_ses_mail_manager_rule_sets`
* **New Data Source:** `awscc_ses_mail_manager_traffic_policies`
* **New Data Source:** `awscc_ses_mail_manager_traffic_policy`
* **New Resource:** `awscc_cloudwatch_dashboard`
* **New Resource:** `awscc_codepipeline_pipeline`
* **New Resource:** `awscc_cognito_user_pool_ui_customization_attachment`
* **New Resource:** `awscc_launchwizard_deployment`
* **New Resource:** `awscc_ses_mail_manager_addon_instance`
* **New Resource:** `awscc_ses_mail_manager_addon_subscription`
* **New Resource:** `awscc_ses_mail_manager_archive`
* **New Resource:** `awscc_ses_mail_manager_ingress_point`
* **New Resource:** `awscc_ses_mail_manager_relay`
* **New Resource:** `awscc_ses_mail_manager_rule_set`
* **New Resource:** `awscc_ses_mail_manager_traffic_policy`

## 1.4.0 (June 27, 2024)

FEATURES:

* **New Data Source:** `awscc_workspaces_workspaces_pool`
* **New Data Source:** `awscc_workspaces_workspaces_pools`
* **New Resource:** `awscc_workspaces_workspaces_pool`

## 1.3.0 (June 20, 2024)

FEATURES:

* **New Data Source:** `awscc_cognito_user_pool_resource_server`
* **New Resource:** `awscc_cognito_user_pool_resource_server`

## 1.2.0 (June 13, 2024)

FEATURES:

* **New Data Source:** `awscc_applicationsignals_service_level_objective`
* **New Data Source:** `awscc_applicationsignals_service_level_objectives`
* **New Data Source:** `awscc_apptest_test_case`
* **New Data Source:** `awscc_apptest_test_cases`
* **New Data Source:** `awscc_deadline_monitor`
* **New Data Source:** `awscc_deadline_monitors`
* **New Data Source:** `awscc_guardduty_malware_protection_plan`
* **New Data Source:** `awscc_guardduty_malware_protection_plans`
* **New Resource:** `awscc_applicationsignals_service_level_objective`
* **New Resource:** `awscc_apptest_test_case`
* **New Resource:** `awscc_deadline_monitor`
* **New Resource:** `awscc_guardduty_malware_protection_plan`

BUG FIXES:

* provider: Fix `panic: Go Duration ValueDuration Error` errors if `assume_role.duration` or `assume_role_with_web_identity.duration` are not configured ([#1813](https://github.com/hashicorp/terraform-provider-awscc/issues/1813))

## 1.1.0 (June  6, 2024)

FEATURES:

* **New Data Source:** `awscc_apigateway_gateway_response`
* **New Data Source:** `awscc_ec2_transit_gateway_route`
* **New Data Source:** `awscc_quicksight_analyses`
* **New Data Source:** `awscc_securityhub_configuration_policies`
* **New Data Source:** `awscc_securityhub_configuration_policy`
* **New Data Source:** `awscc_securityhub_finding_aggregator`
* **New Data Source:** `awscc_securityhub_finding_aggregators`
* **New Data Source:** `awscc_securityhub_organization_configuration`
* **New Data Source:** `awscc_securityhub_organization_configurations`
* **New Data Source:** `awscc_securityhub_policy_association`
* **New Data Source:** `awscc_securityhub_policy_associations`
* **New Data Source:** `awscc_securitylake_subscriber_notification`
* **New Data Source:** `awscc_securitylake_subscriber_notifications`
* **New Data Source:** `awscc_stepfunctions_activities`
* **New Resource:** `awscc_apigateway_gateway_response`
* **New Resource:** `awscc_ec2_transit_gateway_route`
* **New Resource:** `awscc_securityhub_configuration_policy`
* **New Resource:** `awscc_securityhub_finding_aggregator`
* **New Resource:** `awscc_securityhub_organization_configuration`
* **New Resource:** `awscc_securityhub_policy_association`
* **New Resource:** `awscc_securitylake_subscriber_notification`

## 1.0.0 (May 29, 2024)

Technical Preview Period has ended. Provider is now Generally Available as of v1.0.0

## 0.78.0 (May 23, 2024)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_route_response`
* **New Data Source:** `awscc_apigatewayv2_route_responses`
* **New Data Source:** `awscc_cognito_identity_pool_role_attachment`
* **New Data Source:** `awscc_datazone_group_profile`
* **New Data Source:** `awscc_datazone_project_membership`
* **New Data Source:** `awscc_datazone_user_profile`
* **New Data Source:** `awscc_inspectorv2_cis_scan_configuration`
* **New Data Source:** `awscc_inspectorv2_cis_scan_configurations`
* **New Data Source:** `awscc_qbusiness_data_source`
* **New Resource:** `awscc_apigatewayv2_route_response`
* **New Resource:** `awscc_cognito_identity_pool_role_attachment`
* **New Resource:** `awscc_datazone_group_profile`
* **New Resource:** `awscc_datazone_project_membership`
* **New Resource:** `awscc_datazone_user_profile`
* **New Resource:** `awscc_inspectorv2_cis_scan_configuration`
* **New Resource:** `awscc_qbusiness_data_source`

BUG FIXES:

* Fix `ValidationException: [REPLACE Operation] noSuchPath in source` errors on resource Update ([#1737](https://github.com/hashicorp/terraform-provider-awscc/issues/1737))

## 0.77.0 (May 16, 2024)

FEATURES:

* **New Data Source:** `awscc_bedrock_guardrail_version`
* **New Data Source:** `awscc_ec2_transit_gateway_route_table_propagation`
* **New Data Source:** `awscc_elasticache_parameter_group`
* **New Data Source:** `awscc_elasticache_parameter_groups`
* **New Data Source:** `awscc_qbusiness_application`
* **New Data Source:** `awscc_qbusiness_applications`
* **New Data Source:** `awscc_qbusiness_index`
* **New Data Source:** `awscc_qbusiness_plugin`
* **New Data Source:** `awscc_qbusiness_retriever`
* **New Data Source:** `awscc_qbusiness_web_experience`
* **New Data Source:** `awscc_securityhub_security_control`
* **New Data Source:** `awscc_securityhub_security_controls`
* **New Data Source:** `awscc_sso_application`
* **New Data Source:** `awscc_sso_application_assignment`
* **New Data Source:** `awscc_sso_application_assignments`
* **New Data Source:** `awscc_sso_instance`
* **New Data Source:** `awscc_sso_instances`
* **New Resource:** `awscc_bedrock_guardrail_version`
* **New Resource:** `awscc_ec2_transit_gateway_route_table_propagation`
* **New Resource:** `awscc_elasticache_parameter_group`
* **New Resource:** `awscc_qbusiness_application`
* **New Resource:** `awscc_qbusiness_index`
* **New Resource:** `awscc_qbusiness_plugin`
* **New Resource:** `awscc_qbusiness_retriever`
* **New Resource:** `awscc_qbusiness_web_experience`
* **New Resource:** `awscc_securityhub_security_control`
* **New Resource:** `awscc_sso_application`
* **New Resource:** `awscc_sso_application_assignment`
* **New Resource:** `awscc_sso_instance`

BUG FIXES:

* Prevent resource recreation if a create-only attribute value is not configured on resource Update ([#1712](https://github.com/hashicorp/terraform-provider-awscc/issues/1712))

## 0.76.0 (May  2, 2024)

FEATURES:

* provider: Updated resource schemas

## 0.75.0 (April 26, 2024)

FEATURES:

* **New Data Source:** `awscc_bedrock_guardrail`
* **New Data Source:** `awscc_bedrock_guardrails`
* **New Data Source:** `awscc_ecr_repository_creation_template`
* **New Data Source:** `awscc_ecr_repository_creation_templates`
* **New Data Source:** `awscc_gamelift_container_group_definition`
* **New Data Source:** `awscc_gamelift_container_group_definitions`
* **New Data Source:** `awscc_paymentcryptography_alias`
* **New Data Source:** `awscc_paymentcryptography_aliases`
* **New Data Source:** `awscc_paymentcryptography_key`
* **New Data Source:** `awscc_paymentcryptography_keys`
* **New Data Source:** `awscc_route53profiles_profile`
* **New Data Source:** `awscc_route53profiles_profile_association`
* **New Data Source:** `awscc_route53profiles_profile_associations`
* **New Data Source:** `awscc_route53profiles_profile_resource_association`
* **New Data Source:** `awscc_route53profiles_profiles`
* **New Resource:** `awscc_bedrock_guardrail`
* **New Resource:** `awscc_ecr_repository_creation_template`
* **New Resource:** `awscc_gamelift_container_group_definition`
* **New Resource:** `awscc_paymentcryptography_alias`
* **New Resource:** `awscc_paymentcryptography_key`
* **New Resource:** `awscc_route53profiles_profile`
* **New Resource:** `awscc_route53profiles_profile_association`
* **New Resource:** `awscc_route53profiles_profile_resource_association`

## 0.74.0 (April 12, 2024)

FEATURES:

* **New Data Source:** `awscc_amplify_domains`
* **New Data Source:** `awscc_apigatewayv2_api_mappings`
* **New Data Source:** `awscc_apigatewayv2_integration_responses`
* **New Data Source:** `awscc_appstream_app_block_builders`
* **New Data Source:** `awscc_auditmanager_assessments`
* **New Data Source:** `awscc_autoscaling_lifecycle_hooks`
* **New Data Source:** `awscc_billingconductor_billing_groups`
* **New Data Source:** `awscc_billingconductor_custom_line_items`
* **New Data Source:** `awscc_billingconductor_pricing_plans`
* **New Data Source:** `awscc_billingconductor_pricing_rules`
* **New Data Source:** `awscc_ce_cost_categories`
* **New Data Source:** `awscc_cleanrooms_privacy_budget_template`
* **New Data Source:** `awscc_cloudformation_hook_default_versions`
* **New Data Source:** `awscc_cloudformation_hook_type_configs`
* **New Data Source:** `awscc_cloudformation_publishers`
* **New Data Source:** `awscc_cloudformation_resource_default_versions`
* **New Data Source:** `awscc_cloudformation_resource_versions`
* **New Data Source:** `awscc_cloudformation_stack`
* **New Data Source:** `awscc_cloudformation_stacks`
* **New Data Source:** `awscc_codedeploy_application`
* **New Data Source:** `awscc_codedeploy_applications`
* **New Data Source:** `awscc_codegurureviewer_repository_associations`
* **New Data Source:** `awscc_cognito_user_pool_group`
* **New Data Source:** `awscc_connect_approved_origins`
* **New Data Source:** `awscc_connect_instance_storage_configs`
* **New Data Source:** `awscc_connect_security_keys`
* **New Data Source:** `awscc_connect_traffic_distribution_groups`
* **New Data Source:** `awscc_detective_organization_admins`
* **New Data Source:** `awscc_ec2_enclave_certificate_iam_role_associations`
* **New Data Source:** `awscc_ec2_instance_connect_endpoint`
* **New Data Source:** `awscc_ec2_instance_connect_endpoints`
* **New Data Source:** `awscc_ec2_instances`
* **New Data Source:** `awscc_ec2_key_pair`
* **New Data Source:** `awscc_ec2_key_pairs`
* **New Data Source:** `awscc_ec2_security_groups`
* **New Data Source:** `awscc_ec2_subnets`
* **New Data Source:** `awscc_ec2_transit_gateway_multicast_domain_associations`
* **New Data Source:** `awscc_ec2_transit_gateway_multicast_group_members`
* **New Data Source:** `awscc_ec2_transit_gateway_multicast_group_sources`
* **New Data Source:** `awscc_elasticloadbalancingv2_trust_stores`
* **New Data Source:** `awscc_entityresolution_matching_workflow`
* **New Data Source:** `awscc_entityresolution_matching_workflows`
* **New Data Source:** `awscc_entityresolution_schema_mapping`
* **New Data Source:** `awscc_entityresolution_schema_mappings`
* **New Data Source:** `awscc_evidently_segments`
* **New Data Source:** `awscc_fms_notification_channels`
* **New Data Source:** `awscc_fms_policies`
* **New Data Source:** `awscc_fms_resource_sets`
* **New Data Source:** `awscc_globalaccelerator_endpoint_groups`
* **New Data Source:** `awscc_globalaccelerator_listeners`
* **New Data Source:** `awscc_guardduty_filters`
* **New Data Source:** `awscc_guardduty_ip_sets`
* **New Data Source:** `awscc_guardduty_masters`
* **New Data Source:** `awscc_guardduty_members`
* **New Data Source:** `awscc_guardduty_threat_intel_sets`
* **New Data Source:** `awscc_iam_instance_profile`
* **New Data Source:** `awscc_iam_instance_profiles`
* **New Data Source:** `awscc_imagebuilder_workflow`
* **New Data Source:** `awscc_iot_software_package_versions`
* **New Data Source:** `awscc_iotsitewise_access_policies`
* **New Data Source:** `awscc_iotsitewise_dashboards`
* **New Data Source:** `awscc_iotsitewise_projects`
* **New Data Source:** `awscc_kendra_data_sources`
* **New Data Source:** `awscc_kendra_faqs`
* **New Data Source:** `awscc_lambda_layer_version`
* **New Data Source:** `awscc_lambda_layer_version_permissions`
* **New Data Source:** `awscc_lambda_layer_versions`
* **New Data Source:** `awscc_lex_bot_aliases`
* **New Data Source:** `awscc_lex_bot_versions`
* **New Data Source:** `awscc_lex_resource_policies`
* **New Data Source:** `awscc_lightsail_load_balancer_tls_certificates`
* **New Data Source:** `awscc_location_tracker_consumers`
* **New Data Source:** `awscc_logs_subscription_filter`
* **New Data Source:** `awscc_macie_allow_lists`
* **New Data Source:** `awscc_macie_custom_data_identifiers`
* **New Data Source:** `awscc_macie_findings_filters`
* **New Data Source:** `awscc_mediaconnect_flow_entitlements`
* **New Data Source:** `awscc_mediaconnect_flow_outputs`
* **New Data Source:** `awscc_mediaconnect_flow_sources`
* **New Data Source:** `awscc_mediaconnect_flow_vpc_interfaces`
* **New Data Source:** `awscc_mediapackage_assets`
* **New Data Source:** `awscc_mediapackage_packaging_configurations`
* **New Data Source:** `awscc_mediatailor_source_location`
* **New Data Source:** `awscc_mediatailor_source_locations`
* **New Data Source:** `awscc_neptunegraph_private_graph_endpoints`
* **New Data Source:** `awscc_networkfirewall_logging_configurations`
* **New Data Source:** `awscc_organizations_accounts`
* **New Data Source:** `awscc_organizations_resource_policies`
* **New Data Source:** `awscc_qldb_streams`
* **New Data Source:** `awscc_quicksight_data_sets`
* **New Data Source:** `awscc_quicksight_data_sources`
* **New Data Source:** `awscc_quicksight_refresh_schedules`
* **New Data Source:** `awscc_quicksight_topics`
* **New Data Source:** `awscc_quicksight_vpc_connections`
* **New Data Source:** `awscc_rds_db_proxy_target_groups`
* **New Data Source:** `awscc_rolesanywhere_trust_anchors`
* **New Data Source:** `awscc_route53resolver_outpost_resolver`
* **New Data Source:** `awscc_route53resolver_outpost_resolvers`
* **New Data Source:** `awscc_s3_access_grants`
* **New Data Source:** `awscc_s3_access_grants_locations`
* **New Data Source:** `awscc_s3_multi_region_access_point_policies`
* **New Data Source:** `awscc_s3outposts_access_points`
* **New Data Source:** `awscc_securityhub_delegated_admins`
* **New Data Source:** `awscc_securityhub_insights`
* **New Data Source:** `awscc_securityhub_product_subscriptions`
* **New Data Source:** `awscc_securityhub_standards`
* **New Data Source:** `awscc_securitylake_aws_log_sources`
* **New Data Source:** `awscc_securitylake_data_lakes`
* **New Data Source:** `awscc_securitylake_subscribers`
* **New Data Source:** `awscc_signer_profile_permissions`
* **New Data Source:** `awscc_ssm_associations`
* **New Data Source:** `awscc_ssm_parameters`
* **New Data Source:** `awscc_ssmcontacts_contact_channels`
* **New Data Source:** `awscc_ssmcontacts_rotations`
* **New Data Source:** `awscc_sso_assignments`
* **New Data Source:** `awscc_sso_instance_access_control_attribute_configurations`
* **New Data Source:** `awscc_sso_permission_sets`
* **New Data Source:** `awscc_workspacesweb_browser_settings`
* **New Data Source:** `awscc_workspacesweb_browser_settings_plural`
* **New Data Source:** `awscc_workspacesweb_identity_provider`
* **New Data Source:** `awscc_workspacesweb_ip_access_settings`
* **New Data Source:** `awscc_workspacesweb_ip_access_settings_plural`
* **New Data Source:** `awscc_workspacesweb_network_settings`
* **New Data Source:** `awscc_workspacesweb_network_settings_plural`
* **New Data Source:** `awscc_workspacesweb_portal`
* **New Data Source:** `awscc_workspacesweb_portals`
* **New Data Source:** `awscc_workspacesweb_trust_store`
* **New Data Source:** `awscc_workspacesweb_trust_stores`
* **New Data Source:** `awscc_workspacesweb_user_access_logging_settings`
* **New Data Source:** `awscc_workspacesweb_user_access_logging_settings_plural`
* **New Data Source:** `awscc_workspacesweb_user_settings`
* **New Data Source:** `awscc_workspacesweb_user_settings_plural`
* **New Data Source:** `awscc_xray_groups`
* **New Resource:** `awscc_cleanrooms_privacy_budget_template`
* **New Resource:** `awscc_cloudformation_stack`
* **New Resource:** `awscc_codedeploy_application`
* **New Resource:** `awscc_cognito_user_pool_group`
* **New Resource:** `awscc_ec2_instance_connect_endpoint`
* **New Resource:** `awscc_ec2_key_pair`
* **New Resource:** `awscc_entityresolution_matching_workflow`
* **New Resource:** `awscc_entityresolution_schema_mapping`
* **New Resource:** `awscc_iam_instance_profile`
* **New Resource:** `awscc_imagebuilder_workflow`
* **New Resource:** `awscc_lambda_layer_version`
* **New Resource:** `awscc_logs_subscription_filter`
* **New Resource:** `awscc_mediatailor_source_location`
* **New Resource:** `awscc_route53resolver_outpost_resolver`
* **New Resource:** `awscc_workspacesweb_browser_settings`
* **New Resource:** `awscc_workspacesweb_identity_provider`
* **New Resource:** `awscc_workspacesweb_ip_access_settings`
* **New Resource:** `awscc_workspacesweb_network_settings`
* **New Resource:** `awscc_workspacesweb_portal`
* **New Resource:** `awscc_workspacesweb_trust_store`
* **New Resource:** `awscc_workspacesweb_user_access_logging_settings`
* **New Resource:** `awscc_workspacesweb_user_settings`

BREAKING CHANGES:

* data-source/awscc_apigateway_base_path_mappings: Removed
* data-source/awscc_batch_job_definition: Removed
* data-source/awscc_cleanrooms_analysis_templates: Removed
* data-source/awscc_cloudformation_module_versions: Removed
* data-source/awscc_customerprofiles_calculated_attribute_definitions: Removed
* data-source/awscc_customerprofiles_domains: Removed
* data-source/awscc_datazone_environments: Removed
* data-source/awscc_datazone_subscription_targets: Removed
* data-source/awscc_deadline_metered_products: Removed
* data-source/awscc_greengrassv2_component_versions: Removed
* data-source/awscc_imagebuilder_images: Removed
* data-source/awscc_ivs_stream_keys: Removed
* data-source/awscc_networkmanager_links: Removed
* data-source/awscc_opensearchserverless_access_policies: Removed
* data-source/awscc_opensearchserverless_security_configs: Removed
* data-source/awscc_opensearchserverless_security_policies: Removed
* data-source/awscc_opensearchservice_domains: Removed
* data-source/awscc_sns_topic_policy: Removed
* data-source/awscc_vpclattice_access_log_subscriptions: Removed
* data-source/awscc_vpclattice_listeners: Removed
* data-source/awscc_vpclattice_rules: Removed
* resource/awscc_batch_job_definition: Removed
* resource/awscc_ssmguiconnect_preferences: Removed
* resource/awscc_sns_topic_policy: Removed

## 0.73.0 (April  4, 2024)

FEATURES:

* **New Data Source:** `awscc_apigateway_base_path_mapping`
* **New Data Source:** `awscc_apigateway_base_path_mappings`
* **New Data Source:** `awscc_appintegrations_application`
* **New Data Source:** `awscc_appintegrations_applications`
* **New Data Source:** `awscc_applicationautoscaling_scalable_target`
* **New Data Source:** `awscc_applicationautoscaling_scalable_targets`
* **New Data Source:** `awscc_aps_scraper`
* **New Data Source:** `awscc_aps_scrapers`
* **New Data Source:** `awscc_bedrock_agent_alias`
* **New Data Source:** `awscc_bedrock_agent`
* **New Data Source:** `awscc_bedrock_agents`
* **New Data Source:** `awscc_bedrock_data_source`
* **New Data Source:** `awscc_bedrock_knowledge_base`
* **New Data Source:** `awscc_bedrock_knowledge_bases`
* **New Data Source:** `awscc_cleanroomsml_training_dataset`
* **New Data Source:** `awscc_cleanroomsml_training_datasets`
* **New Data Source:** `awscc_cloudfront_key_value_store`
* **New Data Source:** `awscc_cloudfront_key_value_stores`
* **New Data Source:** `awscc_codeartifact_package_group`
* **New Data Source:** `awscc_codeconnections_connection`
* **New Data Source:** `awscc_codeconnections_connections`
* **New Data Source:** `awscc_codepipeline_custom_action_type`
* **New Data Source:** `awscc_codepipeline_custom_action_types`
* **New Data Source:** `awscc_connect_instance`
* **New Data Source:** `awscc_connect_instances`
* **New Data Source:** `awscc_datazone_environment`
* **New Data Source:** `awscc_datazone_environments`
* **New Data Source:** `awscc_datazone_subscription_target`
* **New Data Source:** `awscc_datazone_subscription_targets`
* **New Data Source:** `awscc_deadline_farm`
* **New Data Source:** `awscc_deadline_farms`
* **New Data Source:** `awscc_deadline_fleet`
* **New Data Source:** `awscc_deadline_license_endpoint`
* **New Data Source:** `awscc_deadline_license_endpoints`
* **New Data Source:** `awscc_deadline_metered_product`
* **New Data Source:** `awscc_deadline_metered_products`
* **New Data Source:** `awscc_deadline_queue_environment`
* **New Data Source:** `awscc_deadline_queue_fleet_association`
* **New Data Source:** `awscc_deadline_queue`
* **New Data Source:** `awscc_deadline_storage_profile`
* **New Data Source:** `awscc_ec2_transit_gateway_route_table_association`
* **New Data Source:** `awscc_ec2_vpcdhcp_options_association`
* **New Data Source:** `awscc_ec2_vpcdhcp_options_associations`
* **New Data Source:** `awscc_entityresolution_id_namespace`
* **New Data Source:** `awscc_entityresolution_id_namespaces`
* **New Data Source:** `awscc_entityresolution_policy_statement`
* **New Data Source:** `awscc_globalaccelerator_cross_account_attachment`
* **New Data Source:** `awscc_globalaccelerator_cross_account_attachments`
* **New Data Source:** `awscc_groundstation_config`
* **New Data Source:** `awscc_groundstation_configs`
* **New Data Source:** `awscc_iot_billing_group`
* **New Data Source:** `awscc_iot_billing_groups`
* **New Data Source:** `awscc_iot_thing_group`
* **New Data Source:** `awscc_iot_thing_groups`
* **New Data Source:** `awscc_iot_thing_type`
* **New Data Source:** `awscc_iot_thing_types`
* **New Data Source:** `awscc_iot_thing`
* **New Data Source:** `awscc_iot_things`
* **New Data Source:** `awscc_iotanalytics_channel`
* **New Data Source:** `awscc_iotanalytics_channels`
* **New Data Source:** `awscc_iotanalytics_dataset`
* **New Data Source:** `awscc_iotanalytics_datasets`
* **New Data Source:** `awscc_iotanalytics_datastore`
* **New Data Source:** `awscc_iotanalytics_datastores`
* **New Data Source:** `awscc_iotanalytics_pipeline`
* **New Data Source:** `awscc_iotanalytics_pipelines`
* **New Data Source:** `awscc_ivs_encoder_configuration`
* **New Data Source:** `awscc_ivs_encoder_configurations`
* **New Data Source:** `awscc_ivs_playback_restriction_policies`
* **New Data Source:** `awscc_ivs_playback_restriction_policy`
* **New Data Source:** `awscc_ivs_storage_configuration`
* **New Data Source:** `awscc_ivs_storage_configurations`
* **New Data Source:** `awscc_ivschat_logging_configuration`
* **New Data Source:** `awscc_ivschat_logging_configurations`
* **New Data Source:** `awscc_ivschat_room`
* **New Data Source:** `awscc_ivschat_rooms`
* **New Data Source:** `awscc_kafkaconnect_custom_plugin`
* **New Data Source:** `awscc_kafkaconnect_custom_plugins`
* **New Data Source:** `awscc_kafkaconnect_worker_configuration`
* **New Data Source:** `awscc_kafkaconnect_worker_configurations`
* **New Data Source:** `awscc_networkmanager_link`
* **New Data Source:** `awscc_networkmanager_links`
* **New Data Source:** `awscc_omics_variant_store`
* **New Data Source:** `awscc_omics_variant_stores`
* **New Data Source:** `awscc_opensearchservice_domain`
* **New Data Source:** `awscc_opensearchservice_domains`
* **New Data Source:** `awscc_opsworkscm_server`
* **New Data Source:** `awscc_opsworkscm_servers`
* **New Data Source:** `awscc_proton_environment_account_connection`
* **New Data Source:** `awscc_proton_environment_account_connections`
* **New Data Source:** `awscc_redshift_cluster`
* **New Data Source:** `awscc_redshift_clusters`
* **New Data Source:** `awscc_s3outposts_endpoint`
* **New Data Source:** `awscc_s3outposts_endpoints`
* **New Data Source:** `awscc_securityhub_delegated_admin`
* **New Data Source:** `awscc_securityhub_insight`
* **New Data Source:** `awscc_securityhub_product_subscription`
* **New Data Source:** `awscc_securitylake_aws_log_source`
* **New Data Source:** `awscc_securitylake_data_lake`
* **New Data Source:** `awscc_securitylake_subscriber`
* **New Data Source:** `awscc_sns_topic`
* **New Data Source:** `awscc_sns_topics`
* **New Data Source:** `awscc_synthetics_canaries`
* **New Data Source:** `awscc_synthetics_canary`
* **New Data Source:** `awscc_synthetics_group`
* **New Data Source:** `awscc_synthetics_groups`
* **New Data Source:** `awscc_vpclattice_access_log_subscription`
* **New Data Source:** `awscc_vpclattice_access_log_subscriptions`
* **New Data Source:** `awscc_vpclattice_listener`
* **New Data Source:** `awscc_vpclattice_listeners`
* **New Data Source:** `awscc_vpclattice_rule`
* **New Data Source:** `awscc_vpclattice_rules`
* **New Data Source:** `awscc_vpclattice_service_network_service_association`
* **New Data Source:** `awscc_vpclattice_service_network_service_associations`
* **New Data Source:** `awscc_vpclattice_service_network_vpc_association`
* **New Data Source:** `awscc_vpclattice_service_network_vpc_associations`
* **New Data Source:** `awscc_vpclattice_service_network`
* **New Data Source:** `awscc_vpclattice_service_networks`
* **New Data Source:** `awscc_vpclattice_service`
* **New Data Source:** `awscc_vpclattice_services`
* **New Data Source:** `awscc_vpclattice_target_group`
* **New Data Source:** `awscc_vpclattice_target_groups`
* **New Resource:** `awscc_apigateway_base_path_mapping`
* **New Resource:** `awscc_appintegrations_application`
* **New Resource:** `awscc_applicationautoscaling_scalable_target`
* **New Resource:** `awscc_aps_scraper`
* **New Resource:** `awscc_bedrock_agent_alias`
* **New Resource:** `awscc_bedrock_agent`
* **New Resource:** `awscc_bedrock_data_source`
* **New Resource:** `awscc_bedrock_knowledge_base`
* **New Resource:** `awscc_cleanroomsml_training_dataset`
* **New Resource:** `awscc_cloudfront_key_value_store`
* **New Resource:** `awscc_codeartifact_package_group`
* **New Resource:** `awscc_codeconnections_connection`
* **New Resource:** `awscc_codepipeline_custom_action_type`
* **New Resource:** `awscc_connect_instance`
* **New Resource:** `awscc_datazone_environment`
* **New Resource:** `awscc_datazone_subscription_target`
* **New Resource:** `awscc_deadline_farm`
* **New Resource:** `awscc_deadline_fleet`
* **New Resource:** `awscc_deadline_license_endpoint`
* **New Resource:** `awscc_deadline_metered_product`
* **New Resource:** `awscc_deadline_queue_environment`
* **New Resource:** `awscc_deadline_queue_fleet_association`
* **New Resource:** `awscc_deadline_queue`
* **New Resource:** `awscc_deadline_storage_profile`
* **New Resource:** `awscc_ec2_transit_gateway_route_table_association`
* **New Resource:** `awscc_ec2_vpcdhcp_options_association`
* **New Resource:** `awscc_entityresolution_id_namespace`
* **New Resource:** `awscc_entityresolution_policy_statement`
* **New Resource:** `awscc_globalaccelerator_cross_account_attachment`
* **New Resource:** `awscc_groundstation_config`
* **New Resource:** `awscc_iot_billing_group`
* **New Resource:** `awscc_iot_thing_group`
* **New Resource:** `awscc_iot_thing_type`
* **New Resource:** `awscc_iot_thing`
* **New Resource:** `awscc_iotanalytics_channel`
* **New Resource:** `awscc_iotanalytics_dataset`
* **New Resource:** `awscc_iotanalytics_datastore`
* **New Resource:** `awscc_iotanalytics_pipeline`
* **New Resource:** `awscc_ivs_encoder_configuration`
* **New Resource:** `awscc_ivs_playback_restriction_policy`
* **New Resource:** `awscc_ivs_storage_configuration`
* **New Resource:** `awscc_ivschat_logging_configuration`
* **New Resource:** `awscc_ivschat_room`
* **New Resource:** `awscc_kafkaconnect_custom_plugin`
* **New Resource:** `awscc_kafkaconnect_worker_configuration`
* **New Resource:** `awscc_networkmanager_link`
* **New Resource:** `awscc_omics_variant_store`
* **New Resource:** `awscc_opensearchservice_domain`
* **New Resource:** `awscc_opsworkscm_server`
* **New Resource:** `awscc_proton_environment_account_connection`
* **New Resource:** `awscc_redshift_cluster`
* **New Resource:** `awscc_s3outposts_endpoint`
* **New Resource:** `awscc_securityhub_delegated_admin`
* **New Resource:** `awscc_securityhub_insight`
* **New Resource:** `awscc_securityhub_product_subscription`
* **New Resource:** `awscc_securitylake_aws_log_source`
* **New Resource:** `awscc_securitylake_data_lake`
* **New Resource:** `awscc_securitylake_subscriber`
* **New Resource:** `awscc_sns_topic`
* **New Resource:** `awscc_synthetics_canary`
* **New Resource:** `awscc_synthetics_group`
* **New Resource:** `awscc_vpclattice_access_log_subscription`
* **New Resource:** `awscc_vpclattice_listener`
* **New Resource:** `awscc_vpclattice_rule`
* **New Resource:** `awscc_vpclattice_service_network_service_association`
* **New Resource:** `awscc_vpclattice_service_network_vpc_association`
* **New Resource:** `awscc_vpclattice_service_network`
* **New Resource:** `awscc_vpclattice_service`
* **New Resource:** `awscc_vpclattice_target_group`

BUG FIXES:

* Fix `ValidationException: Identifier ... is not valid for identifier` errors ([#1501](https://github.com/hashicorp/terraform-provider-awscc/issues/1501))

## 0.72.1 (March 22, 2024)

BUG FIXES:

* Fix `Unable to Convert Configuration` errors ([#1490](https://github.com/hashicorp/terraform-provider-awscc/issues/1490))

## 0.72.0 (March 21, 2024)

FEATURES:

* **New Data Source:** `awscc_ec2_vpc_cidr_block`
* **New Resource:** `awscc_ec2_vpc_cidr_block`

## 0.71.0 (February 22, 2024)

FEATURES:

* **New Data Source:** `awscc_cognito_user_pool_risk_configuration_attachment`
* **New Data Source:** `awscc_ec2_security_group_ingress`
* **New Data Source:** `awscc_ec2_security_group_ingresses`
* **New Data Source:** `awscc_guardduty_master`
* **New Data Source:** `awscc_guardduty_member`
* **New Resource:** `awscc_cognito_user_pool_risk_configuration_attachment`
* **New Resource:** `awscc_ec2_security_group_ingress`
* **New Resource:** `awscc_guardduty_master`
* **New Resource:** `awscc_guardduty_member`

## 0.70.0 (February  8, 2024)

FEATURES:

* **New Data Source:** `awscc_appconfig_environment`
* **New Data Source:** `awscc_appconfig_hosted_configuration_version`
* **New Data Source:** `awscc_rds_integration`
* **New Data Source:** `awscc_rds_integrations`
* **New Resource:** `awscc_appconfig_environment`
* **New Resource:** `awscc_appconfig_hosted_configuration_version`
* **New Resource:** `awscc_rds_integration`

## 0.69.0 (January 25, 2024)

FEATURES:

* **New Data Source:** `awscc_batch_job_definition`
* **New Data Source:** `awscc_codebuild_fleet`
* **New Data Source:** `awscc_codebuild_fleets`
* **New Data Source:** `awscc_cognito_identity_pool`
* **New Data Source:** `awscc_cognito_identity_pools`
* **New Data Source:** `awscc_datazone_data_source`
* **New Data Source:** `awscc_datazone_domain`
* **New Data Source:** `awscc_datazone_domains`
* **New Data Source:** `awscc_datazone_environment_blueprint_configuration`
* **New Data Source:** `awscc_datazone_environment_profile`
* **New Data Source:** `awscc_datazone_project`
* **New Data Source:** `awscc_guardduty_filter`
* **New Data Source:** `awscc_ivs_stage`
* **New Data Source:** `awscc_ivs_stages`
* **New Data Source:** `awscc_ssmguiconnect_preferences`
* **New Resource:** `awscc_batch_job_definition`
* **New Resource:** `awscc_codebuild_fleet`
* **New Resource:** `awscc_cognito_identity_pool`
* **New Resource:** `awscc_datazone_data_source`
* **New Resource:** `awscc_datazone_domain`
* **New Resource:** `awscc_datazone_environment_blueprint_configuration`
* **New Resource:** `awscc_datazone_environment_profile`
* **New Resource:** `awscc_datazone_project`
* **New Resource:** `awscc_guardduty_filter`
* **New Resource:** `awscc_ivs_stage`
* **New Resource:** `awscc_ssmguiconnect_preferences`

BUG FIXES:

* Fix `Provider returned invalid result object after apply` errors ([#1363](https://github.com/hashicorp/terraform-provider-awscc/issues/1363))

## 0.68.0 (January 11, 2024)

FEATURES:

* **New Data Source:** `awscc_b2bi_partnership`
* **New Data Source:** `awscc_b2bi_partnerships`
* **New Data Source:** `awscc_connect_predefined_attribute`
* **New Data Source:** `awscc_ec2_instance`
* **New Data Source:** `awscc_ec2_security_group`
* **New Data Source:** `awscc_eks_access_entry`
* **New Data Source:** `awscc_emr_wal_workspace`
* **New Data Source:** `awscc_emr_wal_workspaces`
* **New Data Source:** `awscc_eventschemas_schema`
* **New Data Source:** `awscc_iot_certificate_provider`
* **New Data Source:** `awscc_iot_certificate_providers`
* **New Data Source:** `awscc_location_api_key`
* **New Data Source:** `awscc_location_api_keys`
* **New Data Source:** `awscc_neptunegraph_graph`
* **New Data Source:** `awscc_neptunegraph_graphs`
* **New Data Source:** `awscc_neptunegraph_private_graph_endpoint`
* **New Data Source:** `awscc_networkfirewall_tls_inspection_configuration`
* **New Data Source:** `awscc_networkfirewall_tls_inspection_configurations`
* **New Data Source:** `awscc_ssm_patch_baseline`
* **New Data Source:** `awscc_ssm_patch_baselines`
* **New Resource:** `awscc_b2bi_partnership`
* **New Resource:** `awscc_connect_predefined_attribute`
* **New Resource:** `awscc_ec2_instance`
* **New Resource:** `awscc_ec2_security_group`
* **New Resource:** `awscc_eks_access_entry`
* **New Resource:** `awscc_emr_wal_workspace`
* **New Resource:** `awscc_eventschemas_schema`
* **New Resource:** `awscc_iot_certificate_provider`
* **New Resource:** `awscc_location_api_key`
* **New Resource:** `awscc_neptunegraph_graph`
* **New Resource:** `awscc_neptunegraph_private_graph_endpoint`
* **New Resource:** `awscc_networkfirewall_tls_inspection_configuration`
* **New Resource:** `awscc_ssm_patch_baseline`

## 0.67.0 (December 14, 2023)

FEATURES:

* provider: Add `https_proxy` and `no_proxy` arguments
* **New Data Source:** `awscc_arczonalshift_zonal_autoshift_configuration`
* **New Data Source:** `awscc_arczonalshift_zonal_autoshift_configurations`
* **New Data Source:** `awscc_b2bi_capabilities`
* **New Data Source:** `awscc_b2bi_capability`
* **New Data Source:** `awscc_b2bi_profile`
* **New Data Source:** `awscc_b2bi_profiles`
* **New Data Source:** `awscc_b2bi_transformer`
* **New Data Source:** `awscc_b2bi_transformers`
* **New Data Source:** `awscc_dms_data_provider`
* **New Data Source:** `awscc_dms_data_providers`
* **New Data Source:** `awscc_dms_instance_profile`
* **New Data Source:** `awscc_dms_instance_profiles`
* **New Data Source:** `awscc_dms_migration_project`
* **New Data Source:** `awscc_dms_migration_projects`
* **New Data Source:** `awscc_ec2_snapshot_block_public_access`
* **New Data Source:** `awscc_ec2_snapshot_block_public_accesses`
* **New Data Source:** `awscc_eventschemas_discoverer`
* **New Data Source:** `awscc_eventschemas_discoverers`
* **New Data Source:** `awscc_eventschemas_registries`
* **New Data Source:** `awscc_eventschemas_registry`
* **New Data Source:** `awscc_fis_target_account_configuration`
* **New Data Source:** `awscc_lambda_event_invoke_config`
* **New Data Source:** `awscc_securityhub_hub`
* **New Data Source:** `awscc_securityhub_hubs`
* **New Data Source:** `awscc_workspacesthinclient_environment`
* **New Data Source:** `awscc_workspacesthinclient_environments`
* **New Resource:** `awscc_arczonalshift_zonal_autoshift_configuration`
* **New Resource:** `awscc_b2bi_capability`
* **New Resource:** `awscc_b2bi_profile`
* **New Resource:** `awscc_b2bi_transformer`
* **New Resource:** `awscc_dms_data_provider`
* **New Resource:** `awscc_dms_instance_profile`
* **New Resource:** `awscc_dms_migration_project`
* **New Resource:** `awscc_ec2_snapshot_block_public_access`
* **New Resource:** `awscc_eventschemas_discoverer`
* **New Resource:** `awscc_eventschemas_registry`
* **New Resource:** `awscc_fis_target_account_configuration`
* **New Resource:** `awscc_lambda_event_invoke_config`
* **New Resource:** `awscc_securityhub_hub`
* **New Resource:** `awscc_workspacesthinclient_environment`

## 0.66.0 (November 30, 2023)

FEATURES:

* **New Data Source:** `awscc_backup_restore_testing_plan`
* **New Data Source:** `awscc_backup_restore_testing_plans`
* **New Data Source:** `awscc_backup_restore_testing_selection`
* **New Data Source:** `awscc_backup_restore_testing_selections`
* **New Data Source:** `awscc_codestarconnections_repository_link`
* **New Data Source:** `awscc_codestarconnections_repository_links`
* **New Data Source:** `awscc_codestarconnections_sync_configuration`
* **New Data Source:** `awscc_codestarconnections_sync_configurations`
* **New Data Source:** `awscc_eks_pod_identity_association`
* **New Data Source:** `awscc_elasticache_serverless_cache`
* **New Data Source:** `awscc_elasticache_serverless_caches`
* **New Data Source:** `awscc_elasticloadbalancingv2_trust_store`
* **New Data Source:** `awscc_elasticloadbalancingv2_trust_store_revocation`
* **New Data Source:** `awscc_guardduty_ip_set`
* **New Data Source:** `awscc_imagebuilder_lifecycle_policies`
* **New Data Source:** `awscc_imagebuilder_lifecycle_policy`
* **New Data Source:** `awscc_logs_deliveries`
* **New Data Source:** `awscc_logs_delivery`
* **New Data Source:** `awscc_logs_delivery_destination`
* **New Data Source:** `awscc_logs_delivery_destinations`
* **New Data Source:** `awscc_logs_delivery_source`
* **New Data Source:** `awscc_logs_delivery_sources`
* **New Data Source:** `awscc_logs_log_anomaly_detector`
* **New Data Source:** `awscc_logs_log_anomaly_detectors`
* **New Data Source:** `awscc_opensearchserverless_lifecycle_policy`
* **New Data Source:** `awscc_s3_access_grant`
* **New Data Source:** `awscc_s3_access_grants_instance`
* **New Data Source:** `awscc_s3_access_grants_instances`
* **New Data Source:** `awscc_s3_access_grants_location`
* **New Data Source:** `awscc_s3express_bucket_policies`
* **New Data Source:** `awscc_s3express_bucket_policy`
* **New Data Source:** `awscc_s3express_directory_bucket`
* **New Data Source:** `awscc_s3express_directory_buckets`
* **New Data Source:** `awscc_sagemaker_inference_component`
* **New Data Source:** `awscc_sagemaker_inference_components`
* **New Resource:** `awscc_backup_restore_testing_plan`
* **New Resource:** `awscc_backup_restore_testing_selection`
* **New Resource:** `awscc_codestarconnections_repository_link`
* **New Resource:** `awscc_codestarconnections_sync_configuration`
* **New Resource:** `awscc_eks_pod_identity_association`
* **New Resource:** `awscc_elasticache_serverless_cache`
* **New Resource:** `awscc_elasticloadbalancingv2_trust_store`
* **New Resource:** `awscc_elasticloadbalancingv2_trust_store_revocation`
* **New Resource:** `awscc_guardduty_ip_set`
* **New Resource:** `awscc_imagebuilder_lifecycle_policy`
* **New Resource:** `awscc_logs_delivery`
* **New Resource:** `awscc_logs_delivery_destination`
* **New Resource:** `awscc_logs_delivery_source`
* **New Resource:** `awscc_logs_log_anomaly_detector`
* **New Resource:** `awscc_opensearchserverless_lifecycle_policy`
* **New Resource:** `awscc_s3_access_grant`
* **New Resource:** `awscc_s3_access_grants_instance`
* **New Resource:** `awscc_s3_access_grants_location`
* **New Resource:** `awscc_s3express_bucket_policy`
* **New Resource:** `awscc_s3express_directory_bucket`
* **New Resource:** `awscc_sagemaker_inference_component`

## 0.65.0 (November 16, 2023)

FEATURES:

* **New Data Source:** `awscc_applicationautoscaling_scaling_policy`
* **New Data Source:** `awscc_ec2_security_group_egress`
* **New Data Source:** `awscc_ec2_security_group_egresses`
* **New Data Source:** `awscc_gamelift_game_session_queue`
* **New Data Source:** `awscc_gamelift_game_session_queues`
* **New Data Source:** `awscc_gamelift_matchmaking_configuration`
* **New Data Source:** `awscc_gamelift_matchmaking_configurations`
* **New Data Source:** `awscc_gamelift_matchmaking_rule_set`
* **New Data Source:** `awscc_gamelift_matchmaking_rule_sets`
* **New Data Source:** `awscc_gamelift_script`
* **New Data Source:** `awscc_gamelift_scripts`
* **New Data Source:** `awscc_guardduty_threat_intel_set`
* **New Data Source:** `awscc_s3_storage_lens_group`
* **New Data Source:** `awscc_s3_storage_lens_groups`
* **New Resource:** `awscc_applicationautoscaling_scaling_policy`
* **New Resource:** `awscc_ec2_security_group_egress`
* **New Resource:** `awscc_gamelift_game_session_queue`
* **New Resource:** `awscc_gamelift_matchmaking_configuration`
* **New Resource:** `awscc_gamelift_matchmaking_rule_set`
* **New Resource:** `awscc_gamelift_script`
* **New Resource:** `awscc_guardduty_threat_intel_set`
* **New Resource:** `awscc_s3_storage_lens_group`

## 0.64.0 (November  9, 2023)

FEATURES:

* **New Data Source:** `awscc_appconfig_configuration_profile`
* **New Data Source:** `awscc_cognito_user_pool_user_to_group_attachment`
* **New Data Source:** `awscc_ec2_vpc_gateway_attachment`
* **New Data Source:** `awscc_ec2_vpc_gateway_attachments`
* **New Data Source:** `awscc_events_rule`
* **New Data Source:** `awscc_events_rules`
* **New Data Source:** `awscc_iam_user`
* **New Data Source:** `awscc_iam_users`
* **New Data Source:** `awscc_medialive_multiplex`
* **New Data Source:** `awscc_medialive_multiplexes`
* **New Data Source:** `awscc_medialive_multiplexprogram`
* **New Data Source:** `awscc_route53resolver_firewall_domain_lists`
* **New Resource:** `awscc_appconfig_configuration_profile`
* **New Resource:** `awscc_cognito_user_pool_user_to_group_attachment`
* **New Resource:** `awscc_ec2_vpc_gateway_attachment`
* **New Resource:** `awscc_events_rule`
* **New Resource:** `awscc_iam_user`
* **New Resource:** `awscc_medialive_multiplex`
* **New Resource:** `awscc_medialive_multiplexprogram`

BREAKING CHANGES:

* resource/awscc_apigatewayv2_api: `body` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_apigatewayv2_integration_response: `response_parameters` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_apigatewayv2_integration_response: `response_templates` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_apigatewayv2_model: `schema` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_apigatewayv2_route: `request_models` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_apigatewayv2_route: `request_parameters` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_backup_backup_plan: `backup_plan.advance_backup_settings.backup_options` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_codeartifact_domain: `permissions_policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_codeartifact_repository: `permissions_policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_cognito_identity_pool_principal_tag: `principal_tags` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_connect_view: `template` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_dms_replication_config: `replication_settings` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_dms_replication_config: `supplemental_settings` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_dms_replication_config: `table_mappings` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_dynamodb_table: `key_schema` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_ecr_registry_policy: `policy_text` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_efs_file_system: `file_system_policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_eventschemas_registry_policy: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_events_archive: `event_pattern` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_iam_group_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_iam_role_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_iam_user_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lakeformation_data_cells_filter: `all_rows_wildcard` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lakeformation_principal_permissions: `catalog` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lakeformation_principal_permissions: `table_wildcard` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lakeformation_tag_association: `catalog` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lakeformation_tag_association: `table_wildcard` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lambda_function: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_lex_resource_policy: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_logs_log_group: `data_protection_policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_msk_cluster_policy: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_mwaa_environment: `airflow_configuration_options` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_mwaa_environment: `tags` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_memorydb_parameter_group: `parameters` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_oam_sink: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_pinpoint_in_app_template: `custom_config` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_pinpoint_in_app_template: `tags` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_ram_permission: `policy_template` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_rds_db_cluster_parameter_group: `parameters` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_rds_db_parameter_group: `parameters` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_s3_access_point: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_s3_multi_region_access_point_policy: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_s3_storage_lens: `storage_lens_configuration.data_export.s3_bucket_destination.encryption.sses3` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_s3objectlambda_access_point_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_s3outposts_access_point: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_s3outposts_bucket_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_sns_topic_inline_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_sqs_queue_inline_policy: `policy_document` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_servicecatalogappregistry_attribute_group: `attributes` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_shield_protection: `block` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_shield_protection: `count` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_stepfunctions_state_machine: `definition` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_vpclattice_auth_policy: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_vpclattice_resource_policy: `policy` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_wafv2_logging_configuration: `redacted_fields.match_pattern.all` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_wafv2_logging_configuration: `redacted_fields.method` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_wafv2_logging_configuration: `redacted_fields.query_string` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* resource/awscc_wafv2_logging_configuration: `redacted_fields.uri_path` attribute's type has changed from  `Map of String` to `String` and must be valid JSON
* data-source/awscc_apigatewayv2_api: `body` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_apigatewayv2_integration_response: `response_parameters` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_apigatewayv2_integration_response: `response_templates` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_apigatewayv2_model: `schema` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_apigatewayv2_route: `request_models` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_apigatewayv2_route: `request_parameters` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_backup_backup_plan: `backup_plan.advance_backup_settings.backup_options` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_codeartifact_domain: `permissions_policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_codeartifact_repository: `permissions_policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_cognito_identity_pool_principal_tag: `principal_tags` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_connect_view: `template` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_dms_replication_config: `replication_settings` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_dms_replication_config: `supplemental_settings` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_dms_replication_config: `table_mappings` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_dynamodb_table: `key_schema` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_ecr_registry_policy: `policy_text` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_efs_file_system: `file_system_policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_eventschemas_registry_policy: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_events_archive: `event_pattern` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_iam_group_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_iam_role_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_iam_user_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lakeformation_data_cells_filter: `all_rows_wildcard` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lakeformation_principal_permissions: `catalog` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lakeformation_principal_permissions: `table_wildcard` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lakeformation_tag_association: `catalog` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lakeformation_tag_association: `table_wildcard` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lambda_function: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_lex_resource_policy: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_logs_log_group: `data_protection_policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_msk_cluster_policy: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_mwaa_environment: `airflow_configuration_options` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_mwaa_environment: `tags` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_memorydb_parameter_group: `parameters` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_oam_sink: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_pinpoint_in_app_template: `custom_config` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_pinpoint_in_app_template: `tags` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_ram_permission: `policy_template` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_rds_db_cluster_parameter_group: `parameters` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_rds_db_parameter_group: `parameters` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_s3_access_point: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_s3_multi_region_access_point_policy: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_s3_storage_lens: `storage_lens_configuration.data_export.s3_bucket_destination.encryption.sses3` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_s3objectlambda_access_point_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_s3outposts_access_point: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_s3outposts_bucket_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_sns_topic_inline_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_sqs_queue_inline_policy: `policy_document` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_servicecatalogappregistry_attribute_group: `attributes` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_shield_protection: `block` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_shield_protection: `count` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_stepfunctions_state_machine: `definition` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_vpclattice_auth_policy: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_vpclattice_resource_policy: `policy` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_wafv2_logging_configuration: `redacted_fields.match_pattern.all` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_wafv2_logging_configuration: `redacted_fields.method` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_wafv2_logging_configuration: `redacted_fields.query_string` attribute's type has changed from  `Map of String` to `String`
* data-source/awscc_wafv2_logging_configuration: `redacted_fields.uri_path` attribute's type has changed from  `Map of String` to `String`

## 0.63.0 (October 26, 2023)

FEATURES:

* **New Data Source:** `awscc_appconfig_application`
* **New Data Source:** `awscc_appconfig_applications`
* **New Data Source:** `awscc_appsync_function_configuration`
* **New Data Source:** `awscc_appsync_resolver`
* **New Data Source:** `awscc_autoscaling_auto_scaling_group`
* **New Data Source:** `awscc_autoscaling_auto_scaling_groups`
* **New Data Source:** `awscc_cognito_log_delivery_configuration`
* **New Data Source:** `awscc_cognito_user_pool_client`
* **New Data Source:** `awscc_entityresolution_id_mapping_workflow`
* **New Data Source:** `awscc_entityresolution_id_mapping_workflows`
* **New Data Source:** `awscc_events_event_bus`
* **New Data Source:** `awscc_events_event_buses`
* **New Data Source:** `awscc_iam_group`
* **New Data Source:** `awscc_iam_groups`
* **New Data Source:** `awscc_lambda_version`
* **New Data Source:** `awscc_msk_replicator`
* **New Data Source:** `awscc_msk_replicators`
* **New Data Source:** `awscc_route53resolver_firewall_rule_group_associations`
* **New Data Source:** `awscc_route53resolver_firewall_rule_groups`
* **New Resource:** `awscc_appconfig_application`
* **New Resource:** `awscc_appsync_function_configuration`
* **New Resource:** `awscc_appsync_resolver`
* **New Resource:** `awscc_autoscaling_auto_scaling_group`
* **New Resource:** `awscc_cognito_log_delivery_configuration`
* **New Resource:** `awscc_cognito_user_pool_client`
* **New Resource:** `awscc_entityresolution_id_mapping_workflow`
* **New Resource:** `awscc_events_event_bus`
* **New Resource:** `awscc_iam_group`
* **New Resource:** `awscc_lambda_version`
* **New Resource:** `awscc_msk_replicator`

## 0.62.0 (October 12, 2023)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_domain_name`
* **New Data Source:** `awscc_apigatewayv2_domain_names`
* **New Data Source:** `awscc_appsync_domain_names`
* **New Data Source:** `awscc_cognito_user_pool_user`
* **New Data Source:** `awscc_connect_security_profile`
* **New Data Source:** `awscc_elasticloadbalancingv2_load_balancer`
* **New Data Source:** `awscc_elasticloadbalancingv2_load_balancers`
* **New Data Source:** `awscc_healthimaging_datastore`
* **New Data Source:** `awscc_healthimaging_datastores`
* **New Data Source:** `awscc_iot_software_package`
* **New Data Source:** `awscc_iot_software_package_version`
* **New Data Source:** `awscc_iot_software_packages`
* **New Data Source:** `awscc_s3_bucket_policies`
* **New Data Source:** `awscc_s3_bucket_policy`
* **New Data Source:** `awscc_ssm_parameter`
* **New Resource:** `awscc_apigatewayv2_domain_name`
* **New Resource:** `awscc_cognito_user_pool_user`
* **New Resource:** `awscc_connect_security_profile`
* **New Resource:** `awscc_elasticloadbalancingv2_load_balancer`
* **New Resource:** `awscc_healthimaging_datastore`
* **New Resource:** `awscc_iot_software_package`
* **New Resource:** `awscc_iot_software_package_version`
* **New Resource:** `awscc_s3_bucket_policy`
* **New Resource:** `awscc_ssm_parameter`

## 0.61.0 (September 21, 2023)

FEATURES:

* **New Data Source:** `awscc_ec2_transit_gateway_route_table`
* **New Data Source:** `awscc_ec2_transit_gateway_route_tables`
* **New Data Source:** `awscc_ec2_vpc_endpoint_connection_notification`
* **New Data Source:** `awscc_ec2_vpc_endpoint_connection_notifications`
* **New Data Source:** `awscc_mediapackagev2_channel`
* **New Data Source:** `awscc_mediapackagev2_channel_group`
* **New Data Source:** `awscc_mediapackagev2_channel_groups`
* **New Data Source:** `awscc_mediapackagev2_channel_policy`
* **New Data Source:** `awscc_mediapackagev2_origin_endpoint`
* **New Data Source:** `awscc_mediapackagev2_origin_endpoint_policy`
* **New Data Source:** `awscc_sagemaker_data_quality_job_definitions`
* **New Data Source:** `awscc_sagemaker_model_bias_job_definitions`
* **New Data Source:** `awscc_sagemaker_model_explainability_job_definitions`
* **New Data Source:** `awscc_sagemaker_model_quality_job_definitions`
* **New Resource:** `awscc_ec2_transit_gateway_route_table`
* **New Resource:** `awscc_ec2_vpc_endpoint_connection_notification`
* **New Resource:** `awscc_mediapackagev2_channel`
* **New Resource:** `awscc_mediapackagev2_channel_group`
* **New Resource:** `awscc_mediapackagev2_channel_policy`
* **New Resource:** `awscc_mediapackagev2_origin_endpoint`
* **New Resource:** `awscc_mediapackagev2_origin_endpoint_policy`

## 0.60.0 (September  7, 2023)

FEATURES:

* **New Data Source:** `awscc_chatbot_microsoft_teams_channel_configurations`
* **New Data Source:** `awscc_cleanrooms_analysis_template`
* **New Data Source:** `awscc_cleanrooms_analysis_templates`
* **New Data Source:** `awscc_cloudformation_hook_versions`
* **New Data Source:** `awscc_connect_view`
* **New Data Source:** `awscc_connect_view_version`
* **New Data Source:** `awscc_ec2_eip_association`
* **New Data Source:** `awscc_ec2_eip_associations`
* **New Data Source:** `awscc_guardduty_detector`
* **New Data Source:** `awscc_guardduty_detectors`
* **New Data Source:** `awscc_iotwireless_task_definitions`
* **New Data Source:** `awscc_pcaconnectorad_connector`
* **New Data Source:** `awscc_pcaconnectorad_connectors`
* **New Data Source:** `awscc_pcaconnectorad_directory_registration`
* **New Data Source:** `awscc_pcaconnectorad_directory_registrations`
* **New Data Source:** `awscc_pcaconnectorad_service_principal_name`
* **New Data Source:** `awscc_pcaconnectorad_template`
* **New Data Source:** `awscc_pcaconnectorad_template_group_access_control_entry`
* **New Resource:** `awscc_cleanrooms_analysis_template`
* **New Resource:** `awscc_connect_view`
* **New Resource:** `awscc_connect_view_version`
* **New Resource:** `awscc_ec2_eip_association`
* **New Resource:** `awscc_guardduty_detector`
* **New Resource:** `awscc_pcaconnectorad_connector`
* **New Resource:** `awscc_pcaconnectorad_directory_registration`
* **New Resource:** `awscc_pcaconnectorad_service_principal_name`
* **New Resource:** `awscc_pcaconnectorad_template`
* **New Resource:** `awscc_pcaconnectorad_template_group_access_control_entry`

## 0.59.0 (August 24, 2023)

NOTES:

* provider: Updates to Go 1.20, the last release that will run on any release of Windows 7, 8, Server 2008 and Server 2012. A future release will update to Go 1.21, and these platforms will no longer be supported
* provider: Updates to Go 1.20, the last release that will run on macOS 10.13 High Sierra or 10.14 Mojave. A future release will update to Go 1.21, and these platforms will no longer be supported
* provider: Updates to Go 1.20. The provider will now notice the `trust-ad` option in `/etc/resolv.conf` and, if set, will set the "authentic data" option in outgoing DNS requests in order to better match the behavior of the GNU libc resolver

## 0.58.0 (August 10, 2023)

FEATURES:

* **New Data Source:** `awscc_cloudwatch_alarm`
* **New Data Source:** `awscc_cloudwatch_alarms`
* **New Data Source:** `awscc_config_config_rule`
* **New Data Source:** `awscc_config_config_rules`
* **New Data Source:** `awscc_connect_traffic_distribution_group`
* **New Data Source:** `awscc_datasync_location_azure_blob`
* **New Data Source:** `awscc_datasync_location_azure_blobs`
* **New Data Source:** `awscc_dms_replication_config`
* **New Data Source:** `awscc_dms_replication_configs`
* **New Data Source:** `awscc_ec2_network_interface_attachment`
* **New Data Source:** `awscc_ec2_network_interface_attachments`
* **New Data Source:** `awscc_ec2_route`
* **New Data Source:** `awscc_lambda_layer_version_permission`
* **New Data Source:** `awscc_mediatailor_channel`
* **New Data Source:** `awscc_mediatailor_channel_policy`
* **New Data Source:** `awscc_mediatailor_channels`
* **New Data Source:** `awscc_mediatailor_live_source`
* **New Data Source:** `awscc_mediatailor_vod_source`
* **New Data Source:** `awscc_pipes_pipes`
* **New Data Source:** `awscc_sqs_queue_inline_policy`
* **New Resource:** `awscc_cloudwatch_alarm`
* **New Resource:** `awscc_config_config_rule`
* **New Resource:** `awscc_connect_traffic_distribution_group`
* **New Resource:** `awscc_datasync_location_azure_blob`
* **New Resource:** `awscc_dms_replication_config`
* **New Resource:** `awscc_ec2_network_interface_attachment`
* **New Resource:** `awscc_ec2_route`
* **New Resource:** `awscc_lambda_layer_version_permission`
* **New Resource:** `awscc_mediatailor_channel`
* **New Resource:** `awscc_mediatailor_channel_policy`
* **New Resource:** `awscc_mediatailor_live_source`
* **New Resource:** `awscc_mediatailor_vod_source`
* **New Resource:** `awscc_sqs_queue_inline_policy`

## 0.57.0 (July 27, 2023)

FEATURES:

* **New Data Source:** `awscc_iam_managed_policies`
* **New Data Source:** `awscc_iam_managed_policy`
* **New Data Source:** `awscc_lambda_permission`
* **New Data Source:** `awscc_sns_topic_inline_policy`
* **New Resource:** `awscc_iam_managed_policy`
* **New Resource:** `awscc_lambda_permission`
* **New Resource:** `awscc_sns_topic_inline_policy`

## 0.56.0 (July 20, 2023)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_api_mapping`
* **New Data Source:** `awscc_connect_queue`
* **New Data Source:** `awscc_connect_routing_profile`
* **New Data Source:** `awscc_iam_group_policy`
* **New Data Source:** `awscc_iam_role_policy`
* **New Data Source:** `awscc_iam_user_policy`
* **New Data Source:** `awscc_logs_account_policy`
* **New Data Source:** `awscc_sns_topic_policy`
* **New Resource:** `awscc_apigatewayv2_api_mapping`
* **New Resource:** `awscc_connect_queue`
* **New Resource:** `awscc_connect_routing_profile`
* **New Resource:** `awscc_iam_group_policy`
* **New Resource:** `awscc_iam_role_policy`
* **New Resource:** `awscc_iam_user_policy`
* **New Resource:** `awscc_logs_account_policy`
* **New Resource:** `awscc_sns_topic_policy`

## 0.55.0 (June 29, 2023)

FEATURES:

* **New Data Source:** `awscc_apprunner_auto_scaling_configuration`
* **New Data Source:** `awscc_apprunner_auto_scaling_configurations`
* **New Data Source:** `awscc_appstream_app_block_builder`
* **New Data Source:** `awscc_appsync_source_api_association`
* **New Data Source:** `awscc_cleanrooms_configured_table_association`
* **New Data Source:** `awscc_cognito_identity_pool_principal_tag`
* **New Data Source:** `awscc_comprehend_document_classifier`
* **New Data Source:** `awscc_comprehend_document_classifiers`
* **New Data Source:** `awscc_connect_prompt`
* **New Data Source:** `awscc_customerprofiles_calculated_attribute_definition`
* **New Data Source:** `awscc_customerprofiles_calculated_attribute_definitions`
* **New Data Source:** `awscc_customerprofiles_event_stream`
* **New Data Source:** `awscc_ec2_launch_template`
* **New Data Source:** `awscc_ec2_launch_templates`
* **New Data Source:** `awscc_ec2_volume_attachment`
* **New Data Source:** `awscc_ec2_volume_attachments`
* **New Data Source:** `awscc_iam_service_linked_role`
* **New Data Source:** `awscc_organizations_organization`
* **New Data Source:** `awscc_organizations_organizations`
* **New Data Source:** `awscc_stepfunctions_state_machine_alias`
* **New Data Source:** `awscc_stepfunctions_state_machine_version`
* **New Data Source:** `awscc_verifiedpermissions_identity_source`
* **New Data Source:** `awscc_verifiedpermissions_policy`
* **New Data Source:** `awscc_verifiedpermissions_policy_store`
* **New Data Source:** `awscc_verifiedpermissions_policy_stores`
* **New Data Source:** `awscc_verifiedpermissions_policy_template`
* **New Data Source:** `awscc_vpclattice_auth_policy`
* **New Data Source:** `awscc_vpclattice_resource_policy`
* **New Resource:** `awscc_apprunner_auto_scaling_configuration`
* **New Resource:** `awscc_appstream_app_block_builder`
* **New Resource:** `awscc_appsync_source_api_association`
* **New Resource:** `awscc_cleanrooms_configured_table_association`
* **New Resource:** `awscc_cognito_identity_pool_principal_tag`
* **New Resource:** `awscc_comprehend_document_classifier`
* **New Resource:** `awscc_connect_prompt`
* **New Resource:** `awscc_customerprofiles_calculated_attribute_definition`
* **New Resource:** `awscc_customerprofiles_event_stream`
* **New Resource:** `awscc_ec2_launch_template`
* **New Resource:** `awscc_ec2_volume_attachment`
* **New Resource:** `awscc_iam_service_linked_role`
* **New Resource:** `awscc_organizations_organization`
* **New Resource:** `awscc_stepfunctions_state_machine_alias`
* **New Resource:** `awscc_stepfunctions_state_machine_version`
* **New Resource:** `awscc_verifiedpermissions_identity_source`
* **New Resource:** `awscc_verifiedpermissions_policy`
* **New Resource:** `awscc_verifiedpermissions_policy_store`
* **New Resource:** `awscc_verifiedpermissions_policy_template`
* **New Resource:** `awscc_vpclattice_auth_policy`
* **New Resource:** `awscc_vpclattice_resource_policy`

## 0.54.0 (June 15, 2023)

FEATURES:

* **New Data Source:** `awscc_athena_capacity_reservation`
* **New Data Source:** `awscc_athena_capacity_reservations`
* **New Data Source:** `awscc_cleanrooms_collaboration`
* **New Data Source:** `awscc_cleanrooms_collaborations`
* **New Data Source:** `awscc_cleanrooms_configured_table`
* **New Data Source:** `awscc_cleanrooms_configured_tables`
* **New Data Source:** `awscc_cleanrooms_membership`
* **New Data Source:** `awscc_cleanrooms_memberships`
* **New Data Source:** `awscc_mediaconnect_bridge`
* **New Data Source:** `awscc_mediaconnect_bridge_output`
* **New Data Source:** `awscc_mediaconnect_bridge_source`
* **New Data Source:** `awscc_mediaconnect_bridges`
* **New Data Source:** `awscc_mediaconnect_gateway`
* **New Data Source:** `awscc_mediaconnect_gateways`
* **New Data Source:** `awscc_rds_custom_db_engine_version`
* **New Data Source:** `awscc_rds_custom_db_engine_versions`
* **New Data Source:** `awscc_securityhub_standard`
* **New Resource:** `awscc_athena_capacity_reservation`
* **New Resource:** `awscc_cleanrooms_collaboration`
* **New Resource:** `awscc_cleanrooms_configured_table`
* **New Resource:** `awscc_cleanrooms_membership`
* **New Resource:** `awscc_mediaconnect_bridge`
* **New Resource:** `awscc_mediaconnect_bridge_output`
* **New Resource:** `awscc_mediaconnect_bridge_source`
* **New Resource:** `awscc_mediaconnect_gateway`
* **New Resource:** `awscc_rds_custom_db_engine_version`
* **New Resource:** `awscc_securityhub_standard`

## 0.53.0 (June  1, 2023)

FEATURES:

* **New Data Source:** `awscc_detective_organization_admin`
* **New Data Source:** `awscc_ec2_subnet_cidr_block`
* **New Data Source:** `awscc_ec2_subnet_cidr_blocks`
* **New Data Source:** `awscc_quicksight_topic`
* **New Data Source:** `awscc_shield_drt_access`
* **New Data Source:** `awscc_shield_drt_accesses`
* **New Data Source:** `awscc_shield_proactive_engagement`
* **New Data Source:** `awscc_shield_proactive_engagements`
* **New Data Source:** `awscc_shield_protection`
* **New Data Source:** `awscc_shield_protection_group`
* **New Data Source:** `awscc_shield_protection_groups`
* **New Data Source:** `awscc_shield_protections`
* **New Resource:** `awscc_detective_organization_admin`
* **New Resource:** `awscc_ec2_subnet_cidr_block`
* **New Resource:** `awscc_quicksight_topic`
* **New Resource:** `awscc_shield_drt_access`
* **New Resource:** `awscc_shield_proactive_engagement`
* **New Resource:** `awscc_shield_protection`
* **New Resource:** `awscc_shield_protection_group`

## 0.52.0 (May 11, 2023)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_integration_response`
* **New Data Source:** `awscc_backupgateway_hypervisor`
* **New Data Source:** `awscc_backupgateway_hypervisors`
* **New Data Source:** `awscc_datasync_storage_system`
* **New Data Source:** `awscc_datasync_storage_systems`
* **New Data Source:** `awscc_ec2_verified_access_endpoint`
* **New Data Source:** `awscc_ec2_verified_access_endpoints`
* **New Data Source:** `awscc_ec2_verified_access_group`
* **New Data Source:** `awscc_ec2_verified_access_groups`
* **New Data Source:** `awscc_ec2_verified_access_instance`
* **New Data Source:** `awscc_ec2_verified_access_instances`
* **New Data Source:** `awscc_ec2_verified_access_trust_provider`
* **New Data Source:** `awscc_ec2_verified_access_trust_providers`
* **New Data Source:** `awscc_osis_pipeline`
* **New Data Source:** `awscc_osis_pipelines`
* **New Data Source:** `awscc_proton_environment_template`
* **New Data Source:** `awscc_proton_environment_templates`
* **New Data Source:** `awscc_proton_service_template`
* **New Data Source:** `awscc_proton_service_templates`
* **New Data Source:** `awscc_quicksight_vpc_connection`
* **New Data Source:** `awscc_secretsmanager_secret`
* **New Data Source:** `awscc_secretsmanager_secrets`
* **New Resource:** `awscc_apigatewayv2_integration_response`
* **New Resource:** `awscc_backupgateway_hypervisor`
* **New Resource:** `awscc_datasync_storage_system`
* **New Resource:** `awscc_ec2_verified_access_endpoint`
* **New Resource:** `awscc_ec2_verified_access_group`
* **New Resource:** `awscc_ec2_verified_access_instance`
* **New Resource:** `awscc_ec2_verified_access_trust_provider`
* **New Resource:** `awscc_osis_pipeline`
* **New Resource:** `awscc_proton_environment_template`
* **New Resource:** `awscc_proton_service_template`
* **New Resource:** `awscc_quicksight_vpc_connection`
* **New Resource:** `awscc_secretsmanager_secret`

## 0.51.0 (April 27, 2023)

FEATURES:

* **New Data Source:** `awscc_ec2_vpc_endpoint_service_permissions`
* **New Data Source:** `awscc_ec2_vpc_endpoint_service_permissions_plural`
* **New Data Source:** `awscc_frauddetector_list`
* **New Data Source:** `awscc_frauddetector_lists`
* **New Data Source:** `awscc_msk_cluster_policy`
* **New Data Source:** `awscc_msk_vpc_connection`
* **New Data Source:** `awscc_msk_vpc_connections`
* **New Data Source:** `awscc_ram_permission`
* **New Data Source:** `awscc_ram_permissions`
* **New Data Source:** `awscc_xray_sampling_rules`
* **New Resource:** `awscc_ec2_vpc_endpoint_service_permissions`
* **New Resource:** `awscc_frauddetector_list`
* **New Resource:** `awscc_msk_cluster_policy`
* **New Resource:** `awscc_msk_vpc_connection`
* **New Resource:** `awscc_ram_permission`

## 0.50.0 (April 13, 2023)

NOTES:

* provider: The `skip_medatadata_api_check` argument is being deprecated in favor of `skip_metadata_api_check` ([#908](https://github.com/hashicorp/terraform-provider-awscc/issues/908))

FEATURES:

* **New Data Source:** `awscc_appconfig_extension_association`
* **New Data Source:** `awscc_appconfig_extension_associations`
* **New Data Source:** `awscc_devopsguru_log_anomaly_detection_integration`
* **New Data Source:** `awscc_devopsguru_log_anomaly_detection_integrations`
* **New Data Source:** `awscc_iotwireless_wireless_device_import_task`
* **New Data Source:** `awscc_iotwireless_wireless_device_import_tasks`
* **New Data Source:** `awscc_neptune_db_cluster`
* **New Data Source:** `awscc_neptune_db_clusters`
* **New Data Source:** `awscc_quicksight_refresh_schedule`
* **New Data Source:** `awscc_ssmcontacts_plan`
* **New Data Source:** `awscc_ssmcontacts_rotation`
* **New Resource:** `awscc_appconfig_extension_association`
* **New Resource:** `awscc_devopsguru_log_anomaly_detection_integration`
* **New Resource:** `awscc_iotwireless_wireless_device_import_task`
* **New Resource:** `awscc_neptune_db_cluster`
* **New Resource:** `awscc_quicksight_refresh_schedule`
* **New Resource:** `awscc_ssmcontacts_plan`
* **New Resource:** `awscc_ssmcontacts_rotation`

## 0.49.0 (March 30, 2023)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_route`
* **New Data Source:** `awscc_backup_backup_plans`
* **New Data Source:** `awscc_backup_backup_selections`
* **New Data Source:** `awscc_backup_backup_vaults`
* **New Data Source:** `awscc_chatbot_microsoft_teams_channel_configuration`
* **New Data Source:** `awscc_comprehend_flywheel`
* **New Data Source:** `awscc_comprehend_flywheels`
* **New Data Source:** `awscc_devopsguru_resource_collections`
* **New Data Source:** `awscc_sagemaker_inference_experiment`
* **New Data Source:** `awscc_sagemaker_inference_experiments`
* **New Resource:** `awscc_apigatewayv2_route`
* **New Resource:** `awscc_chatbot_microsoft_teams_channel_configuration`
* **New Resource:** `awscc_comprehend_flywheel`
* **New Resource:** `awscc_sagemaker_inference_experiment`

## 0.48.0 (March  9, 2023)

FEATURES:

* **New Data Source:** `awscc_docdbelastic_cluster`
* **New Data Source:** `awscc_managedblockchain_accessor`
* **New Data Source:** `awscc_docdbelastic_clusters`
* **New Data Source:** `awscc_managedblockchain_accessors`
* **New Resource:** `awscc_docdbelastic_cluster`
* **New Resource:** `awscc_managedblockchain_accessor`

## 0.47.0 (February 22, 2023)

FEATURES:

* **New Data Source:** `awscc_apigateway_vpc_link`
* **New Data Source:** `awscc_apigateway_vpc_links`
* **New Data Source:** `awscc_ec2_local_gateway_route_table`
* **New Data Source:** `awscc_ec2_local_gateway_route_table_virtual_interface_group_association`
* **New Data Source:** `awscc_ec2_local_gateway_route_table_virtual_interface_group_associations`
* **New Data Source:** `awscc_ec2_local_gateway_route_tables`
* **New Data Source:** `awscc_ec2_vpc_endpoint_service`
* **New Data Source:** `awscc_ec2_vpc_endpoint_services`
* **New Data Source:** `awscc_ec2_vpn_connection_route`
* **New Data Source:** `awscc_ec2_vpn_connection_routes`
* **New Data Source:** `awscc_fms_resource_set`
* **New Data Source:** `awscc_internetmonitor_monitor`
* **New Data Source:** `awscc_internetmonitor_monitors`
* **New Data Source:** `awscc_networkmanager_transit_gateway_peering`
* **New Data Source:** `awscc_networkmanager_transit_gateway_peerings`
* **New Data Source:** `awscc_networkmanager_transit_gateway_route_table_attachment`
* **New Data Source:** `awscc_networkmanager_transit_gateway_route_table_attachments`
* **New Data Source:** `awscc_organizations_resource_policy`
* **New Data Source:** `awscc_systemsmanagersap_application`
* **New Data Source:** `awscc_systemsmanagersap_applications`
* **New Resource:** `awscc_apigateway_vpc_link`
* **New Resource:** `awscc_ec2_local_gateway_route_table`
* **New Resource:** `awscc_ec2_local_gateway_route_table_virtual_interface_group_association`
* **New Resource:** `awscc_ec2_vpc_endpoint_service`
* **New Resource:** `awscc_ec2_vpn_connection_route`
* **New Resource:** `awscc_fms_resource_set`
* **New Resource:** `awscc_internetmonitor_monitor`
* **New Resource:** `awscc_networkmanager_transit_gateway_peering`
* **New Resource:** `awscc_networkmanager_transit_gateway_route_table_attachment`
* **New Resource:** `awscc_organizations_resource_policy`
* **New Resource:** `awscc_systemsmanagersap_application`

## 0.46.0 (February  9, 2023)

FEATURES:

* **New Data Source:** `awscc_cloudtrail_channel`
* **New Data Source:** `awscc_cloudtrail_channels`
* **New Data Source:** `awscc_cloudtrail_resource_policy`
* **New Data Source:** `awscc_connect_approved_origin`
* **New Data Source:** `awscc_connect_integration_association`
* **New Data Source:** `awscc_connect_security_key`
* **New Data Source:** `awscc_ec2_ipam_pool_cidr`
* **New Data Source:** `awscc_ec2_ipam_resource_discoveries`
* **New Data Source:** `awscc_ec2_ipam_resource_discovery`
* **New Data Source:** `awscc_ec2_ipam_resource_discovery_association`
* **New Data Source:** `awscc_ec2_ipam_resource_discovery_associations`
* **New Data Source:** `awscc_omics_reference_store`
* **New Data Source:** `awscc_omics_reference_stores`
* **New Data Source:** `awscc_omics_run_group`
* **New Data Source:** `awscc_omics_run_groups`
* **New Data Source:** `awscc_omics_sequence_store`
* **New Data Source:** `awscc_omics_sequence_stores`
* **New Data Source:** `awscc_omics_workflow`
* **New Data Source:** `awscc_omics_workflows`
* **New Data Source:** `awscc_sagemaker_space`
* **New Data Source:** `awscc_sagemaker_spaces`
* **New Data Source:** `awscc_simspaceweaver_simulation`
* **New Data Source:** `awscc_simspaceweaver_simulations`
* **New Data Source:** `awscc_ssmcontacts_contacts`
* **New Resource:** `awscc_cloudtrail_channel`
* **New Resource:** `awscc_cloudtrail_resource_policy`
* **New Resource:** `awscc_connect_approved_origin`
* **New Resource:** `awscc_connect_integration_association`
* **New Resource:** `awscc_connect_security_key`
* **New Resource:** `awscc_ec2_ipam_pool_cidr`
* **New Resource:** `awscc_ec2_ipam_resource_discovery`
* **New Resource:** `awscc_ec2_ipam_resource_discovery_association`
* **New Resource:** `awscc_omics_reference_store`
* **New Resource:** `awscc_omics_run_group`
* **New Resource:** `awscc_omics_sequence_store`
* **New Resource:** `awscc_omics_workflow`
* **New Resource:** `awscc_sagemaker_space`
* **New Resource:** `awscc_simspaceweaver_simulation`

## 0.45.0 (January 19, 2023)

FEATURES:

* **New Data Source:** `awscc_kendraranking_execution_plan`
* **New Data Source:** `awscc_kendraranking_execution_plans`
* **New Resource:** `awscc_/kendraranking_execution_plan`

## 0.44.0 (January  5, 2023)

FEATURES:

* **New Data Source:** `awscc_directoryservice_simple_ad`
* **New Data Source:** `awscc_directoryservice_simple_ads`
* **New Data Source:** `awscc_elasticbeanstalk_configuration_template`
* **New Data Source:** `awscc_elasticbeanstalk_configuration_templates`
* **New Data Source:** `awscc_elasticloadbalancingv2_target_group`
* **New Data Source:** `awscc_elasticloadbalancingv2_target_groups`
* **New Data Source:** `awscc_gamelift_build`
* **New Data Source:** `awscc_gamelift_builds`
* **New Data Source:** `awscc_stepfunctions_state_machines`
* **New Resource:** `awscc_directoryservice_simple_ad`
* **New Resource:** `awscc_elasticbeanstalk_configuration_template`
* **New Resource:** `awscc_elasticloadbalancingv2_target_group`
* **New Resource:** `awscc_gamelift_build`

## [0.43.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.43.0) (December 15, 2022)

FEATURES:

* **New Data Source:** `awscc_grafana_workspace`
* **New Data Source:** `awscc_grafana_workspaces`
* **New Data Source:** `awscc_iottwinmaker_sync_job`
* **New Data Source:** `awscc_opensearchserverless_access_policies`
* **New Data Source:** `awscc_opensearchserverless_access_policy`
* **New Data Source:** `awscc_opensearchserverless_collection`
* **New Data Source:** `awscc_opensearchserverless_collections`
* **New Data Source:** `awscc_opensearchserverless_security_config`
* **New Data Source:** `awscc_opensearchserverless_security_configs`
* **New Data Source:** `awscc_opensearchserverless_security_policies`
* **New Data Source:** `awscc_opensearchserverless_security_policy`
* **New Data Source:** `awscc_opensearchserverless_vpc_endpoint`
* **New Data Source:** `awscc_opensearchserverless_vpc_endpoints`
* **New Resource:** `awscc_grafana_workspace`
* **New Resource:** `awscc_iottwinmaker_sync_job`
* **New Resource:** `awscc_opensearchserverless_access_policy`
* **New Resource:** `awscc_opensearchserverless_collection`
* **New Resource:** `awscc_opensearchserverless_security_config`
* **New Resource:** `awscc_opensearchserverless_security_policy`
* **New Resource:** `awscc_opensearchserverless_vpc_endpoint`

## [0.42.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.42.0) (December  8, 2022)

FEATURES:

* **New Data Source:** `awscc_apigateway_rest_api`
* **New Data Source:** `awscc_apigateway_rest_apis`
* **New Data Source:** `awscc_appflow_connector`
* **New Data Source:** `awscc_appflow_connectors`
* **New Data Source:** `awscc_ec2_network_performance_metric_subscription`
* **New Data Source:** `awscc_ec2_network_performance_metric_subscriptions`
* **New Data Source:** `awscc_pipes_pipe`
* **New Resource:** `awscc_apigateway_rest_api`
* **New Resource:** `awscc_appflow_connector`
* **New Resource:** `awscc_ec2_network_performance_metric_subscription`
* **New Resource:** `awscc_pipes_pipe`

## [0.41.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.41.0) (December  1, 2022)

FEATURES:

* **New Data Source:** `awscc_gamelift_location`
* **New Data Source:** `awscc_gamelift_locations`
* **New Data Source:** `awscc_oam_link`
* **New Data Source:** `awscc_oam_links`
* **New Data Source:** `awscc_oam_sink`
* **New Data Source:** `awscc_oam_sinks`
* **New Resource:** `awscc_gamelift_location`
* **New Resource:** `awscc_oam_link`
* **New Resource:** `awscc_oam_sink`

## [0.40.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.40.0) (November 23, 2022)

FEATURES:

* **New Data Source:** `awscc_apigateway_documentation_part`
* **New Data Source:** `awscc_apigatewayv2_api`
* **New Data Source:** `awscc_apigatewayv2_apis`
* **New Data Source:** `awscc_apigatewayv2_authorizer`
* **New Data Source:** `awscc_apigatewayv2_deployment`
* **New Data Source:** `awscc_apigatewayv2_model`
* **New Data Source:** `awscc_appstream_image_builder`
* **New Data Source:** `awscc_appstream_image_builders`
* **New Data Source:** `awscc_autoscaling_scaling_policies`
* **New Data Source:** `awscc_autoscaling_scaling_policy`
* **New Data Source:** `awscc_autoscaling_scheduled_action`
* **New Data Source:** `awscc_autoscaling_scheduled_actions`
* **New Data Source:** `awscc_cloudfront_continuous_deployment_policies`
* **New Data Source:** `awscc_cloudfront_continuous_deployment_policy`
* **New Data Source:** `awscc_cloudfront_monitoring_subscription`
* **New Data Source:** `awscc_codedeploy_deployment_config`
* **New Data Source:** `awscc_codedeploy_deployment_configs`
* **New Data Source:** `awscc_datapipeline_pipeline`
* **New Data Source:** `awscc_datapipeline_pipelines`
* **New Data Source:** `awscc_dynamodb_table`
* **New Data Source:** `awscc_dynamodb_tables`
* **New Data Source:** `awscc_ec2_eip`
* **New Data Source:** `awscc_ec2_eips`
* **New Data Source:** `awscc_ec2_volume`
* **New Data Source:** `awscc_ec2_volumes`
* **New Data Source:** `awscc_ec2_vpn_connection`
* **New Data Source:** `awscc_ec2_vpn_connections`
* **New Data Source:** `awscc_elasticache_subnet_group`
* **New Data Source:** `awscc_elasticache_subnet_groups`
* **New Data Source:** `awscc_elasticbeanstalk_application`
* **New Data Source:** `awscc_elasticbeanstalk_application_version`
* **New Data Source:** `awscc_elasticbeanstalk_application_versions`
* **New Data Source:** `awscc_elasticbeanstalk_applications`
* **New Data Source:** `awscc_elasticbeanstalk_environment`
* **New Data Source:** `awscc_elasticbeanstalk_environments`
* **New Data Source:** `awscc_emr_security_configuration`
* **New Data Source:** `awscc_emr_security_configurations`
* **New Data Source:** `awscc_iot_policies`
* **New Data Source:** `awscc_iot_policy`
* **New Data Source:** `awscc_logs_destination`
* **New Data Source:** `awscc_logs_destinations`
* **New Data Source:** `awscc_logs_log_stream`
* **New Data Source:** `awscc_logs_metric_filter`
* **New Data Source:** `awscc_logs_metric_filters`
* **New Data Source:** `awscc_rds_db_cluster`
* **New Data Source:** `awscc_rds_db_cluster_parameter_group`
* **New Data Source:** `awscc_rds_db_cluster_parameter_groups`
* **New Data Source:** `awscc_rds_db_clusters`
* **New Data Source:** `awscc_rds_db_instance`
* **New Data Source:** `awscc_rds_db_instances`
* **New Data Source:** `awscc_rds_option_group`
* **New Data Source:** `awscc_rds_option_groups`
* **New Data Source:** `awscc_redshift_cluster_parameter_group`
* **New Data Source:** `awscc_redshift_cluster_parameter_groups`
* **New Data Source:** `awscc_redshift_cluster_subnet_group`
* **New Data Source:** `awscc_redshift_cluster_subnet_groups`
* **New Resource:** `awscc_apigateway_documentation_part`
* **New Resource:** `awscc_apigatewayv2_api`
* **New Resource:** `awscc_apigatewayv2_authorizer`
* **New Resource:** `awscc_apigatewayv2_deployment`
* **New Resource:** `awscc_apigatewayv2_model`
* **New Resource:** `awscc_appstream_image_builder`
* **New Resource:** `awscc_autoscaling_scaling_policy`
* **New Resource:** `awscc_autoscaling_scheduled_action`
* **New Resource:** `awscc_cloudfront_continuous_deployment_policy`
* **New Resource:** `awscc_cloudfront_monitoring_subscription`
* **New Resource:** `awscc_codedeploy_deployment_config`
* **New Resource:** `awscc_datapipeline_pipeline`
* **New Resource:** `awscc_dynamodb_table`
* **New Resource:** `awscc_ec2_eip`
* **New Resource:** `awscc_ec2_volume`
* **New Resource:** `awscc_ec2_vpn_connection`
* **New Resource:** `awscc_elasticache_subnet_group`
* **New Resource:** `awscc_elasticbeanstalk_application`
* **New Resource:** `awscc_elasticbeanstalk_application_version`
* **New Resource:** `awscc_emr_security_configuration`
* **New Resource:** `awscc_iot_policy`
* **New Resource:** `awscc_logs_destination`
* **New Resource:** `awscc_logs_log_stream`
* **New Resource:** `awscc_logs_metric_filter`
* **New Resource:** `awscc_rds_db_cluster`
* **New Resource:** `awscc_rds_db_cluster_parameter_group`
* **New Resource:** `awscc_rds_db_instance`
* **New Resource:** `awscc_rds_option_group`
* **New Resource:** `awscc_redshift_cluster_parameter_group`
* **New Resource:** `awscc_redshift_cluster_subnet_group`

## [0.39.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.39.0) (November 17, 2022)

FEATURES:

* **New Data Source:** `awscc_organizations_organizational_unit`
* **New Data Source:** `awscc_ssm_resource_policies`
* **New Data Source:** `awscc_ssm_resource_policy`
* **New Resource:** `awscc_organizations_organizational_unit`
* **New Resource:** `awscc_ssm_resource_policy`

## [0.38.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.38.0) (November 10, 2022)

FEATURES:

* **New Data Source:** `awscc_organizations_account`
* **New Data Source:** `awscc_organizations_policy`
* **New Data Source:** `awscc_resourceexplorer2_default_view_association`
* **New Data Source:** `awscc_resourceexplorer2_index`
* **New Data Source:** `awscc_resourceexplorer2_indices`
* **New Data Source:** `awscc_resourceexplorer2_view`
* **New Data Source:** `awscc_resourceexplorer2_views`
* **New Data Source:** `awscc_scheduler_schedule_group`
* **New Data Source:** `awscc_scheduler_schedule_groups`
* **New Data Source:** `awscc_ses_vdm_attributes`
* **New Data Source:** `awscc_xray_resource_policies`
* **New Data Source:** `awscc_xray_resource_policy`
* **New Resource:** `awscc_organizations_account`
* **New Resource:** `awscc_organizations_policy`
* **New Resource:** `awscc_resourceexplorer2_default_view_association`
* **New Resource:** `awscc_resourceexplorer2_index`
* **New Resource:** `awscc_resourceexplorer2_view`
* **New Resource:** `awscc_scheduler_schedule_group`
* **New Resource:** `awscc_ses_vdm_attributes`
* **New Resource:** `awscc_xray_resource_policy`

## [0.37.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.37.0) (November  3, 2022)

FEATURES:

* **New Data Source:** `awscc_apprunner_vpc_ingress_connection`
* **New Data Source:** `awscc_apprunner_vpc_ingress_connections`
* **New Data Source:** `awscc_supportapp_slack_workspace_configuration`
* **New Data Source:** `awscc_supportapp_slack_workspace_configurations`
* **New Resource:** `awscc_apprunner_vpc_ingress_connection`
* **New Resource:** `awscc_supportapp_slack_workspace_configuration`

## [0.36.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.36.0) (October 27, 2022)

BUG FIXES:

* resource/awscc_networkmanager_core_network: Fix `Invalid JSON string` error on resource Create ([#708](https://github.com/hashicorp/terraform-provider-awscc/issues/708))

FEATURES:

* **New Data Source:** `awscc_fsx_data_repository_association`
* **New Data Source:** `awscc_fsx_data_repository_associations`
* **New Resource:** `awscc_fsx_data_repository_association`

## [0.35.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.35.0) (October 20, 2022)

FEATURES:

* **New Data Source:** `awscc_refactorspaces_application`
* **New Resource:** `awscc_refactorspaces_application`

## [0.34.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.34.0) (October 13, 2022)

FEATURES:

* **New Data Source:** `awscc_greengrassv2_deployment`
* **New Data Source:** `awscc_greengrassv2_deployments`
* **New Data Source:** `awscc_transfer_agreement`
* **New Data Source:** `awscc_transfer_certificate`
* **New Data Source:** `awscc_transfer_certificates`
* **New Data Source:** `awscc_transfer_connector`
* **New Data Source:** `awscc_transfer_connectors`
* **New Data Source:** `awscc_transfer_profile`
* **New Data Source:** `awscc_transfer_profiles`
* **New Resource:** `awscc_greengrassv2_deployment`
* **New Resource:** `awscc_transfer_agreement`
* **New Resource:** `awscc_transfer_certificate`
* **New Resource:** `awscc_transfer_connector`
* **New Resource:** `awscc_transfer_profile`

## [0.33.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.33.0) (September 29, 2022)

NOTES:

* Optional attributes without a default value specified in the resource's CloudFormation schema are now handled as _Computed_, indicating that if no value has been configured then Terraform will not perform drift detection on the attribute ([#667](https://github.com/hashicorp/terraform-provider-awscc/issues/667))

FEATURES:

* **New Data Source:** `awscc_identitystore_group`
* **New Data Source:** `awscc_identitystore_group_membership`
* **New Data Source:** `awscc_iotfleetwise_campaign`
* **New Data Source:** `awscc_iotfleetwise_campaigns`
* **New Data Source:** `awscc_iotfleetwise_fleet`
* **New Data Source:** `awscc_iotfleetwise_fleets`
* **New Data Source:** `awscc_iotfleetwise_model_manifest`
* **New Data Source:** `awscc_iotfleetwise_model_manifests`
* **New Data Source:** `awscc_iotfleetwise_signal_catalog`
* **New Data Source:** `awscc_iotfleetwise_signal_catalogs`
* **New Data Source:** `awscc_iotfleetwise_vehicle`
* **New Data Source:** `awscc_iotfleetwise_vehicles`
* **New Data Source:** `awscc_m2_application`
* **New Data Source:** `awscc_m2_applications`
* **New Resource:** `awscc_identitystore_group`
* **New Resource:** `awscc_identitystore_group_membership`
* **New Resource:** `awscc_iotfleetwise_campaign`
* **New Resource:** `awscc_iotfleetwise_fleet`
* **New Resource:** `awscc_iotfleetwise_model_manifest`
* **New Resource:** `awscc_iotfleetwise_signal_catalog`
* **New Resource:** `awscc_iotfleetwise_vehicle`
* **New Resource:** `awscc_m2_application`

## [0.32.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.32.0) (September  8, 2022)

FEATURES:

* **New Data Source:** `awscc_cloudfront_origin_access_control`
* **New Data Source:** `awscc_cloudfront_origin_access_controls`
* **New Data Source:** `awscc_m2_environment`
* **New Data Source:** `awscc_m2_environments`
* **New Resource:** `awscc_cloudfront_origin_access_control`
* **New Resource:** `awscc_m2_environment`

## [0.31.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.31.0) (September  1, 2022)

FEATURES:

* **New Data Source:** `awscc_connect_instance_storage_config`
* **New Data Source:** `awscc_controltower_enabled_control`
* **New Data Source:** `awscc_macie_allow_list`
* **New Data Source:** `awscc_supportapp_account_alias`
* **New Data Source:** `awscc_supportapp_account_aliases`
* **New Data Source:** `awscc_supportapp_slack_channel_configuration`
* **New Data Source:** `awscc_supportapp_slack_channel_configurations`
* **New Resource:** `awscc_connect_instance_storage_config`
* **New Resource:** `awscc_controltower_enabled_control`
* **New Resource:** `awscc_macie_allow_list`
* **New Resource:** `awscc_supportapp_account_alias`
* **New Resource:** `awscc_supportapp_slack_channel_configuration`
* provider: Support `me-central-1` as a valid AWS Region

## [0.30.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.30.0) (August 18, 2022)

FEATURES:

* **New Data Source:** `awscc_msk_serverless_cluster`
* **New Data Source:** `awscc_msk_serverless_clusters`
* **New Resource:** `awscc_msk_serverless_cluster`

## [0.29.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.29.0) (August  4, 2022)

BUG FIXES:

* Documentation: Nested attributes are now correctly grouped in "optional", "required" and "read-only" ([#580](https://github.com/hashicorp/terraform-provider-awscc/issues/580))

## [0.28.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.28.0) (July 21, 2022)

FEATURES:

* **New Data Source:** `awscc_evidently_segment`
* **New Data Source:** `awscc_redshiftserverless_workgroup`
* **New Data Source:** `awscc_redshiftserverless_workgroups`
* **New Data Source:** `awscc_rolesanywhere_crl`
* **New Data Source:** `awscc_rolesanywhere_crls`
* **New Resource:** `awscc_evidently_segment`
* **New Resource:** `awscc_redshiftserverless_workgroup`
* **New Resource:** `awscc_rolesanywhere_crl`

## [0.27.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.27.0) (July  7, 2022)

FEATURES:

* **New Data Source:** `awscc_datasync_location_fsx_ontap`
* **New Data Source:** `awscc_datasync_location_fsx_ontaps`
* **New Data Source:** `awscc_rolesanywhere_profile`
* **New Data Source:** `awscc_rolesanywhere_profiles`
* **New Data Source:** `awscc_rolesanywhere_trust_anchor`
* **New Resource:** `awscc_datasync_location_fsx_ontap`
* **New Resource:** `awscc_rolesanywhere_profile`
* **New Resource:** `awscc_rolesanywhere_trust_anchor`

## [0.26.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.26.0) (June 30, 2022)

BREAKING CHANGES:

* data-source/awscc_rds_db_cluster_parameter_group: Temporarily removed
* data-source/awscc_rds_db_cluster_parameter_groups: Temporarily removed
* resource/awscc_rds_db_cluster_parameter_group: Temporarily removed

FEATURES:

* **New Data Source:** `awscc_appstream_directory_config`
* **New Data Source:** `awscc_appstream_directory_configs`
* **New Data Source:** `awscc_cloudtrail_event_data_store`
* **New Data Source:** `awscc_cloudtrail_event_data_stores`
* **New Data Source:** `awscc_ec2_capacity_reservation`
* **New Data Source:** `awscc_ec2_capacity_reservations`
* **New Data Source:** `awscc_lakeformation_data_cells_filter`
* **New Data Source:** `awscc_lakeformation_data_cells_filters`
* **New Data Source:** `awscc_lakeformation_principal_permissions`
* **New Data Source:** `awscc_lakeformation_tag`
* **New Data Source:** `awscc_lakeformation_tag_association`
* **New Data Source:** `awscc_lakeformation_tags`
* **New Data Source:** `awscc_redshiftserverless_namespaces`
* **New Data Source:** `awscc_ses_dedicated_ip_pool`
* **New Data Source:** `awscc_ses_dedicated_ip_pools`
* **New Data Source:** `awscc_ses_email_identities`
* **New Data Source:** `awscc_ses_email_identity`
* **New Resource:** `awscc_appstream_directory_config`
* **New Resource:** `awscc_cloudtrail_event_data_store`
* **New Resource:** `awscc_ec2_capacity_reservation`
* **New Resource:** `awscc_lakeformation_data_cells_filter`
* **New Resource:** `awscc_lakeformation_principal_permissions`
* **New Resource:** `awscc_lakeformation_tag`
* **New Resource:** `awscc_lakeformation_tag_association`
* **New Resource:** `awscc_ses_dedicated_ip_pool`
* **New Resource:** `awscc_ses_email_identity`

## [0.25.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.25.0) (June 23, 2022)

FEATURES:

* **New Data Source:** `awscc_apigatewayv2_vpc_link`
* **New Data Source:** `awscc_apigatewayv2_vpc_links`
* **New Data Source:** `awscc_connect_task_template`
* **New Data Source:** `awscc_connectcampaigns_campaign`
* **New Data Source:** `awscc_connectcampaigns_campaigns`
* **New Data Source:** `awscc_ec2_customer_gateway`
* **New Data Source:** `awscc_ec2_customer_gateways`
* **New Data Source:** `awscc_ec2_nat_gateway`
* **New Data Source:** `awscc_ec2_nat_gateways`
* **New Data Source:** `awscc_ec2_vpn_gateway`
* **New Data Source:** `awscc_ec2_vpn_gateways`
* **New Data Source:** `awscc_iot_ca_certificate`
* **New Data Source:** `awscc_iot_ca_certificates`
* **New Data Source:** `awscc_rds_db_cluster_parameter_group`
* **New Data Source:** `awscc_rds_db_cluster_parameter_groups`
* **New Data Source:** `awscc_rds_db_parameter_group`
* **New Data Source:** `awscc_rds_db_parameter_groups`
* **New Data Source:** `awscc_rds_db_subnet_group`
* **New Data Source:** `awscc_rds_db_subnet_groups`
* **New Data Source:** `awscc_rds_event_subscription`
* **New Data Source:** `awscc_rds_event_subscriptions`
* **New Data Source:** `awscc_redshiftserverless_namespace`
* **New Data Source:** `awscc_route53_cidr_collection`
* **New Data Source:** `awscc_route53_cidr_collections`
* **New Resource:** `awscc_apigatewayv2_vpc_link`
* **New Resource:** `awscc_connect_task_template`
* **New Resource:** `awscc_connectcampaigns_campaign`
* **New Resource:** `awscc_ec2_customer_gateway`
* **New Resource:** `awscc_ec2_nat_gateway`
* **New Resource:** `awscc_ec2_vpn_gateway`
* **New Resource:** `awscc_iot_ca_certificate`
* **New Resource:** `awscc_rds_db_cluster_parameter_group`
* **New Resource:** `awscc_rds_db_parameter_group`
* **New Resource:** `awscc_rds_db_subnet_group`
* **New Resource:** `awscc_rds_event_subscription`
* **New Resource:** `awscc_redshiftserverless_namespace`
* **New Resource:** `awscc_route53_cidr_collection`

BUG FIXES:

* resource/awscc_networkmanager_core_network: Fix `Model validation failed` error ([#537](https://github.com/hashicorp/terraform-provider-awscc/issues/537))

## [0.24.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.24.0) (June  2, 2022)

FEATURES:

* **New Data Source:** `awscc_emrserverless_applications`
* **New Data Source:** `awscc_kinesisanalyticsv2_application`
* **New Data Source:** `awscc_kinesisanalyticsv2_applications`
* **New Resource:** `awscc_kinesisanalyticsv2_application`

## [0.23.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.23.0) (May 26, 2022)

FEATURES:

* **New Data Source:** `awscc_ec2_placement_group`
* **New Data Source:** `awscc_ec2_placement_groups`
* **New Data Source:** `awscc_ec2_vpc_peering_connection`
* **New Data Source:** `awscc_ec2_vpc_peering_connections`
* **New Data Source:** `awscc_emrserverless_application`
* **New Data Source:** `awscc_iotwireless_network_analyzer_configuration`
* **New Data Source:** `awscc_iotwireless_network_analyzer_configurations`
* **New Resource:** `awscc_ec2_placement_group`
* **New Resource:** `awscc_ec2_vpc_peering_connection`
* **New Resource:** `awscc_emrserverless_application`
* **New Resource:** `awscc_iotwireless_network_analyzer_configuration`

## [0.22.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.22.0) (May 20, 2022)

FEATURES:

* **New Data Source:** `awscc_sagemaker_model_package`
* **New Data Source:** `awscc_sagemaker_model_packages`
* **New Resource:** `awscc_sagemaker_model_package`

BUG FIXES:

* Prevent infinite loop if waiting for any asynchronous operation to complete returns an AWS API error ([#510](https://github.com/hashicorp/terraform-provider-awscc/issues/510))

## [0.21.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.21.0) (May 12, 2022)

FEATURES:

* **New Data Source:** `awscc_iot_role_alias`
* **New Data Source:** `awscc_iot_role_aliases`
* **New Data Source:** `awscc_macie_sessions`
* **New Data Source:** `awscc_networkmanager_connect_attachment`
* **New Data Source:** `awscc_networkmanager_connect_attachments`
* **New Data Source:** `awscc_networkmanager_connect_peer`
* **New Data Source:** `awscc_networkmanager_connect_peers`
* **New Data Source:** `awscc_networkmanager_core_network`
* **New Data Source:** `awscc_networkmanager_core_networks`
* **New Data Source:** `awscc_networkmanager_site_to_site_vpn_attachment`
* **New Data Source:** `awscc_networkmanager_site_to_site_vpn_attachments`
* **New Data Source:** `awscc_networkmanager_vpc_attachment`
* **New Data Source:** `awscc_networkmanager_vpc_attachments`
* **New Resource:** `awscc_iot_role_alias`
* **New Resource:** `awscc_networkmanager_connect_attachment`
* **New Resource:** `awscc_networkmanager_connect_peer`
* **New Resource:** `awscc_networkmanager_core_network`
* **New Resource:** `awscc_networkmanager_site_to_site_vpn_attachment`
* **New Resource:** `awscc_networkmanager_vpc_attachment`

## [0.20.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.20.0) (May  5, 2022)

FEATURES:

* **New Data Source:** `awscc_ec2_transit_gateway_attachment`
* **New Data Source:** `awscc_ec2_transit_gateway_attachments`
* **New Data Source:** `awscc_voiceid_domain`
* **New Data Source:** `awscc_voiceid_domains`
* **New Resource:** `awscc_ec2_transit_gateway_attachment`
* **New Resource:** `awscc_voiceid_domain`
* Adds support for assuming IAM role with web identity.

BUG FIXES:

* Provider parameter `skip_medatadata_api_check = false` now correctly overrides environment variable `AWS_EC2_METADATA_DISABLED`

## [0.19.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.19.0) (April 21, 2022)

FEATURES:

* **New Data Source:** `awscc_connect_phone_number`
* **New Data Source:** `awscc_iottwinmaker_scene`
* **New Data Source:** `awscc_iottwinmaker_workspace`
* **New Data Source:** `awscc_iottwinmaker_workspaces`
* **New Resource:** `awscc_connect_phone_number`
* **New Resource:** `awscc_iottwinmaker_scene`
* **New Resource:** `awscc_iottwinmaker_workspace`

## [0.18.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.18.0) (April 14, 2022)

FEATURES:

* **New Data Source:** `awscc_apprunner_observability_configuration`
* **New Data Source:** `awscc_apprunner_observability_configurations`
* **New Data Source:** `awscc_ssm_documents`
* **New Resource:** `awscc_apprunner_observability_configuration`

## [0.17.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.17.0) (April  7, 2022)

FEATURES:

* **New Data Source:** `awscc_datasync_location_fsx_open_zfs`
* **New Data Source:** `awscc_datasync_location_fsx_open_zfs_plural`
* **New Data Source:** `awscc_events_endpoint`
* **New Data Source:** `awscc_events_endpoints`
* **New Data Source:** `awscc_lambda_url`
* **New Resource:** `awscc_datasync_location_fsx_open_zfs`
* **New Resource:** `awscc_events_endpoint`
* **New Resource:** `awscc_lambda_url`

## [0.16.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.16.0) (March 24, 2022)

FEATURES:

* **New Data Source:** `awscc_iotevents_alarm_model`
* **New Data Source:** `awscc_iotevents_alarm_models`
* **New Resource:** `awscc_iotevents_alarm_model`

## [0.15.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.15.0) (March 17, 2022)

FEATURES:

* **New Data Source:** `awscc_billingconductor_billing_group`
* **New Data Source:** `awscc_billingconductor_custom_line_item`
* **New Data Source:** `awscc_billingconductor_pricing_plan`
* **New Data Source:** `awscc_billingconductor_pricing_rule`
* **New Data Source:** `awscc_inspector_assessment_target`
* **New Data Source:** `awscc_inspector_assessment_targets`
* **New Data Source:** `awscc_inspector_assessment_template`
* **New Data Source:** `awscc_inspector_assessment_templates`
* **New Data Source:** `awscc_inspector_resource_group`
* **New Resource:** `awscc_billingconductor_billing_group`
* **New Resource:** `awscc_billingconductor_custom_line_item`
* **New Resource:** `awscc_billingconductor_pricing_plan`
* **New Resource:** `awscc_billingconductor_pricing_rule`
* **New Resource:** `awscc_inspector_assessment_target`
* **New Resource:** `awscc_inspector_assessment_template`
* **New Resource:** `awscc_inspector_resource_group`

## [0.14.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.14.0) (March 11, 2022)

FEATURES:

* **New Data Source:** `awscc_eks_identity_provider_config`
* **New Data Source:** `awscc_msk_batch_scram_secret`
* **New Data Source:** `awscc_msk_cluster`
* **New Data Source:** `awscc_msk_clusters`
* **New Data Source:** `awscc_msk_configuration`
* **New Data Source:** `awscc_msk_configurations`
* **New Data Source:** `awscc_personalize_dataset`
* **New Data Source:** `awscc_personalize_dataset_group`
* **New Data Source:** `awscc_personalize_dataset_groups`
* **New Data Source:** `awscc_personalize_datasets`
* **New Data Source:** `awscc_personalize_schema`
* **New Data Source:** `awscc_personalize_schemas`
* **New Data Source:** `awscc_personalize_solution`
* **New Data Source:** `awscc_personalize_solutions`
* **New Resource:** `awscc_eks_identity_provider_config`
* **New Resource:** `awscc_msk_batch_scram_secret`
* **New Resource:** `awscc_msk_cluster`
* **New Resource:** `awscc_msk_configuration`
* **New Resource:** `awscc_personalize_dataset`
* **New Resource:** `awscc_personalize_dataset_group`
* **New Resource:** `awscc_personalize_schema`
* **New Resource:** `awscc_personalize_solution`

## [0.13.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.13.0) (February 24, 2022)

FEATURES:

* **New Data Source:** `awscc_datasync_location_fsx_lustre`
* **New Data Source:** `awscc_datasync_location_fsx_lustres`
* **New Resource:** `awscc_datasync_location_fsx_lustre`
* Support property `pattern` validation ([#88](https://github.com/hashicorp/terraform-provider-awscc/issues/88))

## [0.12.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.12.0) (February 17, 2022)

BREAKING CHANGES:

* data-source/awscc_cloudfront_distribution: `distribution_config.cnam_es` attribute renamed to `distribution_config.cnames`
* resource/awscc_cloudfront_distribution: `distribution_config.cnam_es` attribute renamed to `distribution_config.cnames`

FEATURES:

* **New Data Source:** `awscc_amplify_apps`
* **New Data Source:** `awscc_apprunner_vpc_connector`
* **New Data Source:** `awscc_apprunner_vpc_connectors`
* **New Data Source:** `awscc_batch_compute_environment`
* **New Data Source:** `awscc_batch_compute_environments`
* **New Data Source:** `awscc_batch_job_queue`
* **New Data Source:** `awscc_batch_job_queues`
* **New Data Source:** `awscc_cloudformation_hook_default_version`
* **New Data Source:** `awscc_cloudformation_hook_type_config`
* **New Data Source:** `awscc_cloudformation_hook_version`
* **New Data Source:** `awscc_ecr_pull_through_cache_rule`
* **New Data Source:** `awscc_ecr_pull_through_cache_rules`
* **New Data Source:** `awscc_eks_nodegroup`
* **New Data Source:** `awscc_frauddetector_event_types`
* **New Data Source:** `awscc_gamelift_game_server_groups`
* **New Data Source:** `awscc_robomaker_robot_application`
* **New Data Source:** `awscc_robomaker_robot_applications`
* **New Data Source:** `awscc_ses_configuration_set_event_destination`
* **New Data Source:** `awscc_ses_template`
* **New Data Source:** `awscc_ses_templates`
* **New Data Source:** `awscc_sqs_queue`
* **New Data Source:** `awscc_sqs_queues`
* **New Resource:** `awscc_apprunner_vpc_connector`
* **New Resource:** `awscc_batch_compute_environment`
* **New Resource:** `awscc_batch_job_queue`
* **New Resource:** `awscc_cloudformation_hook_default_version`
* **New Resource:** `awscc_cloudformation_hook_type_config`
* **New Resource:** `awscc_cloudformation_hook_version`
* **New Resource:** `awscc_ecr_pull_through_cache_rule`
* **New Resource:** `awscc_eks_nodegroup`
* **New Resource:** `awscc_robomaker_robot_application`
* **New Resource:** `awscc_ses_configuration_set_event_destination`
* **New Resource:** `awscc_ses_template`
* **New Resource:** `awscc_sqs_queue`

## [0.11.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.11.0) (January 27, 2022)

BREAKING CHANGES:

* data-source/awscc_frauddetector_event_types: Temporarily removed

FEATURES:

* **New Data Source:** `awscc_appintegrations_data_integration`
* **New Data Source:** `awscc_appintegrations_data_integrations`
* **New Data Source:** `awscc_athena_data_catalogs`
* **New Data Source:** `awscc_cloudformation_module_default_versions`
* **New Data Source:** `awscc_iotcoredeviceadvisor_suite_definitions`
* **New Data Source:** `awscc_forecast_dataset`
* **New Data Source:** `awscc_forecast_datasets`
* **New Data Source:** `awscc_kafkaconnect_connector`
* **New Data Source:** `awscc_kafkaconnect_connectors`
* **New Data Source:** `awscc_lightsail_certificate`
* **New Data Source:** `awscc_lightsail_certificates`
* **New Data Source:** `awscc_lightsail_container`
* **New Data Source:** `awscc_lightsail_containers`
* **New Data Source:** `awscc_lightsail_distribution`
* **New Data Source:** `awscc_lightsail_distributions`
* **New Data Source:** `awscc_rekognition_collection`
* **New Data Source:** `awscc_rekognition_collections`
* **New Data Source:** `awscc_route53_dnssecs`
* **New Data Source:** `awscc_route53_key_signing_keys`
* **New Data Source:** `awscc_route53recoveryreadiness_readiness_checks`
* **New Data Source:** `awscc_servicecatalogappregistry_applications`
* **New Data Source:** `awscc_servicecatalogappregistry_attribute_groups`
* **New Resource:** `awscc_appintegrations_data_integration`
* **New Resource:** `awscc_forecast_dataset`
* **New Resource:** `awscc_kafkaconnect_connector`
* **New Resource:** `awscc_lightsail_certificate`
* **New Resource:** `awscc_lightsail_container`
* **New Resource:** `awscc_lightsail_distribution`
* **New Resource:** `awscc_rekognition_collection`

BUG FIXES:

* Prevent errors like `planned value ... for a non-computed attribute` for list arguments during `terraform plan` ([#368](https://github.com/hashicorp/terraform-provider-awscc/issues/368))

## [0.10.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.10.0) (January 13, 2022)

FEATURES:

* **New Data Source:** `awscc_appstream_application_entitlement_association`
* **New Data Source:** `awscc_appstream_entitlement`
* **New Data Source:** `awscc_ec2_host`
* **New Data Source:** `awscc_ec2_hosts`
* **New Data Source:** `awscc_ec2_network_insights_access_scope`
* **New Data Source:** `awscc_ec2_network_insights_access_scope_analyses`
* **New Data Source:** `awscc_ec2_network_insights_access_scope_analysis`
* **New Data Source:** `awscc_ec2_network_insights_access_scopes`
* **New Data Source:** `awscc_forecast_dataset_group`
* **New Data Source:** `awscc_forecast_dataset_groups`
* **New Data Source:** `awscc_inspectorv2_filter`
* **New Data Source:** `awscc_inspectorv2_filters`
* **New Data Source:** `awscc_kinesisvideo_signaling_channel`
* **New Data Source:** `awscc_kinesisvideo_stream`
* **New Data Source:** `awscc_lightsail_alarm`
* **New Data Source:** `awscc_lightsail_alarms`
* **New Data Source:** `awscc_lightsail_bucket`
* **New Data Source:** `awscc_lightsail_buckets`
* **New Data Source:** `awscc_lightsail_load_balancer`
* **New Data Source:** `awscc_lightsail_load_balancer_tls_certificate`
* **New Data Source:** `awscc_lightsail_load_balancers`
* **New Data Source:** `awscc_route53resolver_resolver_rule_association`
* **New Data Source:** `awscc_route53resolver_resolver_rule_associations`
* **New Resource:** `awscc_appstream_application_entitlement_association`
* **New Resource:** `awscc_appstream_entitlement`
* **New Resource:** `awscc_ec2_host`
* **New Resource:** `awscc_ec2_network_insights_access_scope`
* **New Resource:** `awscc_ec2_network_insights_access_scope_analysis`
* **New Resource:** `awscc_forecast_dataset_group`
* **New Resource:** `awscc_inspectorv2_filter`
* **New Resource:** `awscc_kinesisvideo_signaling_channel`
* **New Resource:** `awscc_kinesisvideo_stream`
* **New Resource:** `awscc_lightsail_alarm`
* **New Resource:** `awscc_lightsail_bucket`
* **New Resource:** `awscc_lightsail_load_balancer`
* **New Resource:** `awscc_lightsail_load_balancer_tls_certificate`
* **New Resource:** `awscc_route53resolver_resolver_rule_association`

BUG FIXES:

* Prevent errors like `Unable to set Terraform State Unknown values from Cloud Control API Properties.` during `terraform apply` ([#331](https://github.com/hashicorp/terraform-provider-awscc/issues/331))

## [0.9.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.9.0) (December 16, 2021)

FEATURES:

* **New Data Source:** `awscc_apigateway_deployment`
* **New Data Source:** `awscc_appsync_domain_name`
* **New Data Source:** `awscc_appsync_domain_name_api_association`
* **New Data Source:** `awscc_lex_bot`
* **New Data Source:** `awscc_lex_bot_alias`
* **New Data Source:** `awscc_lex_bot_version`
* **New Data Source:** `awscc_lex_bots`
* **New Data Source:** `awscc_lex_resource_policy`
* **New Resource:** `awscc_apigateway_deployment`
* **New Resource:** `awscc_appsync_domain_name`
* **New Resource:** `awscc_appsync_domain_name_api_association`
* **New Resource:** `awscc_lex_bot`
* **New Resource:** `awscc_lex_bot_alias`
* **New Resource:** `awscc_lex_bot_version`
* **New Resource:** `awscc_lex_resource_policy`

BUG FIXES:

* provider: Ensure `darwin/arm64` platform is included in releases
* Prevent `terraform plan` showing that a resource must be replaced immediately after creation ([#306](https://github.com/hashicorp/terraform-provider-awscc/issues/306))
* Prevent errors like `An unexpected error was encountered trying to read an attribute from the state.` during resource read ([#306](https://github.com/hashicorp/terraform-provider-awscc/issues/306))

## [0.8.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.8.0) (December  3, 2021)

FEATURES:

* **New Data Source:** `awscc_chatbot_slack_channel_configuration`
* **New Data Source:** `awscc_chatbot_slack_channel_configurations`
* **New Data Source:** `awscc_connect_contact_flow`
* **New Data Source:** `awscc_connect_contact_flow_module`
* **New Data Source:** `awscc_ec2_ipam`
* **New Data Source:** `awscc_ec2_ipam_allocation`
* **New Data Source:** `awscc_ec2_ipam_pool`
* **New Data Source:** `awscc_ec2_ipam_pools`
* **New Data Source:** `awscc_ec2_ipam_scope`
* **New Data Source:** `awscc_ec2_ipam_scopes`
* **New Data Source:** `awscc_ec2_ipams`
* **New Data Source:** `awscc_ec2_vpc_endpoint`
* **New Data Source:** `awscc_ec2_vpc_endpoints`
* **New Data Source:** `awscc_evidently_experiment`
* **New Data Source:** `awscc_evidently_feature`
* **New Data Source:** `awscc_evidently_launch`
* **New Data Source:** `awscc_evidently_project`
* **New Data Source:** `awscc_refactorspaces_environment`
* **New Data Source:** `awscc_refactorspaces_environments`
* **New Data Source:** `awscc_refactorspaces_route`
* **New Data Source:** `awscc_refactorspaces_service`
* **New Data Source:** `awscc_resiliencehub_app`
* **New Data Source:** `awscc_resiliencehub_apps`
* **New Data Source:** `awscc_resiliencehub_resiliency_policies`
* **New Data Source:** `awscc_resiliencehub_resiliency_policy`
* **New Data Source:** `awscc_rum_app_monitor`
* **New Data Source:** `awscc_rum_app_monitors`
* **New Data Source:** `awscc_timestream_scheduled_queries`
* **New Data Source:** `awscc_timestream_scheduled_query`
* **New Data Source:** `awscc_transfer_workflow`
* **New Data Source:** `awscc_transfer_workflows`
* **New Resource:** `awscc_chatbot_slack_channel_configuration`
* **New Resource:** `awscc_connect_contact_flow`
* **New Resource:** `awscc_connect_contact_flow_module`
* **New Resource:** `awscc_ec2_ipam`
* **New Resource:** `awscc_ec2_ipam_allocation`
* **New Resource:** `awscc_ec2_ipam_pool`
* **New Resource:** `awscc_ec2_ipam_scope`
* **New Resource:** `awscc_ec2_vpc_endpoint`
* **New Resource:** `awscc_evidently_experiment`
* **New Resource:** `awscc_evidently_feature`
* **New Resource:** `awscc_evidently_launch`
* **New Resource:** `awscc_evidently_project`
* **New Resource:** `awscc_refactorspaces_environment`
* **New Resource:** `awscc_refactorspaces_route`
* **New Resource:** `awscc_refactorspaces_service`
* **New Resource:** `awscc_resiliencehub_app`
* **New Resource:** `awscc_resiliencehub_resiliency_policy`
* **New Resource:** `awscc_rum_app_monitor`
* **New Resource:** `awscc_timestream_scheduled_query`
* **New Resource:** `awscc_transfer_workflow`

## [0.7.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.7.0) (November 18, 2021)

FEATURES:

* **New Data Source:** `awscc_appstream_app_block`
* **New Data Source:** `awscc_appstream_application`
* **New Data Source:** `awscc_appstream_application_fleet_association`
* **New Data Source:** `awscc_databrew_ruleset`
* **New Data Source:** `awscc_databrew_rulesets`
* **New Resource:** `awscc_appstream_app_block`
* **New Resource:** `awscc_appstream_application`
* **New Resource:** `awscc_appstream_application_fleet_association`
* **New Resource:** `awscc_databrew_ruleset`

## [0.6.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.6.0) (November 11, 2021)

FEATURES:

* **New Data Source:** `awscc_batch_scheduling_policies`
* **New Data Source:** `awscc_batch_scheduling_policy`
* **New Data Source:** `awscc_datasync_location_hdfs`
* **New Data Source:** `awscc_datasync_location_hdfs_plural`
* **New Data Source:** `awscc_iotwireless_fuota_task`
* **New Data Source:** `awscc_iotwireless_fuota_tasks`
* **New Data Source:** `awscc_iotwireless_multicast_group`
* **New Data Source:** `awscc_iotwireless_multicast_groups`
* **New Resource:** `awscc_batch_scheduling_policy`
* **New Resource:** `awscc_datasync_location_hdfs`
* **New Resource:** `awscc_iotwireless_fuota_task`
* **New Resource:** `awscc_iotwireless_multicast_group`

## [0.5.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.5.0) (November 4, 2021)

FEATURES:

* **New Data Source:** `awscc_cloudfront_response_headers_policies`
* **New Data Source:** `awscc_cloudfront_response_headers_policy`
* **New Data Source:** `awscc_ec2_capacity_reservation_fleet`
* **New Data Source:** `awscc_ec2_capacity_reservation_fleets`
* **New Data Source:** `awscc_ec2_internet_gateway`
* **New Data Source:** `awscc_ec2_internet_gateways`
* **New Data Source:** `awscc_ec2_network_interface`
* **New Data Source:** `awscc_ec2_network_interfaces`
* **New Data Source:** `awscc_ec2_subnet`
* **New Data Source:** `awscc_eks_cluster`
* **New Data Source:** `awscc_eks_clusters`
* **New Data Source:** `awscc_iot_logging`
* **New Data Source:** `awscc_iot_loggings`
* **New Data Source:** `awscc_iot_resource_specific_logging`
* **New Data Source:** `awscc_iot_resource_specific_loggings`
* **New Data Source:** `awscc_lightsail_database`
* **New Data Source:** `awscc_lightsail_databases`
* **New Data Source:** `awscc_lightsail_static_ip`
* **New Data Source:** `awscc_lightsail_static_ips`
* **New Data Source:** `awscc_pinpoint_in_app_template`
* **New Data Source:** `awscc_pinpoint_in_app_templates`
* **New Data Source:** `awscc_redshift_endpoint_access`
* **New Data Source:** `awscc_redshift_endpoint_accesses`
* **New Data Source:** `awscc_redshift_endpoint_authorization`
* **New Data Source:** `awscc_redshift_endpoint_authorizations`
* **New Data Source:** `awscc_redshift_event_subscription`
* **New Data Source:** `awscc_redshift_event_subscriptions`
* **New Data Source:** `awscc_redshift_scheduled_action`
* **New Data Source:** `awscc_redshift_scheduled_actions`
* **New Data Source:** `awscc_route53resolver_resolver_config`
* **New Data Source:** `awscc_route53resolver_resolver_configs`
* **New Data Source:** `awscc_route53resolver_resolver_rule`
* **New Data Source:** `awscc_route53resolver_resolver_rules`
* **New Resource:** `awscc_cloudfront_response_headers_policy`
* **New Resource:** `awscc_ec2_capacity_reservation_fleet`
* **New Resource:** `awscc_ec2_internet_gateway`
* **New Resource:** `awscc_ec2_network_interface`
* **New Resource:** `awscc_ec2_subnet`
* **New Resource:** `awscc_eks_cluster`
* **New Resource:** `awscc_iot_logging`
* **New Resource:** `awscc_iot_resource_specific_logging`
* **New Resource:** `awscc_lightsail_database`
* **New Resource:** `awscc_lightsail_static_ip`
* **New Resource:** `awscc_pinpoint_in_app_template`
* **New Resource:** `awscc_redshift_endpoint_access`
* **New Resource:** `awscc_redshift_endpoint_authorization`
* **New Resource:** `awscc_redshift_event_subscription`
* **New Resource:** `awscc_redshift_scheduled_action`
* **New Resource:** `awscc_route53resolver_resolver_config`
* **New Resource:** `awscc_route53resolver_resolver_rule`
* provider: Adds `user_agent` argument ([#247](https://github.com/hashicorp/terraform-provider-awscc/issues/247))

## [0.4.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.4.0) (October 21, 2021)

BREAKING CHANGES:

* data-source/awscc_ec2_subnet: Temporarily removed
* resource/awscc_ec2_subnet: Temporarily removed

FEATURES:

* **New Data Source:** `awscc_autoscaling_lifecycle_hook`
* **New Data Source:** `awscc_connect_hours_of_operation`
* **New Data Source:** `awscc_connect_user`
* **New Data Source:** `awscc_connect_user_hierarchy_group`
* **New Data Source:** `awscc_panorama_application_instance`
* **New Data Source:** `awscc_panorama_application_instances`
* **New Data Source:** `awscc_panorama_package`
* **New Data Source:** `awscc_panorama_packages`
* **New Data Source:** `awscc_panorama_package_version`
* **New Data Source:** `awscc_rekognition_project`
* **New Data Source:** `awscc_rekognition_projects`
* **New Data Source:** `awscc_s3outposts_bucket`
* **New Resource:** `awscc_autoscaling_lifecycle_hook`
* **New Resource:** `awscc_connect_hours_of_operation`
* **New Resource:** `awscc_connect_user`
* **New Resource:** `awscc_connect_user_hierarchy_group`
* **New Resource:** `awscc_panorama_application_instance`
* **New Resource:** `awscc_panorama_package`
* **New Resource:** `awscc_panorama_package_version`
* **New Resource:** `awscc_rekognition_project`
* **New Resource:** `awscc_s3outposts_bucket`

BUG FIXES:

* Persist any resource `id` to state if Create fails while waiting for async operation completion ([#252](https://github.com/hashicorp/terraform-provider-awscc/issues/252))
* data-source/awscc_s3_storagelens: Fix incorrectly generated schema ([#255](https://github.com/hashicorp/terraform-provider-awscc/issues/255))
* data-source/awscc_s3objectlambda_access_point: Fix incorrectly generated schema ([#255](https://github.com/hashicorp/terraform-provider-awscc/issues/255))
* data-source/awscc_sagemaker_pipeline: Fix incorrectly generated schema ([#255](https://github.com/hashicorp/terraform-provider-awscc/issues/255))
* resource/awscc_s3_storagelens: Fix incorrectly generated schema ([#255](https://github.com/hashicorp/terraform-provider-awscc/issues/255))
* resource/awscc_s3objectlambda_access_point: Fix incorrectly generated schema ([#255](https://github.com/hashicorp/terraform-provider-awscc/issues/255))
* resource/awscc_sagemaker_pipeline: Fix incorrectly generated schema ([#255](https://github.com/hashicorp/terraform-provider-awscc/issues/255))

## [0.3.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.3.0) (October 14, 2021)

BREAKING CHANGES:

* data-source/awscc_ec2_host: Temporarily removed
* data-source/awscc_ec2_hosts: Temporarily removed
* resource/awscc_ec2_host: Temporarily removed

FEATURES:

* **New Data Source:** `awscc_acmpca_certificate_authorities`
* **New Data Source:** `awscc_backup_framework`
* **New Data Source:** `awscc_backup_frameworks`
* **New Data Source:** `awscc_ce_anomaly_monitor`
* **New Data Source:** `awscc_ce_anomaly_monitors`
* **New Data Source:** `awscc_ce_anomaly_subscription`
* **New Data Source:** `awscc_ce_anomaly_subscriptions`
* **New Data Source:** `awscc_codestarnotifications_notification_rules`
* **New Data Source:** `awscc_cur_report_definition`
* **New Data Source:** `awscc_cur_report_definitions`
* **New Data Source:** `awscc_ec2_subnet`
* **New Data Source:** `awscc_ecr_public_repository`
* **New Data Source:** `awscc_ecr_public_repositories`
* **New Data Source:** `awscc_globalaccelerator_accelerators`
* **New Data Source:** `awscc_iot_job_template`
* **New Data Source:** `awscc_iot_job_templates`
* **New Data Source:** `awscc_iotwireless_partner_account`
* **New Data Source:** `awscc_iotwireless_partner_accounts`
* **New Data Source:** `awscc_kms_keys`
* **New Data Source:** `awscc_lambda_event_source_mappings`
* **New Data Source:** `awscc_lightsail_instance`
* **New Data Source:** `awscc_lightsail_instances`
* **New Data Source:** `awscc_lookoutequipment_inference_scheduler`
* **New Data Source:** `awscc_lookoutequipment_inference_schedulers`
* **New Data Source:** `awscc_memorydb_acl`
* **New Data Source:** `awscc_memorydb_acls`
* **New Data Source:** `awscc_memorydb_cluster`
* **New Data Source:** `awscc_memorydb_clusters`
* **New Data Source:** `awscc_memorydb_parameter_group`
* **New Data Source:** `awscc_memorydb_parameter_groups`
* **New Data Source:** `awscc_memorydb_subnet_group`
* **New Data Source:** `awscc_memorydb_subnet_groups`
* **New Data Source:** `awscc_memorydb_user`
* **New Data Source:** `awscc_memorydb_users`
* **New Data Source:** `awscc_wisdom_assistant`
* **New Data Source:** `awscc_wisdom_assistants`
* **New Data Source:** `awscc_wisdom_assistant_association`
* **New Data Source:** `awscc_wisdom_knowledge_base`
* **New Data Source:** `awscc_wisdom_knowledge_bases`
* **New Resource:** `awscc_backup_framework`
* **New Resource:** `awscc_ce_anomaly_monitor`
* **New Resource:** `awscc_ce_anomaly_subscription`
* **New Resource:** `awscc_cur_report_definition`
* **New Resource:** `awscc_ec2_subnet`
* **New Resource:** `awscc_ecr_public_repository`
* **New Resource:** `awscc_iot_job_template`
* **New Resource:** `awscc_iotwireless_partner_account`
* **New Resource:** `awscc_lightsail_instance`
* **New Resource:** `awscc_lookoutequipment_inference_scheduler`
* **New Resource:** `awscc_memorydb_acl`
* **New Resource:** `awscc_memorydb_cluster`
* **New Resource:** `awscc_memorydb_parameter_group`
* **New Resource:** `awscc_memorydb_subnet_group`
* **New Resource:** `awscc_memorydb_user`
* **New Resource:** `awscc_wisdom_assistant`
* **New Resource:** `awscc_wisdom_assistant_association`
* **New Resource:** `awscc_wisdom_knowledge_base`

## [0.2.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.2.0) (October 7, 2021)

BREAKING CHANGES:

* data-source/awscc_ec2_subnet: Temporarily removed
* data-source/awscc_ec2_subnets: Temporarily removed
* data-source/awscc_eks_cluster: Temporarily removed
* data-source/awscc_eks_clusters: Temporarily removed
* resource/awscc_ec2_subnet: Temporarily removed
* resource/awscc_eks_cluster: Temporarily removed

FEATURES:

* **New Data Source:** `awscc_apigateway_authorizer`
* **New Data Source:** `awscc_autoscaling_launch_configuration`
* **New Data Source:** `awscc_autoscaling_launch_configurations`
* **New Data Source:** `awscc_backup_report_plan`
* **New Data Source:** `awscc_backup_report_plans`
* **New Data Source:** `awscc_ec2_host`
* **New Data Source:** `awscc_ec2_hosts`
* **New Data Source:** `awscc_ec2_route_table`
* **New Data Source:** `awscc_ec2_subnet_network_acl_association`
* **New Data Source:** `awscc_ec2_subnet_network_acl_associations`
* **New Data Source:** `awscc_iam_role`
* **New Data Source:** `awscc_iam_roles`
* **New Data Source:** `awscc_lightsail_disk`
* **New Data Source:** `awscc_lightsail_disks`
* **New Resource:** `awscc_apigateway_authorizer`
* **New Resource:** `awscc_autoscaling_launch_configuration`
* **New Resource:** `awscc_backup_report_plan`
* **New Resource:** `awscc_ec2_host`
* **New Resource:** `awscc_ec2_subnet_network_acl_association`
* **New Resource:** `awscc_iam_role`
* **New Resource:** `awscc_lightsail_disk`

BUG FIXES:

* Correctly create resource with CloudFormation schema defined top-level `id` attribute ([#229](https://github.com/hashicorp/terraform-provider-awscc/issues/229))
* Don't attempt to perform Terraform attribute to CloudFormation property name mapping for map keys ([#232](https://github.com/hashicorp/terraform-provider-awscc/issues/232))

## [0.1.0](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.1.0) (September 30, 2021)

Public Technical Preview.

## [0.0.15](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.15) (September 30, 2021)

11 additional CloudFormation resource schemas.

## [0.0.14](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.14) (September 29, 2021)

Populate any Unknown values after resource update.
Set APN HTTP User-Agent header value.

## [0.0.13](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.13) (September 24, 2021)

Validate array entries in List/Set of primitive types.

## [0.0.12](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.12) (September 23, 2021)

Refresh CloudFormation resource type schemas.
Add `max_retries`, `assume_role.policy` and `assume_role.policy_arns` provider configuration options.

## [0.0.11](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.11) (September 21, 2021)

Add resource import support.
Validate `NestedAttribute` array lengths.

## [0.0.10](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.10) (September 18, 2021)

Migrate to `cloudcontrol` as the AWS service package.

## [0.0.9](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.9) (September 15, 2021)

Support attribute default values.
Support CloudFormation multisets.
Use `terraform-plugin-framework` Set implementation.

## [0.0.8](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.8) (September 10, 2021)

Documentation generation.
Support `ForceNew` attributes.

## [0.0.7](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.7) (September 9, 2021)

Singular data sources added.

## [0.0.6](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.6) (September 7, 2021)

Plural data sources added.

## [0.0.5](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.5) (August 31, 2021)

Attribute validation support added.
Additional AWS authnentication methods supported.

## [0.0.4](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.4) (August 19, 2021)

Provider renamed to `terraform-provider-awscc`.

## [0.0.3](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.3) (August 16, 2021)

Attempt to generate Terraform resources for all available CloudFormation resource types.
Simple resources (no nested attributes) working with [Plugin Framework](https://github.com/hashicorp/terraform-plugin-framework) v0.2.0+ (forked version).

## [0.0.2](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.2) (July 14, 2021)

`aws_logs_log_group` working with [Plugin Framework](https://github.com/hashicorp/terraform-plugin-framework) v0.1.0.

## [0.0.1](https://github.com/hashicorp/terraform-provider-awscc/releases/tag/v0.0.1) (June 7, 2021)

`aws_logs_log_group` working with [Plugin SDK](https://github.com/hashicorp/terraform-plugin-sdk) v2.
