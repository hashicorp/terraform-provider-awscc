# Copyright IBM Corp. 2021, 2026
# SPDX-License-Identifier: MPL-2.0

defaults {
  schema_cache_directory     = "../service/cloudformation/schemas"
  terraform_type_name_prefix = "awscc"
}

meta_schema {
  path = "../service/cloudformation/meta-schemas/provider.definition.schema.v1.json"
}

# 1834 CloudFormation resource types schemas are available for use with the Cloud Control API.

resource_schema "aws_acmpca_certificate" {
  cloudformation_type_name               = "AWS::ACMPCA::Certificate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_acmpca_certificate_authority" {
  cloudformation_type_name = "AWS::ACMPCA::CertificateAuthority"
}

resource_schema "aws_acmpca_certificate_authority_activation" {
  cloudformation_type_name               = "AWS::ACMPCA::CertificateAuthorityActivation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_acmpca_permission" {
  cloudformation_type_name               = "AWS::ACMPCA::Permission"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_aiops_investigation_group" {
  cloudformation_type_name = "AWS::AIOps::InvestigationGroup"
}

resource_schema "aws_apiportal_discovery_configuration" {
  cloudformation_type_name = "AWS::APIPortal::DiscoveryConfiguration"
}

resource_schema "aws_apiportal_discovery_enablement" {
  cloudformation_type_name               = "AWS::APIPortal::DiscoveryEnablement"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apiportal_managed_api" {
  cloudformation_type_name = "AWS::APIPortal::ManagedApi"
}

resource_schema "aws_apiportal_organization_discovery_configuration" {
  cloudformation_type_name = "AWS::APIPortal::OrganizationDiscoveryConfiguration"
}

resource_schema "aws_apiportal_portal" {
  cloudformation_type_name = "AWS::APIPortal::Portal"
}

resource_schema "aws_apiportal_portal_publication" {
  cloudformation_type_name = "AWS::APIPortal::PortalPublication"
}

resource_schema "aws_apiportal_product" {
  cloudformation_type_name = "AWS::APIPortal::Product"
}

resource_schema "aws_apiportal_product_api_page" {
  cloudformation_type_name               = "AWS::APIPortal::ProductApiPage"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apiportal_product_display_order" {
  cloudformation_type_name = "AWS::APIPortal::ProductDisplayOrder"
}

resource_schema "aws_apiportal_product_managed_api_association" {
  cloudformation_type_name = "AWS::APIPortal::ProductManagedApiAssociation"
}

resource_schema "aws_apiportal_product_page" {
  cloudformation_type_name               = "AWS::APIPortal::ProductPage"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apiportal_product_sharing_policy" {
  cloudformation_type_name = "AWS::APIPortal::ProductSharingPolicy"
}

resource_schema "aws_aps_anomaly_detector" {
  cloudformation_type_name               = "AWS::APS::AnomalyDetector"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_aps_resource_policy" {
  cloudformation_type_name = "AWS::APS::ResourcePolicy"
}

resource_schema "aws_aps_rule_groups_namespace" {
  cloudformation_type_name               = "AWS::APS::RuleGroupsNamespace"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_aps_scraper" {
  cloudformation_type_name = "AWS::APS::Scraper"
}

resource_schema "aws_aps_workspace" {
  cloudformation_type_name = "AWS::APS::Workspace"
}

resource_schema "aws_arcregionswitch_plan" {
  cloudformation_type_name                 = "AWS::ARCRegionSwitch::Plan"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: HealthChecksForPlan is of unsupported type: key-value map of list of object"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: HealthChecksForPlan is of unsupported type: key-value map of list of object"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_arczonalshift_autoshift_observer_notification_status" {
  cloudformation_type_name = "AWS::ARCZonalShift::AutoshiftObserverNotificationStatus"
}

resource_schema "aws_arczonalshift_zonal_autoshift_configuration" {
  cloudformation_type_name = "AWS::ARCZonalShift::ZonalAutoshiftConfiguration"
}

resource_schema "aws_awsexternalanthropic_workspace" {
  cloudformation_type_name = "AWS::AWSExternalAnthropic::Workspace"
}

resource_schema "aws_accessanalyzer_analyzer" {
  cloudformation_type_name = "AWS::AccessAnalyzer::Analyzer"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_AccessAnalyzer_Analyzer.json
  # Suppression Reason: AnalyzerConfiguration/UnusedAccessConfiguration/AnalysisRule/Exclusions/ResourceTags is of unsupported type: list of array.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1528
}

resource_schema "aws_accessanalyzer_archive_rule" {
  cloudformation_type_name               = "AWS::AccessAnalyzer::ArchiveRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_accountaccess_application" {
  cloudformation_type_name = "AWS::AccountAccess::Application"
}

resource_schema "aws_accountaccess_entitlement" {
  cloudformation_type_name               = "AWS::AccountAccess::Entitlement"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_agentregistry_publisher" {
  cloudformation_type_name = "AWS::AgentRegistry::Publisher"
}

resource_schema "aws_agentregistry_registry" {
  cloudformation_type_name = "AWS::AgentRegistry::Registry"
}

resource_schema "aws_agentregistry_registry_record" {
  cloudformation_type_name               = "AWS::AgentRegistry::RegistryRecord"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_amazonmq_broker" {
  cloudformation_type_name = "AWS::AmazonMQ::Broker"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_amazonmq_configuration" {
  cloudformation_type_name = "AWS::AmazonMQ::Configuration"
}

resource_schema "aws_amplify_app" {
  cloudformation_type_name = "AWS::Amplify::App"
}

resource_schema "aws_amplify_branch" {
  cloudformation_type_name               = "AWS::Amplify::Branch"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_amplify_domain" {
  cloudformation_type_name = "AWS::Amplify::Domain"
}

resource_schema "aws_amplify_webhook" {
  cloudformation_type_name               = "AWS::Amplify::Webhook"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_amplifygen3_app" {
  cloudformation_type_name = "AWS::AmplifyGen3::App"
}

resource_schema "aws_amplifygen3_domain_association" {
  cloudformation_type_name = "AWS::AmplifyGen3::DomainAssociation"
}

resource_schema "aws_amplifygen3_environment" {
  cloudformation_type_name               = "AWS::AmplifyGen3::Environment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_amplifygen3_integration_configuration" {
  cloudformation_type_name = "AWS::AmplifyGen3::IntegrationConfiguration"
}

resource_schema "aws_amplifygen3_integration_connection" {
  cloudformation_type_name = "AWS::AmplifyGen3::IntegrationConnection"
}

resource_schema "aws_amplifygen3_network_connector" {
  cloudformation_type_name = "AWS::AmplifyGen3::NetworkConnector"
}

resource_schema "aws_amplifyuibuilder_component" {
  cloudformation_type_name               = "AWS::AmplifyUIBuilder::Component"
  suppress_plural_data_source_generation = true

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_amplifyuibuilder_form" {
  cloudformation_type_name               = "AWS::AmplifyUIBuilder::Form"
  suppress_plural_data_source_generation = true

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_amplifyuibuilder_theme" {
  cloudformation_type_name               = "AWS::AmplifyUIBuilder::Theme"
  suppress_plural_data_source_generation = true

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_apigateway_account" {
  cloudformation_type_name               = "AWS::ApiGateway::Account"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_api_key" {
  cloudformation_type_name = "AWS::ApiGateway::ApiKey"
}

resource_schema "aws_apigateway_authorizer" {
  cloudformation_type_name               = "AWS::ApiGateway::Authorizer"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_base_path_mapping" {
  cloudformation_type_name               = "AWS::ApiGateway::BasePathMapping"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_base_path_mapping_v2" {
  cloudformation_type_name               = "AWS::ApiGateway::BasePathMappingV2"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_client_certificate" {
  cloudformation_type_name = "AWS::ApiGateway::ClientCertificate"
}

resource_schema "aws_apigateway_deployment" {
  cloudformation_type_name               = "AWS::ApiGateway::Deployment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_documentation_part" {
  cloudformation_type_name               = "AWS::ApiGateway::DocumentationPart"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_documentation_version" {
  cloudformation_type_name               = "AWS::ApiGateway::DocumentationVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_domain_name" {
  cloudformation_type_name = "AWS::ApiGateway::DomainName"
}

resource_schema "aws_apigateway_domain_name_access_association" {
  cloudformation_type_name = "AWS::ApiGateway::DomainNameAccessAssociation"
}

resource_schema "aws_apigateway_domain_name_v2" {
  cloudformation_type_name = "AWS::ApiGateway::DomainNameV2"
}

resource_schema "aws_apigateway_gateway_response" {
  cloudformation_type_name               = "AWS::ApiGateway::GatewayResponse"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_method" {
  cloudformation_type_name               = "AWS::ApiGateway::Method"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_model" {
  cloudformation_type_name               = "AWS::ApiGateway::Model"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_request_validator" {
  cloudformation_type_name               = "AWS::ApiGateway::RequestValidator"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_resource" {
  cloudformation_type_name               = "AWS::ApiGateway::Resource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_rest_api" {
  cloudformation_type_name = "AWS::ApiGateway::RestApi"
}

resource_schema "aws_apigateway_stage" {
  cloudformation_type_name               = "AWS::ApiGateway::Stage"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_usage_plan" {
  cloudformation_type_name = "AWS::ApiGateway::UsagePlan"
}

resource_schema "aws_apigateway_usage_plan_key" {
  cloudformation_type_name               = "AWS::ApiGateway::UsagePlanKey"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigateway_vpc_link" {
  cloudformation_type_name = "AWS::ApiGateway::VpcLink"
}

resource_schema "aws_apigatewayv2_api" {
  cloudformation_type_name = "AWS::ApiGatewayV2::Api"
}

resource_schema "aws_apigatewayv2_api_gateway_managed_overrides" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::ApiGatewayManagedOverrides"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_api_mapping" {
  cloudformation_type_name = "AWS::ApiGatewayV2::ApiMapping"
}

resource_schema "aws_apigatewayv2_authorizer" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::Authorizer"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_deployment" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::Deployment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_domain_name" {
  cloudformation_type_name = "AWS::ApiGatewayV2::DomainName"
}

resource_schema "aws_apigatewayv2_integration" {
  cloudformation_type_name = "AWS::ApiGatewayV2::Integration"
}

resource_schema "aws_apigatewayv2_integration_response" {
  cloudformation_type_name = "AWS::ApiGatewayV2::IntegrationResponse"
}

resource_schema "aws_apigatewayv2_model" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::Model"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_portal_product" {
  cloudformation_type_name = "AWS::ApiGatewayV2::PortalProduct"
}

resource_schema "aws_apigatewayv2_route" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::Route"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_route_response" {
  cloudformation_type_name = "AWS::ApiGatewayV2::RouteResponse"
}

resource_schema "aws_apigatewayv2_routing_rule" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::RoutingRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_stage" {
  cloudformation_type_name               = "AWS::ApiGatewayV2::Stage"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apigatewayv2_vpc_link" {
  cloudformation_type_name = "AWS::ApiGatewayV2::VpcLink"
}

resource_schema "aws_appconfig_application" {
  cloudformation_type_name = "AWS::AppConfig::Application"
}

resource_schema "aws_appconfig_configuration_profile" {
  cloudformation_type_name               = "AWS::AppConfig::ConfigurationProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appconfig_deployment" {
  cloudformation_type_name               = "AWS::AppConfig::Deployment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appconfig_deployment_strategy" {
  cloudformation_type_name = "AWS::AppConfig::DeploymentStrategy"
}

resource_schema "aws_appconfig_environment" {
  cloudformation_type_name               = "AWS::AppConfig::Environment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appconfig_experiment_definition" {
  cloudformation_type_name               = "AWS::AppConfig::ExperimentDefinition"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appconfig_experiment_run" {
  cloudformation_type_name               = "AWS::AppConfig::ExperimentRun"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appconfig_extension" {
  cloudformation_type_name = "AWS::AppConfig::Extension"
}

resource_schema "aws_appconfig_extension_association" {
  cloudformation_type_name = "AWS::AppConfig::ExtensionAssociation"
}

resource_schema "aws_appconfig_hosted_configuration_version" {
  cloudformation_type_name               = "AWS::AppConfig::HostedConfigurationVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appfabric_app_authorization" {
  cloudformation_type_name               = "AWS::AppFabric::AppAuthorization"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appfabric_app_bundle" {
  cloudformation_type_name = "AWS::AppFabric::AppBundle"
}

resource_schema "aws_appfabric_ingestion" {
  cloudformation_type_name               = "AWS::AppFabric::Ingestion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appfabric_ingestion_destination" {
  cloudformation_type_name               = "AWS::AppFabric::IngestionDestination"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appflow_connector" {
  cloudformation_type_name = "AWS::AppFlow::Connector"
}

resource_schema "aws_appflow_connector_profile" {
  cloudformation_type_name = "AWS::AppFlow::ConnectorProfile"
  frozen_since             = "2023-02-09"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_AppFlow_ConnectorProfile.json
  # Suppression Reason: isSandboxEnvironment overwrites IsSandboxEnvironment for Terraform attribute is_sandbox_environment.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1526
  frozen_reason = "manual: isSandboxEnvironment overwrites IsSandboxEnvironment for Terraform attribute is_sandbox_environment. https://github.com/hashicorp/terraform-provider-awscc/issues/1526"
}

resource_schema "aws_appflow_flow" {
  cloudformation_type_name = "AWS::AppFlow::Flow"
}

resource_schema "aws_appintegrations_application" {
  cloudformation_type_name = "AWS::AppIntegrations::Application"
}

resource_schema "aws_appintegrations_data_integration" {
  cloudformation_type_name = "AWS::AppIntegrations::DataIntegration"
}

resource_schema "aws_appintegrations_event_integration" {
  cloudformation_type_name = "AWS::AppIntegrations::EventIntegration"
}

resource_schema "aws_apprunner_auto_scaling_configuration" {
  cloudformation_type_name = "AWS::AppRunner::AutoScalingConfiguration"
}

resource_schema "aws_apprunner_observability_configuration" {
  cloudformation_type_name = "AWS::AppRunner::ObservabilityConfiguration"
}

resource_schema "aws_apprunner_service" {
  cloudformation_type_name = "AWS::AppRunner::Service"
}

resource_schema "aws_apprunner_vpc_connector" {
  cloudformation_type_name = "AWS::AppRunner::VpcConnector"
}

resource_schema "aws_apprunner_vpc_ingress_connection" {
  cloudformation_type_name = "AWS::AppRunner::VpcIngressConnection"
}

resource_schema "aws_appstream_app_block" {
  cloudformation_type_name               = "AWS::AppStream::AppBlock"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_app_block_builder" {
  cloudformation_type_name = "AWS::AppStream::AppBlockBuilder"
}

resource_schema "aws_appstream_application" {
  cloudformation_type_name               = "AWS::AppStream::Application"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_application_entitlement_association" {
  cloudformation_type_name               = "AWS::AppStream::ApplicationEntitlementAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_application_fleet_association" {
  cloudformation_type_name               = "AWS::AppStream::ApplicationFleetAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_directory_config" {
  cloudformation_type_name = "AWS::AppStream::DirectoryConfig"
}

resource_schema "aws_appstream_entitlement" {
  cloudformation_type_name               = "AWS::AppStream::Entitlement"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_fleet" {
  cloudformation_type_name = "AWS::AppStream::Fleet"
}

resource_schema "aws_appstream_image_builder" {
  cloudformation_type_name = "AWS::AppStream::ImageBuilder"
}

resource_schema "aws_appstream_stack" {
  cloudformation_type_name = "AWS::AppStream::Stack"
}

resource_schema "aws_appstream_stack_fleet_association" {
  cloudformation_type_name               = "AWS::AppStream::StackFleetAssociation"
  suppress_plural_data_source_generation = true
  non_provisionable                      = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_stack_user_association" {
  cloudformation_type_name               = "AWS::AppStream::StackUserAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appstream_user" {
  cloudformation_type_name = "AWS::AppStream::User"
}

resource_schema "aws_appsync_api" {
  cloudformation_type_name = "AWS::AppSync::Api"
}

resource_schema "aws_appsync_api_cache" {
  cloudformation_type_name               = "AWS::AppSync::ApiCache"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_api_key" {
  cloudformation_type_name               = "AWS::AppSync::ApiKey"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_channel_namespace" {
  cloudformation_type_name               = "AWS::AppSync::ChannelNamespace"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_data_source" {
  cloudformation_type_name               = "AWS::AppSync::DataSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_domain_name" {
  cloudformation_type_name = "AWS::AppSync::DomainName"
}

resource_schema "aws_appsync_domain_name_api_association" {
  cloudformation_type_name               = "AWS::AppSync::DomainNameApiAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_function_configuration" {
  cloudformation_type_name               = "AWS::AppSync::FunctionConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_graph_ql_api" {
  cloudformation_type_name = "AWS::AppSync::GraphQLApi"
}

resource_schema "aws_appsync_resolver" {
  cloudformation_type_name               = "AWS::AppSync::Resolver"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_source_api_association" {
  cloudformation_type_name               = "AWS::AppSync::SourceApiAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_appsync_type" {
  cloudformation_type_name               = "AWS::AppSync::Type"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_apptest_test_case" {
  cloudformation_type_name = "AWS::AppTest::TestCase"
}

resource_schema "aws_applicationautoscaling_scalable_target" {
  cloudformation_type_name = "AWS::ApplicationAutoScaling::ScalableTarget"
}

resource_schema "aws_applicationautoscaling_scaling_policy" {
  cloudformation_type_name               = "AWS::ApplicationAutoScaling::ScalingPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_applicationinsights_application" {
  cloudformation_type_name = "AWS::ApplicationInsights::Application"
}

resource_schema "aws_applicationsignals_discovery" {
  cloudformation_type_name = "AWS::ApplicationSignals::Discovery"
}

resource_schema "aws_applicationsignals_grouping_configuration" {
  cloudformation_type_name = "AWS::ApplicationSignals::GroupingConfiguration"
}

resource_schema "aws_applicationsignals_instrumentation_config" {
  cloudformation_type_name               = "AWS::ApplicationSignals::InstrumentationConfig"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_applicationsignals_service_level_objective" {
  cloudformation_type_name = "AWS::ApplicationSignals::ServiceLevelObjective"
}

resource_schema "aws_assurance_environment" {
  cloudformation_type_name = "AWS::Assurance::Environment"
}

resource_schema "aws_athena_capacity_reservation" {
  cloudformation_type_name = "AWS::Athena::CapacityReservation"
}

resource_schema "aws_athena_data_catalog" {
  cloudformation_type_name = "AWS::Athena::DataCatalog"
}

resource_schema "aws_athena_named_query" {
  cloudformation_type_name = "AWS::Athena::NamedQuery"
}

resource_schema "aws_athena_prepared_statement" {
  cloudformation_type_name               = "AWS::Athena::PreparedStatement"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_athena_system_tables" {
  cloudformation_type_name = "AWS::Athena::SystemTables"
}

resource_schema "aws_athena_work_group" {
  cloudformation_type_name = "AWS::Athena::WorkGroup"
}

resource_schema "aws_auditmanager_assessment" {
  cloudformation_type_name = "AWS::AuditManager::Assessment"
}

resource_schema "aws_auditmanager_assessment_framework" {
  cloudformation_type_name = "AWS::AuditManager::AssessmentFramework"
}

resource_schema "aws_autoscaling_auto_scaling_group" {
  cloudformation_type_name = "AWS::AutoScaling::AutoScalingGroup"
}

resource_schema "aws_autoscaling_launch_configuration" {
  cloudformation_type_name = "AWS::AutoScaling::LaunchConfiguration"
}

resource_schema "aws_autoscaling_lifecycle_hook" {
  cloudformation_type_name = "AWS::AutoScaling::LifecycleHook"
}

resource_schema "aws_autoscaling_scaling_policy" {
  cloudformation_type_name = "AWS::AutoScaling::ScalingPolicy"
}

resource_schema "aws_autoscaling_scheduled_action" {
  cloudformation_type_name = "AWS::AutoScaling::ScheduledAction"
}

resource_schema "aws_autoscaling_warm_pool" {
  cloudformation_type_name               = "AWS::AutoScaling::WarmPool"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_autoscalingplans_scaling_plan" {
  cloudformation_type_name = "AWS::AutoScalingPlans::ScalingPlan"
}

resource_schema "aws_b2bi_capability" {
  cloudformation_type_name = "AWS::B2BI::Capability"
}

resource_schema "aws_b2bi_partnership" {
  cloudformation_type_name = "AWS::B2BI::Partnership"
}

resource_schema "aws_b2bi_profile" {
  cloudformation_type_name = "AWS::B2BI::Profile"
}

resource_schema "aws_b2bi_transformer" {
  cloudformation_type_name = "AWS::B2BI::Transformer"
}

resource_schema "aws_bcm_dashboard" {
  cloudformation_type_name = "AWS::BCM::Dashboard"

  # suppression reason: recursive object definitions
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_bcm_scheduled_report" {
  cloudformation_type_name = "AWS::BCM::ScheduledReport"
}

resource_schema "aws_bcmdataexports_export" {
  cloudformation_type_name = "AWS::BCMDataExports::Export"
}

resource_schema "aws_backup_backup_access_point" {
  cloudformation_type_name = "AWS::Backup::BackupAccessPoint"
}

resource_schema "aws_backup_backup_plan" {
  cloudformation_type_name = "AWS::Backup::BackupPlan"
}

resource_schema "aws_backup_backup_selection" {
  cloudformation_type_name = "AWS::Backup::BackupSelection"
}

resource_schema "aws_backup_backup_vault" {
  cloudformation_type_name = "AWS::Backup::BackupVault"
}

resource_schema "aws_backup_framework" {
  cloudformation_type_name = "AWS::Backup::Framework"
}

resource_schema "aws_backup_legal_hold" {
  cloudformation_type_name = "AWS::Backup::LegalHold"
}

resource_schema "aws_backup_logically_air_gapped_backup_vault" {
  cloudformation_type_name = "AWS::Backup::LogicallyAirGappedBackupVault"
}

resource_schema "aws_backup_report_plan" {
  cloudformation_type_name = "AWS::Backup::ReportPlan"
}

resource_schema "aws_backup_restore_testing_plan" {
  cloudformation_type_name = "AWS::Backup::RestoreTestingPlan"
}

resource_schema "aws_backup_restore_testing_selection" {
  cloudformation_type_name = "AWS::Backup::RestoreTestingSelection"
}

resource_schema "aws_backup_tiering_configuration" {
  cloudformation_type_name = "AWS::Backup::TieringConfiguration"
}

resource_schema "aws_backupgateway_hypervisor" {
  cloudformation_type_name = "AWS::BackupGateway::Hypervisor"
}

resource_schema "aws_batch_compute_environment" {
  cloudformation_type_name = "AWS::Batch::ComputeEnvironment"
}

resource_schema "aws_batch_consumable_resource" {
  cloudformation_type_name = "AWS::Batch::ConsumableResource"
}

resource_schema "aws_batch_job_definition" {
  cloudformation_type_name = "AWS::Batch::JobDefinition"
}

resource_schema "aws_batch_job_queue" {
  cloudformation_type_name = "AWS::Batch::JobQueue"
}

resource_schema "aws_batch_quota_share" {
  cloudformation_type_name = "AWS::Batch::QuotaShare"
}

resource_schema "aws_batch_scheduling_policy" {
  cloudformation_type_name = "AWS::Batch::SchedulingPolicy"
}

resource_schema "aws_batch_service_environment" {
  cloudformation_type_name = "AWS::Batch::ServiceEnvironment"
}

resource_schema "aws_bcmpricingcalculator_bill_estimate" {
  cloudformation_type_name = "AWS::BcmPricingCalculator::BillEstimate"
}

resource_schema "aws_bcmpricingcalculator_bill_scenario" {
  cloudformation_type_name = "AWS::BcmPricingCalculator::BillScenario"
}

resource_schema "aws_bcmpricingcalculator_workload_estimate" {
  cloudformation_type_name = "AWS::BcmPricingCalculator::WorkloadEstimate"
}

resource_schema "aws_bedrock_agent" {
  cloudformation_type_name = "AWS::Bedrock::Agent"
}

resource_schema "aws_bedrock_agent_alias" {
  cloudformation_type_name               = "AWS::Bedrock::AgentAlias"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_application_inference_profile" {
  cloudformation_type_name = "AWS::Bedrock::ApplicationInferenceProfile"
}

resource_schema "aws_bedrock_automated_reasoning_policy" {
  cloudformation_type_name = "AWS::Bedrock::AutomatedReasoningPolicy"
}

resource_schema "aws_bedrock_automated_reasoning_policy_version" {
  cloudformation_type_name = "AWS::Bedrock::AutomatedReasoningPolicyVersion"
}

resource_schema "aws_bedrock_blueprint" {
  cloudformation_type_name = "AWS::Bedrock::Blueprint"
}

resource_schema "aws_bedrock_data_automation_library" {
  cloudformation_type_name = "AWS::Bedrock::DataAutomationLibrary"
}

resource_schema "aws_bedrock_data_automation_project" {
  cloudformation_type_name = "AWS::Bedrock::DataAutomationProject"
}

resource_schema "aws_bedrock_data_source" {
  cloudformation_type_name               = "AWS::Bedrock::DataSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_enforced_guardrail_configuration" {
  cloudformation_type_name = "AWS::Bedrock::EnforcedGuardrailConfiguration"
}

resource_schema "aws_bedrock_flow" {
  cloudformation_type_name = "AWS::Bedrock::Flow"

  # Suppression Reason: DefinitionSubstitutions is of unsupported type: key-value map of .
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1907
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_bedrock_flow_alias" {
  cloudformation_type_name               = "AWS::Bedrock::FlowAlias"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_flow_version" {
  cloudformation_type_name               = "AWS::Bedrock::FlowVersion"
  frozen_since                           = "2025-05-29"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
  frozen_reason                          = "manual: schema frozen; newer bytes overflow the generator (stack overflow on recursive schema) during 'make schemas' (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2323)"
}

resource_schema "aws_bedrock_guardrail" {
  cloudformation_type_name = "AWS::Bedrock::Guardrail"
}

resource_schema "aws_bedrock_guardrail_version" {
  cloudformation_type_name               = "AWS::Bedrock::GuardrailVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_intelligent_prompt_router" {
  cloudformation_type_name = "AWS::Bedrock::IntelligentPromptRouter"
}

resource_schema "aws_bedrock_knowledge_base" {
  cloudformation_type_name = "AWS::Bedrock::KnowledgeBase"
}

resource_schema "aws_bedrock_knowledge_base_policy" {
  cloudformation_type_name               = "AWS::Bedrock::KnowledgeBasePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_prompt" {
  cloudformation_type_name = "AWS::Bedrock::Prompt"
}

resource_schema "aws_bedrock_prompt_version" {
  cloudformation_type_name               = "AWS::Bedrock::PromptVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_resource_policy" {
  cloudformation_type_name               = "AWS::Bedrock::ResourcePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrock_retrieval_instruction" {
  cloudformation_type_name = "AWS::Bedrock::RetrievalInstruction"
}

resource_schema "aws_bedrock_session" {
  cloudformation_type_name = "AWS::Bedrock::Session"
}

resource_schema "aws_bedrockagentcore_api_key_credential_provider" {
  cloudformation_type_name = "AWS::BedrockAgentCore::ApiKeyCredentialProvider"
}

resource_schema "aws_bedrockagentcore_browser_custom" {
  cloudformation_type_name = "AWS::BedrockAgentCore::BrowserCustom"
}

resource_schema "aws_bedrockagentcore_browser_profile" {
  cloudformation_type_name = "AWS::BedrockAgentCore::BrowserProfile"
}

resource_schema "aws_bedrockagentcore_capacity_provider" {
  cloudformation_type_name = "AWS::BedrockAgentCore::CapacityProvider"
}

resource_schema "aws_bedrockagentcore_code_interpreter_custom" {
  cloudformation_type_name = "AWS::BedrockAgentCore::CodeInterpreterCustom"
}

resource_schema "aws_bedrockagentcore_configuration_bundle" {
  cloudformation_type_name = "AWS::BedrockAgentCore::ConfigurationBundle"
}

resource_schema "aws_bedrockagentcore_consent_portal" {
  cloudformation_type_name = "AWS::BedrockAgentCore::ConsentPortal"
}

resource_schema "aws_bedrockagentcore_dataset" {
  cloudformation_type_name = "AWS::BedrockAgentCore::Dataset"

  # Ref: https://github.com/hashicorp/terraform-provider-awscc/issues/3168
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Source/InlineExamples/Examples is of unsupported type: list of undefined schema"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Source/InlineExamples/Examples is of unsupported type: list of undefined schema"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_bedrockagentcore_evaluator" {
  cloudformation_type_name = "AWS::BedrockAgentCore::Evaluator"
}

resource_schema "aws_bedrockagentcore_gateway" {
  cloudformation_type_name = "AWS::BedrockAgentCore::Gateway"
}

resource_schema "aws_bedrockagentcore_gateway_rate_limit" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::GatewayRateLimit"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_gateway_rule" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::GatewayRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_gateway_target" {
  cloudformation_type_name = "AWS::BedrockAgentCore::GatewayTarget"

  # Stack overflow
  # Ref: https://github.com/hashicorp/terraform-provider-awscc/issues/2817
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_bedrockagentcore_harness" {
  cloudformation_type_name = "AWS::BedrockAgentCore::Harness"
  frozen_since             = "2026-05-27"
  frozen_reason            = "manual: schema frozen; newer bytes fail generation — Model/BedrockModelConfig/AdditionalParams is of unsupported type: key-value map (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/3201)"
}

resource_schema "aws_bedrockagentcore_harness_endpoint" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::HarnessEndpoint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_memory" {
  cloudformation_type_name = "AWS::BedrockAgentCore::Memory"
}

resource_schema "aws_bedrockagentcore_o_auth_2_credential_provider" {
  cloudformation_type_name = "AWS::BedrockAgentCore::OAuth2CredentialProvider"
}

resource_schema "aws_bedrockagentcore_online_evaluation_config" {
  cloudformation_type_name = "AWS::BedrockAgentCore::OnlineEvaluationConfig"
}

resource_schema "aws_bedrockagentcore_payment_connector" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::PaymentConnector"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_payment_credential_provider" {
  cloudformation_type_name = "AWS::BedrockAgentCore::PaymentCredentialProvider"
}

resource_schema "aws_bedrockagentcore_payment_manager" {
  cloudformation_type_name = "AWS::BedrockAgentCore::PaymentManager"
}

resource_schema "aws_bedrockagentcore_policy" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::Policy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_policy_engine" {
  cloudformation_type_name = "AWS::BedrockAgentCore::PolicyEngine"
}

resource_schema "aws_bedrockagentcore_resource_policy" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::ResourcePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_runtime" {
  cloudformation_type_name = "AWS::BedrockAgentCore::Runtime"
}

resource_schema "aws_bedrockagentcore_runtime_endpoint" {
  cloudformation_type_name               = "AWS::BedrockAgentCore::RuntimeEndpoint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_bedrockagentcore_workload_identity" {
  cloudformation_type_name = "AWS::BedrockAgentCore::WorkloadIdentity"
}

resource_schema "aws_bedrockmantle_project" {
  cloudformation_type_name = "AWS::BedrockMantle::Project"
}

resource_schema "aws_billing_billing_view" {
  cloudformation_type_name = "AWS::Billing::BillingView"
}

resource_schema "aws_billingconductor_billing_group" {
  cloudformation_type_name = "AWS::BillingConductor::BillingGroup"
}

resource_schema "aws_billingconductor_custom_line_item" {
  cloudformation_type_name = "AWS::BillingConductor::CustomLineItem"
}

resource_schema "aws_billingconductor_pricing_plan" {
  cloudformation_type_name = "AWS::BillingConductor::PricingPlan"
}

resource_schema "aws_billingconductor_pricing_rule" {
  cloudformation_type_name = "AWS::BillingConductor::PricingRule"
}

resource_schema "aws_braket_spending_limit" {
  cloudformation_type_name = "AWS::Braket::SpendingLimit"
}

resource_schema "aws_budgets_budget" {
  cloudformation_type_name                 = "AWS::Budgets::Budget"
  suppress_plural_data_source_generation   = true
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_resource              = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_budgets_budgets_action" {
  cloudformation_type_name = "AWS::Budgets::BudgetsAction"
}

resource_schema "aws_ce_anomaly_monitor" {
  cloudformation_type_name = "AWS::CE::AnomalyMonitor"
}

resource_schema "aws_ce_anomaly_subscription" {
  cloudformation_type_name = "AWS::CE::AnomalySubscription"
}

resource_schema "aws_ce_cost_category" {
  cloudformation_type_name = "AWS::CE::CostCategory"
}

resource_schema "aws_cur_report_definition" {
  cloudformation_type_name = "AWS::CUR::ReportDefinition"
}

resource_schema "aws_cases_case" {
  cloudformation_type_name               = "AWS::Cases::Case"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cases_case_rule" {
  cloudformation_type_name               = "AWS::Cases::CaseRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cases_domain" {
  cloudformation_type_name = "AWS::Cases::Domain"
}

resource_schema "aws_cases_field" {
  cloudformation_type_name               = "AWS::Cases::Field"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cases_layout" {
  cloudformation_type_name               = "AWS::Cases::Layout"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cases_related_item" {
  cloudformation_type_name               = "AWS::Cases::RelatedItem"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cases_template" {
  cloudformation_type_name               = "AWS::Cases::Template"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cassandra_keyspace" {
  cloudformation_type_name = "AWS::Cassandra::Keyspace"
}

resource_schema "aws_cassandra_table" {
  cloudformation_type_name = "AWS::Cassandra::Table"
}

resource_schema "aws_cassandra_type" {
  cloudformation_type_name = "AWS::Cassandra::Type"
}

resource_schema "aws_certificatemanager_account" {
  cloudformation_type_name               = "AWS::CertificateManager::Account"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_certificatemanager_acme_domain_validation" {
  cloudformation_type_name               = "AWS::CertificateManager::AcmeDomainValidation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_certificatemanager_acme_endpoint" {
  cloudformation_type_name = "AWS::CertificateManager::AcmeEndpoint"
}

resource_schema "aws_certificatemanager_acme_external_account_binding" {
  cloudformation_type_name = "AWS::CertificateManager::AcmeExternalAccountBinding"
}

resource_schema "aws_certificatemanager_certificate" {
  cloudformation_type_name = "AWS::CertificateManager::Certificate"
}

resource_schema "aws_chatbot_custom_action" {
  cloudformation_type_name = "AWS::Chatbot::CustomAction"
}

resource_schema "aws_chatbot_microsoft_teams_channel_configuration" {
  cloudformation_type_name = "AWS::Chatbot::MicrosoftTeamsChannelConfiguration"
}

resource_schema "aws_chatbot_slack_channel_configuration" {
  cloudformation_type_name = "AWS::Chatbot::SlackChannelConfiguration"
}

resource_schema "aws_chime_app_instance" {
  cloudformation_type_name = "AWS::Chime::AppInstance"
}

resource_schema "aws_chime_app_instance_bot" {
  cloudformation_type_name = "AWS::Chime::AppInstanceBot"
}

resource_schema "aws_chime_app_instance_user" {
  cloudformation_type_name               = "AWS::Chime::AppInstanceUser"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_chime_channel" {
  cloudformation_type_name               = "AWS::Chime::Channel"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_chime_channel_flow" {
  cloudformation_type_name               = "AWS::Chime::ChannelFlow"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_chime_media_insights_pipeline_configuration" {
  cloudformation_type_name = "AWS::Chime::MediaInsightsPipelineConfiguration"
}

resource_schema "aws_chime_media_pipeline_kinesis_video_stream_pool" {
  cloudformation_type_name = "AWS::Chime::MediaPipelineKinesisVideoStreamPool"
}

resource_schema "aws_chime_sip_media_application" {
  cloudformation_type_name = "AWS::Chime::SipMediaApplication"
}

resource_schema "aws_chime_voice_connector" {
  cloudformation_type_name = "AWS::Chime::VoiceConnector"
}

resource_schema "aws_cleanrooms_analysis_template" {
  cloudformation_type_name               = "AWS::CleanRooms::AnalysisTemplate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cleanrooms_collaboration" {
  cloudformation_type_name = "AWS::CleanRooms::Collaboration"
}

resource_schema "aws_cleanrooms_configured_table" {
  cloudformation_type_name = "AWS::CleanRooms::ConfiguredTable"
}

resource_schema "aws_cleanrooms_configured_table_association" {
  cloudformation_type_name               = "AWS::CleanRooms::ConfiguredTableAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cleanrooms_id_mapping_table" {
  cloudformation_type_name               = "AWS::CleanRooms::IdMappingTable"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cleanrooms_id_namespace_association" {
  cloudformation_type_name               = "AWS::CleanRooms::IdNamespaceAssociation"
  suppress_plural_data_source_generation = true

  # Suppression Reason: InputReferenceProperties/IdMappingWorkflowsSupported is of unsupported type: list of undefined schema
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1933
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: emitting schema code: InputReferenceProperties/IdMappingWorkflowsSupported is of unsupported type: list of undefined schema"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: InputReferenceProperties/IdMappingWorkflowsSupported is of unsupported type: list of undefined schema"
}

resource_schema "aws_cleanrooms_intermediate_table" {
  cloudformation_type_name               = "AWS::CleanRooms::IntermediateTable"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cleanrooms_membership" {
  cloudformation_type_name = "AWS::CleanRooms::Membership"
}

resource_schema "aws_cleanrooms_privacy_budget_template" {
  cloudformation_type_name               = "AWS::CleanRooms::PrivacyBudgetTemplate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cleanroomsml_configured_model_algorithm" {
  cloudformation_type_name = "AWS::CleanRoomsML::ConfiguredModelAlgorithm"
}

resource_schema "aws_cleanroomsml_configured_model_algorithm_association" {
  cloudformation_type_name = "AWS::CleanRoomsML::ConfiguredModelAlgorithmAssociation"
}

resource_schema "aws_cleanroomsml_training_dataset" {
  cloudformation_type_name = "AWS::CleanRoomsML::TrainingDataset"
}

resource_schema "aws_cloud9_environment_ec2" {
  cloudformation_type_name = "AWS::Cloud9::EnvironmentEC2"
}

resource_schema "aws_cloudextensions_profile" {
  cloudformation_type_name = "AWS::CloudExtensions::Profile"
}

resource_schema "aws_cloudextensions_profile_entry" {
  cloudformation_type_name               = "AWS::CloudExtensions::ProfileEntry"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudformation_change_set" {
  cloudformation_type_name               = "AWS::CloudFormation::ChangeSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudformation_generated_template" {
  cloudformation_type_name = "AWS::CloudFormation::GeneratedTemplate"
}

resource_schema "aws_cloudformation_guard_hook" {
  cloudformation_type_name = "AWS::CloudFormation::GuardHook"
}

resource_schema "aws_cloudformation_hook_default_version" {
  cloudformation_type_name = "AWS::CloudFormation::HookDefaultVersion"
}

resource_schema "aws_cloudformation_hook_type_config" {
  cloudformation_type_name = "AWS::CloudFormation::HookTypeConfig"
}

resource_schema "aws_cloudformation_hook_version" {
  cloudformation_type_name = "AWS::CloudFormation::HookVersion"
}

resource_schema "aws_cloudformation_lambda_hook" {
  cloudformation_type_name = "AWS::CloudFormation::LambdaHook"
}

resource_schema "aws_cloudformation_module_default_version" {
  cloudformation_type_name = "AWS::CloudFormation::ModuleDefaultVersion"
}

resource_schema "aws_cloudformation_module_version" {
  cloudformation_type_name               = "AWS::CloudFormation::ModuleVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudformation_public_type_version" {
  cloudformation_type_name = "AWS::CloudFormation::PublicTypeVersion"
}

resource_schema "aws_cloudformation_publisher" {
  cloudformation_type_name = "AWS::CloudFormation::Publisher"
}

resource_schema "aws_cloudformation_resource_default_version" {
  cloudformation_type_name = "AWS::CloudFormation::ResourceDefaultVersion"
}

resource_schema "aws_cloudformation_resource_version" {
  cloudformation_type_name = "AWS::CloudFormation::ResourceVersion"
}

resource_schema "aws_cloudformation_stack" {
  cloudformation_type_name = "AWS::CloudFormation::Stack"
}

resource_schema "aws_cloudformation_stack_set" {
  cloudformation_type_name = "AWS::CloudFormation::StackSet"
}

resource_schema "aws_cloudformation_type_activation" {
  cloudformation_type_name = "AWS::CloudFormation::TypeActivation"
}

resource_schema "aws_cloudfront_anycast_ip_list" {
  cloudformation_type_name = "AWS::CloudFront::AnycastIpList"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_cloudfront_cache_policy" {
  cloudformation_type_name = "AWS::CloudFront::CachePolicy"
}

resource_schema "aws_cloudfront_cloudfront_origin_access_identity" {
  cloudformation_type_name = "AWS::CloudFront::CloudFrontOriginAccessIdentity"
}

resource_schema "aws_cloudfront_connection_function" {
  cloudformation_type_name = "AWS::CloudFront::ConnectionFunction"
}

resource_schema "aws_cloudfront_connection_group" {
  cloudformation_type_name = "AWS::CloudFront::ConnectionGroup"
}

resource_schema "aws_cloudfront_continuous_deployment_policy" {
  cloudformation_type_name = "AWS::CloudFront::ContinuousDeploymentPolicy"
}

resource_schema "aws_cloudfront_distribution" {
  cloudformation_type_name = "AWS::CloudFront::Distribution"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_cloudfront_distribution_tenant" {
  cloudformation_type_name = "AWS::CloudFront::DistributionTenant"
}

resource_schema "aws_cloudfront_field_level_encryption_config" {
  cloudformation_type_name = "AWS::CloudFront::FieldLevelEncryptionConfig"
}

resource_schema "aws_cloudfront_field_level_encryption_profile" {
  cloudformation_type_name = "AWS::CloudFront::FieldLevelEncryptionProfile"
}

resource_schema "aws_cloudfront_function" {
  cloudformation_type_name = "AWS::CloudFront::Function"
}

resource_schema "aws_cloudfront_key_group" {
  cloudformation_type_name = "AWS::CloudFront::KeyGroup"
}

resource_schema "aws_cloudfront_key_value_store" {
  cloudformation_type_name = "AWS::CloudFront::KeyValueStore"
}

resource_schema "aws_cloudfront_monitoring_subscription" {
  cloudformation_type_name               = "AWS::CloudFront::MonitoringSubscription"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudfront_origin_access_control" {
  cloudformation_type_name = "AWS::CloudFront::OriginAccessControl"
}

resource_schema "aws_cloudfront_origin_request_policy" {
  cloudformation_type_name = "AWS::CloudFront::OriginRequestPolicy"
}

resource_schema "aws_cloudfront_public_key" {
  cloudformation_type_name = "AWS::CloudFront::PublicKey"
}

resource_schema "aws_cloudfront_realtime_log_config" {
  cloudformation_type_name = "AWS::CloudFront::RealtimeLogConfig"
}

resource_schema "aws_cloudfront_response_headers_policy" {
  cloudformation_type_name = "AWS::CloudFront::ResponseHeadersPolicy"
}

resource_schema "aws_cloudfront_trust_store" {
  cloudformation_type_name = "AWS::CloudFront::TrustStore"
}

resource_schema "aws_cloudfront_vpc_origin" {
  cloudformation_type_name               = "AWS::CloudFront::VpcOrigin"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_cloudhsm_cluster" {
  cloudformation_type_name = "AWS::CloudHSM::Cluster"
}

resource_schema "aws_cloudtrail_channel" {
  cloudformation_type_name = "AWS::CloudTrail::Channel"
}

resource_schema "aws_cloudtrail_dashboard" {
  cloudformation_type_name = "AWS::CloudTrail::Dashboard"
}

resource_schema "aws_cloudtrail_event_data_store" {
  cloudformation_type_name = "AWS::CloudTrail::EventDataStore"
}

resource_schema "aws_cloudtrail_resource_policy" {
  cloudformation_type_name               = "AWS::CloudTrail::ResourcePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudtrail_trail" {
  cloudformation_type_name = "AWS::CloudTrail::Trail"
}

resource_schema "aws_cloudwatch_access_grant" {
  cloudformation_type_name                 = "AWS::CloudWatch::AccessGrant"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: ScopedActions/Resources/RowScopeGroups is of unsupported type: list of array of array"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: ScopedActions/Resources/RowScopeGroups is of unsupported type: list of array of array"
}

resource_schema "aws_cloudwatch_access_profile" {
  cloudformation_type_name               = "AWS::CloudWatch::AccessProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudwatch_alarm" {
  cloudformation_type_name = "AWS::CloudWatch::Alarm"
}

resource_schema "aws_cloudwatch_alarm_mute_rule" {
  cloudformation_type_name = "AWS::CloudWatch::AlarmMuteRule"
}

resource_schema "aws_cloudwatch_alert" {
  cloudformation_type_name               = "AWS::CloudWatch::Alert"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudwatch_anomaly_detector" {
  cloudformation_type_name   = "AWS::CloudWatch::AnomalyDetector"
  non_provisionable          = true
  path_aware_attribute_names = true
}

resource_schema "aws_cloudwatch_composite_alarm" {
  cloudformation_type_name = "AWS::CloudWatch::CompositeAlarm"
}

resource_schema "aws_cloudwatch_dashboard" {
  cloudformation_type_name = "AWS::CloudWatch::Dashboard"
}

resource_schema "aws_cloudwatch_domain" {
  cloudformation_type_name = "AWS::CloudWatch::Domain"
}

resource_schema "aws_cloudwatch_domain_access_grant_for_organization" {
  cloudformation_type_name = "AWS::CloudWatch::DomainAccessGrantForOrganization"
}

resource_schema "aws_cloudwatch_domain_for_organization" {
  cloudformation_type_name = "AWS::CloudWatch::DomainForOrganization"
}

resource_schema "aws_cloudwatch_experiment" {
  cloudformation_type_name = "AWS::CloudWatch::Experiment"
}

resource_schema "aws_cloudwatch_insight_rule" {
  cloudformation_type_name = "AWS::CloudWatch::InsightRule"
}

resource_schema "aws_cloudwatch_integration" {
  cloudformation_type_name = "AWS::CloudWatch::Integration"
}

resource_schema "aws_cloudwatch_log_alarm" {
  cloudformation_type_name = "AWS::CloudWatch::LogAlarm"
}

resource_schema "aws_cloudwatch_metric_data_query_definition" {
  cloudformation_type_name = "AWS::CloudWatch::MetricDataQueryDefinition"
}

resource_schema "aws_cloudwatch_metric_stream" {
  cloudformation_type_name = "AWS::CloudWatch::MetricStream"
}

resource_schema "aws_cloudwatch_otel_enrichment" {
  cloudformation_type_name = "AWS::CloudWatch::OTelEnrichment"
}

resource_schema "aws_cloudwatch_omni_dashboard" {
  cloudformation_type_name               = "AWS::CloudWatch::OmniDashboard"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudwatch_resource_metrics_configuration" {
  cloudformation_type_name               = "AWS::CloudWatch::ResourceMetricsConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cloudwatch_space" {
  cloudformation_type_name = "AWS::CloudWatch::Space"
}

resource_schema "aws_cloudwatch_view" {
  cloudformation_type_name = "AWS::CloudWatch::View"
}

resource_schema "aws_codeartifact_domain" {
  cloudformation_type_name = "AWS::CodeArtifact::Domain"
}

resource_schema "aws_codeartifact_package_group" {
  cloudformation_type_name               = "AWS::CodeArtifact::PackageGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_codeartifact_repository" {
  cloudformation_type_name = "AWS::CodeArtifact::Repository"
}

resource_schema "aws_codebuild_fleet" {
  cloudformation_type_name = "AWS::CodeBuild::Fleet"
}

resource_schema "aws_codebuild_project" {
  cloudformation_type_name                 = "AWS::CodeBuild::Project"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Triggers/FilterGroups is of unsupported type: list of array of array"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Triggers/FilterGroups is of unsupported type: list of array of array"
}

resource_schema "aws_codebuild_report_group" {
  cloudformation_type_name = "AWS::CodeBuild::ReportGroup"
  non_provisionable        = true
}

resource_schema "aws_codebuild_source_credential" {
  cloudformation_type_name = "AWS::CodeBuild::SourceCredential"
}

resource_schema "aws_codecommit_repository" {
  cloudformation_type_name = "AWS::CodeCommit::Repository"
}

resource_schema "aws_codeconnections_connection" {
  cloudformation_type_name = "AWS::CodeConnections::Connection"
}

resource_schema "aws_codeconnections_host" {
  cloudformation_type_name = "AWS::CodeConnections::Host"
}

resource_schema "aws_codedeploy_application" {
  cloudformation_type_name = "AWS::CodeDeploy::Application"
}

resource_schema "aws_codedeploy_deployment_config" {
  cloudformation_type_name = "AWS::CodeDeploy::DeploymentConfig"
}

resource_schema "aws_codedeploy_deployment_group" {
  cloudformation_type_name               = "AWS::CodeDeploy::DeploymentGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_codeguruprofiler_profiling_group" {
  cloudformation_type_name = "AWS::CodeGuruProfiler::ProfilingGroup"
}

resource_schema "aws_codegurureviewer_repository_association" {
  cloudformation_type_name = "AWS::CodeGuruReviewer::RepositoryAssociation"
}

resource_schema "aws_codepipeline_custom_action_type" {
  cloudformation_type_name = "AWS::CodePipeline::CustomActionType"
}

resource_schema "aws_codepipeline_pipeline" {
  cloudformation_type_name = "AWS::CodePipeline::Pipeline"
}

resource_schema "aws_codepipeline_webhook" {
  cloudformation_type_name = "AWS::CodePipeline::Webhook"
}

resource_schema "aws_codestarconnections_connection" {
  cloudformation_type_name = "AWS::CodeStarConnections::Connection"
}

resource_schema "aws_codestarconnections_repository_link" {
  cloudformation_type_name = "AWS::CodeStarConnections::RepositoryLink"
}

resource_schema "aws_codestarconnections_sync_configuration" {
  cloudformation_type_name = "AWS::CodeStarConnections::SyncConfiguration"
}

resource_schema "aws_codestarnotifications_notification_rule" {
  cloudformation_type_name = "AWS::CodeStarNotifications::NotificationRule"
}

resource_schema "aws_cognito_cimd_policy" {
  cloudformation_type_name               = "AWS::Cognito::CIMDPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_identity_pool" {
  cloudformation_type_name = "AWS::Cognito::IdentityPool"
}

resource_schema "aws_cognito_identity_pool_principal_tag" {
  cloudformation_type_name               = "AWS::Cognito::IdentityPoolPrincipalTag"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_identity_pool_role_attachment" {
  cloudformation_type_name               = "AWS::Cognito::IdentityPoolRoleAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_log_delivery_configuration" {
  cloudformation_type_name               = "AWS::Cognito::LogDeliveryConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_managed_login_branding" {
  cloudformation_type_name               = "AWS::Cognito::ManagedLoginBranding"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_terms" {
  cloudformation_type_name               = "AWS::Cognito::Terms"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool" {
  cloudformation_type_name = "AWS::Cognito::UserPool"

  # Suppression Reason: SmsMessage overwrites SMSMessage for Terraform attribute sms_message.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1520
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: SmsMessage overwrites SMSMessage for Terraform attribute sms_message"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: SmsMessage overwrites SMSMessage for Terraform attribute sms_message"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_cognito_user_pool_client" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolClient"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_client_session_configuration_attachment" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolClientSessionConfigurationAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_domain" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolDomain"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_group" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_identity_provider" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolIdentityProvider"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_regional_configuration_attachment" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolRegionalConfigurationAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_replica" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolReplica"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_resource_server" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolResourceServer"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_risk_configuration_attachment" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolRiskConfigurationAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_session_configuration_attachment" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolSessionConfigurationAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_ui_customization_attachment" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolUICustomizationAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_user" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolUser"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_cognito_user_pool_user_to_group_attachment" {
  cloudformation_type_name               = "AWS::Cognito::UserPoolUserToGroupAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_comprehend_document_classifier" {
  cloudformation_type_name = "AWS::Comprehend::DocumentClassifier"
}

resource_schema "aws_comprehend_document_classifier_endpoint" {
  cloudformation_type_name = "AWS::Comprehend::DocumentClassifierEndpoint"
}

resource_schema "aws_comprehend_entity_recognizer" {
  cloudformation_type_name = "AWS::Comprehend::EntityRecognizer"
}

resource_schema "aws_comprehend_entity_recognizer_endpoint" {
  cloudformation_type_name = "AWS::Comprehend::EntityRecognizerEndpoint"
}

resource_schema "aws_comprehend_flywheel" {
  cloudformation_type_name = "AWS::Comprehend::Flywheel"
}

resource_schema "aws_computeoptimizer_automation_rule" {
  cloudformation_type_name = "AWS::ComputeOptimizer::AutomationRule"
}

resource_schema "aws_config_aggregation_authorization" {
  cloudformation_type_name = "AWS::Config::AggregationAuthorization"
}

resource_schema "aws_config_config_rule" {
  cloudformation_type_name = "AWS::Config::ConfigRule"
}

resource_schema "aws_config_configuration_aggregator" {
  cloudformation_type_name = "AWS::Config::ConfigurationAggregator"
}

resource_schema "aws_config_configuration_recorder" {
  cloudformation_type_name = "AWS::Config::ConfigurationRecorder"
}

resource_schema "aws_config_conformance_pack" {
  cloudformation_type_name = "AWS::Config::ConformancePack"
}

resource_schema "aws_config_connector" {
  cloudformation_type_name = "AWS::Config::Connector"
}

resource_schema "aws_config_delivery_channel" {
  cloudformation_type_name = "AWS::Config::DeliveryChannel"
}

resource_schema "aws_config_organization_config_rule" {
  cloudformation_type_name = "AWS::Config::OrganizationConfigRule"
}

resource_schema "aws_config_organization_conformance_pack" {
  cloudformation_type_name = "AWS::Config::OrganizationConformancePack"
}

resource_schema "aws_config_remediation_configuration" {
  cloudformation_type_name = "AWS::Config::RemediationConfiguration"
}

resource_schema "aws_config_stored_query" {
  cloudformation_type_name = "AWS::Config::StoredQuery"
}

resource_schema "aws_connect_agent_status" {
  cloudformation_type_name               = "AWS::Connect::AgentStatus"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_approved_origin" {
  cloudformation_type_name = "AWS::Connect::ApprovedOrigin"
}

resource_schema "aws_connect_contact_flow" {
  cloudformation_type_name               = "AWS::Connect::ContactFlow"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_contact_flow_module" {
  cloudformation_type_name               = "AWS::Connect::ContactFlowModule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_contact_flow_module_alias" {
  cloudformation_type_name               = "AWS::Connect::ContactFlowModuleAlias"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_contact_flow_module_version" {
  cloudformation_type_name = "AWS::Connect::ContactFlowModuleVersion"
}

resource_schema "aws_connect_contact_flow_version" {
  cloudformation_type_name               = "AWS::Connect::ContactFlowVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_data_lake_association" {
  cloudformation_type_name               = "AWS::Connect::DataLakeAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_data_table" {
  cloudformation_type_name               = "AWS::Connect::DataTable"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_data_table_attribute" {
  cloudformation_type_name               = "AWS::Connect::DataTableAttribute"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_data_table_record" {
  cloudformation_type_name               = "AWS::Connect::DataTableRecord"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_email_address" {
  cloudformation_type_name               = "AWS::Connect::EmailAddress"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_evaluation_form" {
  cloudformation_type_name = "AWS::Connect::EvaluationForm"

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_connect_hours_of_operation" {
  cloudformation_type_name               = "AWS::Connect::HoursOfOperation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_instance" {
  cloudformation_type_name = "AWS::Connect::Instance"
}

resource_schema "aws_connect_instance_storage_config" {
  cloudformation_type_name = "AWS::Connect::InstanceStorageConfig"
}

resource_schema "aws_connect_integration_association" {
  cloudformation_type_name               = "AWS::Connect::IntegrationAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_metric" {
  cloudformation_type_name = "AWS::Connect::Metric"
}

resource_schema "aws_connect_notification" {
  cloudformation_type_name               = "AWS::Connect::Notification"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_phone_number" {
  cloudformation_type_name               = "AWS::Connect::PhoneNumber"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_predefined_attribute" {
  cloudformation_type_name               = "AWS::Connect::PredefinedAttribute"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_prompt" {
  cloudformation_type_name               = "AWS::Connect::Prompt"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_queue" {
  cloudformation_type_name               = "AWS::Connect::Queue"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_quick_connect" {
  cloudformation_type_name               = "AWS::Connect::QuickConnect"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_routing_profile" {
  cloudformation_type_name               = "AWS::Connect::RoutingProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_rule" {
  cloudformation_type_name               = "AWS::Connect::Rule"
  suppress_plural_data_source_generation = true

  # Suppression Reason: Actions/AssignContactCategoryActions is of unsupported type: set of undefined schema.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1510
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: emitting schema code: Actions/AssignContactCategoryActions is of unsupported type: set of undefined schema"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Actions/AssignContactCategoryActions is of unsupported type: set of undefined schema"
}

resource_schema "aws_connect_security_key" {
  cloudformation_type_name = "AWS::Connect::SecurityKey"
}

resource_schema "aws_connect_security_profile" {
  cloudformation_type_name               = "AWS::Connect::SecurityProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_task_template" {
  cloudformation_type_name               = "AWS::Connect::TaskTemplate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_test_case" {
  cloudformation_type_name               = "AWS::Connect::TestCase"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_traffic_distribution_group" {
  cloudformation_type_name = "AWS::Connect::TrafficDistributionGroup"
}

resource_schema "aws_connect_use_case" {
  cloudformation_type_name               = "AWS::Connect::UseCase"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_user" {
  cloudformation_type_name               = "AWS::Connect::User"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_user_hierarchy_group" {
  cloudformation_type_name               = "AWS::Connect::UserHierarchyGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_user_hierarchy_structure" {
  cloudformation_type_name               = "AWS::Connect::UserHierarchyStructure"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_view" {
  cloudformation_type_name               = "AWS::Connect::View"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_view_version" {
  cloudformation_type_name               = "AWS::Connect::ViewVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_vocabulary" {
  cloudformation_type_name               = "AWS::Connect::Vocabulary"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_connect_workspace" {
  cloudformation_type_name = "AWS::Connect::Workspace"
}

resource_schema "aws_connectcampaigns_campaign" {
  cloudformation_type_name = "AWS::ConnectCampaigns::Campaign"
}

resource_schema "aws_connectcampaignsv2_campaign" {
  cloudformation_type_name               = "AWS::ConnectCampaignsV2::Campaign"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_controltower_enabled_baseline" {
  cloudformation_type_name = "AWS::ControlTower::EnabledBaseline"

  # Suppression Reason:
  # Properties with anyOf indicator https://github.com/hashicorp/terraform-provider-awscc/issues/98
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_controltower_enabled_control" {
  cloudformation_type_name               = "AWS::ControlTower::EnabledControl"
  frozen_since                           = "2023-11-09"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_ControlTower_EnabledControl.json
  # Suppression Reason:  Parameters/Value is of unsupported type: .
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1527
  suppression_reason_plural_data_source = "structural: no list handler with zero required arguments"
  frozen_reason                         = "manual: schema frozen; newer bytes fail — Parameters/Value is of unsupported type (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/1527)"
}

resource_schema "aws_controltower_landing_zone" {
  cloudformation_type_name = "AWS::ControlTower::LandingZone"

  # Suppression update: issue fixed on the latest schema.

  # Historical suppression Reason: Manifest is of unsupported type: .
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1519
  suppress_resource_generation             = false
  suppress_singular_data_source_generation = false
  suppress_plural_data_source_generation   = false
}

resource_schema "aws_credentialbroker_credential_provider" {
  cloudformation_type_name               = "AWS::CredentialBroker::CredentialProvider"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_credentialbroker_credential_provider_pool" {
  cloudformation_type_name = "AWS::CredentialBroker::CredentialProviderPool"
}

resource_schema "aws_customerprofiles_calculated_attribute_definition" {
  cloudformation_type_name               = "AWS::CustomerProfiles::CalculatedAttributeDefinition"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_domain" {
  cloudformation_type_name               = "AWS::CustomerProfiles::Domain"
  frozen_since                           = "2023-10-26"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_CustomerProfiles_Domain.json
  # Suppression Reason:  Matching/AutoMerging/Consolidation/MatchingAttributesList is of unsupported type: list of array.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1528
  suppression_reason_plural_data_source = "structural: no list handler with zero required arguments"
  frozen_reason                         = "manual: schema frozen; newer bytes fail — Matching/AutoMerging/Consolidation/MatchingAttributesList is of unsupported type: list of array (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/1528)"
}

resource_schema "aws_customerprofiles_domain_object_type" {
  cloudformation_type_name               = "AWS::CustomerProfiles::DomainObjectType"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_event_stream" {
  cloudformation_type_name               = "AWS::CustomerProfiles::EventStream"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_event_trigger" {
  cloudformation_type_name               = "AWS::CustomerProfiles::EventTrigger"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_integration" {
  cloudformation_type_name               = "AWS::CustomerProfiles::Integration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_object_type" {
  cloudformation_type_name               = "AWS::CustomerProfiles::ObjectType"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_recommender" {
  cloudformation_type_name = "AWS::CustomerProfiles::Recommender"
}

resource_schema "aws_customerprofiles_recommender_filter" {
  cloudformation_type_name               = "AWS::CustomerProfiles::RecommenderFilter"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_customerprofiles_recommender_schema" {
  cloudformation_type_name                 = "AWS::CustomerProfiles::RecommenderSchema"
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Fields is of unsupported type: key-value map of list of object"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Fields is of unsupported type: key-value map of list of object"
}

resource_schema "aws_customerprofiles_segment_definition" {
  cloudformation_type_name               = "AWS::CustomerProfiles::SegmentDefinition"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_dax_cluster" {
  cloudformation_type_name = "AWS::DAX::Cluster"
}

resource_schema "aws_dax_parameter_group" {
  cloudformation_type_name = "AWS::DAX::ParameterGroup"
}

resource_schema "aws_dax_subnet_group" {
  cloudformation_type_name = "AWS::DAX::SubnetGroup"
  non_provisionable        = true
}

resource_schema "aws_dlm_lifecycle_policy" {
  cloudformation_type_name = "AWS::DLM::LifecyclePolicy"
}

resource_schema "aws_dms_certificate" {
  cloudformation_type_name = "AWS::DMS::Certificate"
}

resource_schema "aws_dms_data_migration" {
  cloudformation_type_name = "AWS::DMS::DataMigration"
}

resource_schema "aws_dms_data_provider" {
  cloudformation_type_name = "AWS::DMS::DataProvider"
}

resource_schema "aws_dms_endpoint" {
  cloudformation_type_name = "AWS::DMS::Endpoint"
}

resource_schema "aws_dms_event_subscription" {
  cloudformation_type_name = "AWS::DMS::EventSubscription"
}

resource_schema "aws_dms_instance_profile" {
  cloudformation_type_name = "AWS::DMS::InstanceProfile"
}

resource_schema "aws_dms_migration_project" {
  cloudformation_type_name = "AWS::DMS::MigrationProject"
}

resource_schema "aws_dms_replication_config" {
  cloudformation_type_name = "AWS::DMS::ReplicationConfig"
}

resource_schema "aws_dms_replication_instance" {
  cloudformation_type_name = "AWS::DMS::ReplicationInstance"
}

resource_schema "aws_dms_replication_subnet_group" {
  cloudformation_type_name = "AWS::DMS::ReplicationSubnetGroup"
}

resource_schema "aws_dms_replication_task" {
  cloudformation_type_name = "AWS::DMS::ReplicationTask"
}

resource_schema "aws_drs_launch_configuration_template" {
  cloudformation_type_name = "AWS::DRS::LaunchConfigurationTemplate"
}

resource_schema "aws_drs_recovery_plan" {
  cloudformation_type_name = "AWS::DRS::RecoveryPlan"
}

resource_schema "aws_drs_replication_configuration_template" {
  cloudformation_type_name = "AWS::DRS::ReplicationConfigurationTemplate"
}

resource_schema "aws_drs_source_network" {
  cloudformation_type_name = "AWS::DRS::SourceNetwork"
}

resource_schema "aws_dsql_cluster" {
  cloudformation_type_name = "AWS::DSQL::Cluster"
}

resource_schema "aws_databrew_dataset" {
  cloudformation_type_name = "AWS::DataBrew::Dataset"
}

resource_schema "aws_databrew_job" {
  cloudformation_type_name = "AWS::DataBrew::Job"
}

resource_schema "aws_databrew_project" {
  cloudformation_type_name = "AWS::DataBrew::Project"
}

resource_schema "aws_databrew_recipe" {
  cloudformation_type_name = "AWS::DataBrew::Recipe"

  # Suppression Reason:
  # Properties with anyOf indicator https://github.com/hashicorp/terraform-provider-awscc/issues/98
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_databrew_ruleset" {
  cloudformation_type_name = "AWS::DataBrew::Ruleset"
}

resource_schema "aws_databrew_schedule" {
  cloudformation_type_name = "AWS::DataBrew::Schedule"
}

resource_schema "aws_dataexchange_data_set" {
  cloudformation_type_name = "AWS::DataExchange::DataSet"
}

resource_schema "aws_dataexchange_event_action" {
  cloudformation_type_name = "AWS::DataExchange::EventAction"
}

resource_schema "aws_datapipeline_pipeline" {
  cloudformation_type_name = "AWS::DataPipeline::Pipeline"
}

resource_schema "aws_datasync_agent" {
  cloudformation_type_name = "AWS::DataSync::Agent"
}

resource_schema "aws_datasync_location_azure_blob" {
  cloudformation_type_name = "AWS::DataSync::LocationAzureBlob"
}

resource_schema "aws_datasync_location_efs" {
  cloudformation_type_name = "AWS::DataSync::LocationEFS"
}

resource_schema "aws_datasync_location_fsx_lustre" {
  cloudformation_type_name = "AWS::DataSync::LocationFSxLustre"
}

resource_schema "aws_datasync_location_fsx_ontap" {
  cloudformation_type_name = "AWS::DataSync::LocationFSxONTAP"
}

resource_schema "aws_datasync_location_fsx_open_zfs" {
  cloudformation_type_name = "AWS::DataSync::LocationFSxOpenZFS"
}

resource_schema "aws_datasync_location_fsx_windows" {
  cloudformation_type_name = "AWS::DataSync::LocationFSxWindows"
}

resource_schema "aws_datasync_location_hdfs" {
  cloudformation_type_name = "AWS::DataSync::LocationHDFS"
}

resource_schema "aws_datasync_location_nfs" {
  cloudformation_type_name = "AWS::DataSync::LocationNFS"
}

resource_schema "aws_datasync_location_object_storage" {
  cloudformation_type_name = "AWS::DataSync::LocationObjectStorage"
}

resource_schema "aws_datasync_location_s3" {
  cloudformation_type_name = "AWS::DataSync::LocationS3"
}

resource_schema "aws_datasync_location_smb" {
  cloudformation_type_name = "AWS::DataSync::LocationSMB"
}

# This resource was not present in the 05/14/2025 refresh.
# However we are leaving it here as we have no way currently to remove resources cleanly.
resource_schema "aws_datasync_storage_system" {
  cloudformation_type_name = "AWS::DataSync::StorageSystem"
  frozen_since             = "2025-05-15"
  frozen_reason            = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2316)"
}

resource_schema "aws_datasync_task" {
  cloudformation_type_name = "AWS::DataSync::Task"
}

resource_schema "aws_datazone_connection" {
  cloudformation_type_name               = "AWS::DataZone::Connection"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_data_source" {
  cloudformation_type_name               = "AWS::DataZone::DataSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_domain" {
  cloudformation_type_name = "AWS::DataZone::Domain"
}

resource_schema "aws_datazone_domain_unit" {
  cloudformation_type_name               = "AWS::DataZone::DomainUnit"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_environment" {
  cloudformation_type_name               = "AWS::DataZone::Environment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_environment_actions" {
  cloudformation_type_name               = "AWS::DataZone::EnvironmentActions"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_environment_blueprint_configuration" {
  cloudformation_type_name               = "AWS::DataZone::EnvironmentBlueprintConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_environment_profile" {
  cloudformation_type_name               = "AWS::DataZone::EnvironmentProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_form_type" {
  cloudformation_type_name               = "AWS::DataZone::FormType"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_group_profile" {
  cloudformation_type_name               = "AWS::DataZone::GroupProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_owner" {
  cloudformation_type_name               = "AWS::DataZone::Owner"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_policy_grant" {
  cloudformation_type_name = "AWS::DataZone::PolicyGrant"
}

resource_schema "aws_datazone_project" {
  cloudformation_type_name               = "AWS::DataZone::Project"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_project_membership" {
  cloudformation_type_name               = "AWS::DataZone::ProjectMembership"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_project_profile" {
  cloudformation_type_name = "AWS::DataZone::ProjectProfile"
}

resource_schema "aws_datazone_subscription_target" {
  cloudformation_type_name               = "AWS::DataZone::SubscriptionTarget"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_datazone_user_profile" {
  cloudformation_type_name               = "AWS::DataZone::UserProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_budget" {
  cloudformation_type_name               = "AWS::Deadline::Budget"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_farm" {
  cloudformation_type_name = "AWS::Deadline::Farm"
}

resource_schema "aws_deadline_fleet" {
  cloudformation_type_name               = "AWS::Deadline::Fleet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_license_endpoint" {
  cloudformation_type_name = "AWS::Deadline::LicenseEndpoint"
}

resource_schema "aws_deadline_limit" {
  cloudformation_type_name               = "AWS::Deadline::Limit"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_metered_product" {
  cloudformation_type_name               = "AWS::Deadline::MeteredProduct"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_monitor" {
  cloudformation_type_name = "AWS::Deadline::Monitor"
}

resource_schema "aws_deadline_queue" {
  cloudformation_type_name               = "AWS::Deadline::Queue"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_queue_environment" {
  cloudformation_type_name               = "AWS::Deadline::QueueEnvironment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_queue_fleet_association" {
  cloudformation_type_name               = "AWS::Deadline::QueueFleetAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_queue_limit_association" {
  cloudformation_type_name               = "AWS::Deadline::QueueLimitAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_storage_profile" {
  cloudformation_type_name               = "AWS::Deadline::StorageProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_deadline_worker" {
  cloudformation_type_name               = "AWS::Deadline::Worker"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_detective_graph" {
  cloudformation_type_name = "AWS::Detective::Graph"
}

resource_schema "aws_detective_member_invitation" {
  cloudformation_type_name = "AWS::Detective::MemberInvitation"
}

resource_schema "aws_detective_organization_admin" {
  cloudformation_type_name = "AWS::Detective::OrganizationAdmin"
}

resource_schema "aws_devopsagent_agent_space" {
  cloudformation_type_name = "AWS::DevOpsAgent::AgentSpace"
}

resource_schema "aws_devopsagent_asset" {
  cloudformation_type_name               = "AWS::DevOpsAgent::Asset"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_devopsagent_association" {
  cloudformation_type_name               = "AWS::DevOpsAgent::Association"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_devopsagent_private_connection" {
  cloudformation_type_name = "AWS::DevOpsAgent::PrivateConnection"
}

resource_schema "aws_devopsagent_service" {
  cloudformation_type_name               = "AWS::DevOpsAgent::Service"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_devopsagent_trigger" {
  cloudformation_type_name               = "AWS::DevOpsAgent::Trigger"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_devopsguru_log_anomaly_detection_integration" {
  cloudformation_type_name = "AWS::DevOpsGuru::LogAnomalyDetectionIntegration"
}

resource_schema "aws_devopsguru_notification_channel" {
  cloudformation_type_name = "AWS::DevOpsGuru::NotificationChannel"
}

resource_schema "aws_devopsguru_resource_collection" {
  cloudformation_type_name = "AWS::DevOpsGuru::ResourceCollection"
}

resource_schema "aws_directconnect_connection" {
  cloudformation_type_name = "AWS::DirectConnect::Connection"
}

resource_schema "aws_directconnect_direct_connect_gateway" {
  cloudformation_type_name = "AWS::DirectConnect::DirectConnectGateway"
}

resource_schema "aws_directconnect_direct_connect_gateway_association" {
  cloudformation_type_name               = "AWS::DirectConnect::DirectConnectGatewayAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_directconnect_lag" {
  cloudformation_type_name = "AWS::DirectConnect::Lag"
}

resource_schema "aws_directconnect_private_virtual_interface" {
  cloudformation_type_name = "AWS::DirectConnect::PrivateVirtualInterface"
}

resource_schema "aws_directconnect_public_virtual_interface" {
  cloudformation_type_name = "AWS::DirectConnect::PublicVirtualInterface"
}

resource_schema "aws_directconnect_resiliency_group" {
  cloudformation_type_name = "AWS::DirectConnect::ResiliencyGroup"
}

resource_schema "aws_directconnect_transit_virtual_interface" {
  cloudformation_type_name = "AWS::DirectConnect::TransitVirtualInterface"
}

resource_schema "aws_directoryservice_microsoft_ad" {
  cloudformation_type_name = "AWS::DirectoryService::MicrosoftAD"
}

resource_schema "aws_directoryservice_simple_ad" {
  cloudformation_type_name = "AWS::DirectoryService::SimpleAD"
}

resource_schema "aws_docdb_db_cluster_parameter_group" {
  cloudformation_type_name = "AWS::DocDB::DBClusterParameterGroup"
}

resource_schema "aws_docdb_db_instance" {
  cloudformation_type_name = "AWS::DocDB::DBInstance"
}

resource_schema "aws_docdb_db_subnet_group" {
  cloudformation_type_name = "AWS::DocDB::DBSubnetGroup"
}

resource_schema "aws_docdb_event_subscription" {
  cloudformation_type_name = "AWS::DocDB::EventSubscription"
}

resource_schema "aws_docdb_global_cluster" {
  cloudformation_type_name = "AWS::DocDB::GlobalCluster"
}

resource_schema "aws_docdbelastic_cluster" {
  cloudformation_type_name = "AWS::DocDBElastic::Cluster"
}

resource_schema "aws_docdbelastic_cluster_snapshot" {
  cloudformation_type_name = "AWS::DocDBElastic::ClusterSnapshot"
}

resource_schema "aws_dynamodb_backup" {
  cloudformation_type_name = "AWS::DynamoDB::Backup"
  frozen_reason            = "manual: withdrawn from AWS, pending major-version removal"
  frozen_since             = "2026-09-16"
}

resource_schema "aws_dynamodb_global_table" {
  cloudformation_type_name = "AWS::DynamoDB::GlobalTable"
}

resource_schema "aws_dynamodb_table" {
  cloudformation_type_name = "AWS::DynamoDB::Table"
}

resource_schema "aws_ec2_application_status_check" {
  cloudformation_type_name = "AWS::EC2::ApplicationStatusCheck"
}

resource_schema "aws_ec2_capacity_manager_data_export" {
  cloudformation_type_name = "AWS::EC2::CapacityManagerDataExport"
}

resource_schema "aws_ec2_capacity_reservation" {
  cloudformation_type_name = "AWS::EC2::CapacityReservation"
}

resource_schema "aws_ec2_capacity_reservation_fleet" {
  cloudformation_type_name = "AWS::EC2::CapacityReservationFleet"
}

resource_schema "aws_ec2_carrier_gateway" {
  cloudformation_type_name = "AWS::EC2::CarrierGateway"
}

resource_schema "aws_ec2_client_vpn_authorization_rule" {
  cloudformation_type_name               = "AWS::EC2::ClientVpnAuthorizationRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_client_vpn_endpoint" {
  cloudformation_type_name = "AWS::EC2::ClientVpnEndpoint"
}

resource_schema "aws_ec2_client_vpn_route" {
  cloudformation_type_name               = "AWS::EC2::ClientVpnRoute"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_client_vpn_target_network_association" {
  cloudformation_type_name               = "AWS::EC2::ClientVpnTargetNetworkAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_customer_gateway" {
  cloudformation_type_name = "AWS::EC2::CustomerGateway"
}

resource_schema "aws_ec2_dhcp_options" {
  cloudformation_type_name = "AWS::EC2::DHCPOptions"
}

resource_schema "aws_ec2_ec2_fleet" {
  cloudformation_type_name = "AWS::EC2::EC2Fleet"
}

resource_schema "aws_ec2_eip" {
  cloudformation_type_name = "AWS::EC2::EIP"
}

resource_schema "aws_ec2_eip_association" {
  cloudformation_type_name = "AWS::EC2::EIPAssociation"
}

resource_schema "aws_ec2_egress_only_internet_gateway" {
  cloudformation_type_name = "AWS::EC2::EgressOnlyInternetGateway"
}

resource_schema "aws_ec2_enclave_certificate_iam_role_association" {
  cloudformation_type_name = "AWS::EC2::EnclaveCertificateIamRoleAssociation"
}

resource_schema "aws_ec2_fca_policy" {
  cloudformation_type_name = "AWS::EC2::FcaPolicy"
}

resource_schema "aws_ec2_fca_policy_association" {
  cloudformation_type_name = "AWS::EC2::FcaPolicyAssociation"
}

resource_schema "aws_ec2_flow_log" {
  cloudformation_type_name = "AWS::EC2::FlowLog"
}

resource_schema "aws_ec2_fpga_image" {
  cloudformation_type_name = "AWS::EC2::FpgaImage"
}

resource_schema "aws_ec2_gateway_route_table_association" {
  cloudformation_type_name               = "AWS::EC2::GatewayRouteTableAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_host" {
  cloudformation_type_name = "AWS::EC2::Host"
}

resource_schema "aws_ec2_ipam" {
  cloudformation_type_name = "AWS::EC2::IPAM"
}

resource_schema "aws_ec2_ipam_allocation" {
  cloudformation_type_name               = "AWS::EC2::IPAMAllocation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_ipam_pool" {
  cloudformation_type_name = "AWS::EC2::IPAMPool"
}

resource_schema "aws_ec2_ipam_pool_cidr" {
  cloudformation_type_name               = "AWS::EC2::IPAMPoolCidr"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_ipam_prefix_list_resolver" {
  cloudformation_type_name = "AWS::EC2::IPAMPrefixListResolver"
}

resource_schema "aws_ec2_ipam_prefix_list_resolver_target" {
  cloudformation_type_name = "AWS::EC2::IPAMPrefixListResolverTarget"
}

resource_schema "aws_ec2_ipam_resource_discovery" {
  cloudformation_type_name = "AWS::EC2::IPAMResourceDiscovery"
}

resource_schema "aws_ec2_ipam_resource_discovery_association" {
  cloudformation_type_name = "AWS::EC2::IPAMResourceDiscoveryAssociation"
}

resource_schema "aws_ec2_ipam_scope" {
  cloudformation_type_name = "AWS::EC2::IPAMScope"
}

resource_schema "aws_ec2_i_pv_4_pool" {
  cloudformation_type_name = "AWS::EC2::IPv4Pool"
}

resource_schema "aws_ec2_instance" {
  cloudformation_type_name = "AWS::EC2::Instance"
}

resource_schema "aws_ec2_instance_connect_endpoint" {
  cloudformation_type_name = "AWS::EC2::InstanceConnectEndpoint"
}

resource_schema "aws_ec2_instance_event_window" {
  cloudformation_type_name = "AWS::EC2::InstanceEventWindow"
}

resource_schema "aws_ec2_internet_gateway" {
  cloudformation_type_name = "AWS::EC2::InternetGateway"
}

resource_schema "aws_ec2_ip_pool_route_table_association" {
  cloudformation_type_name = "AWS::EC2::IpPoolRouteTableAssociation"
}

resource_schema "aws_ec2_ipam_external_resource_verification_token" {
  cloudformation_type_name = "AWS::EC2::IpamExternalResourceVerificationToken"
}

resource_schema "aws_ec2_ipam_internet_registry_association" {
  cloudformation_type_name = "AWS::EC2::IpamInternetRegistryAssociation"
}

resource_schema "aws_ec2_key_pair" {
  cloudformation_type_name = "AWS::EC2::KeyPair"
}

resource_schema "aws_ec2_launch_template" {
  cloudformation_type_name = "AWS::EC2::LaunchTemplate"
  frozen_since             = "2024-11-21"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_EC2_LaunchTemplate.json
  # Suppression Reason:  Object has no key 'NetworkPerformanceOptions'
  # https://github.com/hashicorp/terraform-provider-awscc/issues/2133
  frozen_reason = "manual: Object has no key 'NetworkPerformanceOptions' https://github.com/hashicorp/terraform-provider-awscc/issues/2133"
}

resource_schema "aws_ec2_local_gateway_route" {
  cloudformation_type_name = "AWS::EC2::LocalGatewayRoute"
}

resource_schema "aws_ec2_local_gateway_route_table" {
  cloudformation_type_name = "AWS::EC2::LocalGatewayRouteTable"
}

resource_schema "aws_ec2_local_gateway_route_table_vpc_association" {
  cloudformation_type_name = "AWS::EC2::LocalGatewayRouteTableVPCAssociation"
}

resource_schema "aws_ec2_local_gateway_route_table_virtual_interface_group_association" {
  cloudformation_type_name = "AWS::EC2::LocalGatewayRouteTableVirtualInterfaceGroupAssociation"
}

resource_schema "aws_ec2_local_gateway_virtual_interface" {
  cloudformation_type_name = "AWS::EC2::LocalGatewayVirtualInterface"
}

resource_schema "aws_ec2_local_gateway_virtual_interface_group" {
  cloudformation_type_name = "AWS::EC2::LocalGatewayVirtualInterfaceGroup"
}

resource_schema "aws_ec2_nat_gateway" {
  cloudformation_type_name = "AWS::EC2::NatGateway"
}

resource_schema "aws_ec2_network_acl" {
  cloudformation_type_name = "AWS::EC2::NetworkAcl"
}

resource_schema "aws_ec2_network_insights_access_scope" {
  cloudformation_type_name = "AWS::EC2::NetworkInsightsAccessScope"
}

resource_schema "aws_ec2_network_insights_access_scope_analysis" {
  cloudformation_type_name = "AWS::EC2::NetworkInsightsAccessScopeAnalysis"
}

resource_schema "aws_ec2_network_insights_analysis" {
  cloudformation_type_name = "AWS::EC2::NetworkInsightsAnalysis"
  frozen_since             = "2021-08-11"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_EC2_NetworkInsightsAnalysis.json
  # Suppression Reason:  DestinationCidr overwrites destinationCidr for Terraform attribute destination_cidr.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1529
  frozen_reason = "manual: DestinationCidr overwrites destinationCidr for Terraform attribute destination_cidr. https://github.com/hashicorp/terraform-provider-awscc/issues/1529"
}

resource_schema "aws_ec2_network_insights_path" {
  cloudformation_type_name = "AWS::EC2::NetworkInsightsPath"
}

resource_schema "aws_ec2_network_interface" {
  cloudformation_type_name = "AWS::EC2::NetworkInterface"
}

resource_schema "aws_ec2_network_interface_attachment" {
  cloudformation_type_name = "AWS::EC2::NetworkInterfaceAttachment"
}

resource_schema "aws_ec2_network_performance_metric_subscription" {
  cloudformation_type_name = "AWS::EC2::NetworkPerformanceMetricSubscription"
}

resource_schema "aws_ec2_placement_group" {
  cloudformation_type_name = "AWS::EC2::PlacementGroup"
}

resource_schema "aws_ec2_prefix_list" {
  cloudformation_type_name = "AWS::EC2::PrefixList"
}

resource_schema "aws_ec2_route" {
  cloudformation_type_name               = "AWS::EC2::Route"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_route_server" {
  cloudformation_type_name = "AWS::EC2::RouteServer"
}

resource_schema "aws_ec2_route_server_association" {
  cloudformation_type_name = "AWS::EC2::RouteServerAssociation"
}

resource_schema "aws_ec2_route_server_endpoint" {
  cloudformation_type_name = "AWS::EC2::RouteServerEndpoint"
}

resource_schema "aws_ec2_route_server_peer" {
  cloudformation_type_name = "AWS::EC2::RouteServerPeer"
}

resource_schema "aws_ec2_route_server_propagation" {
  cloudformation_type_name = "AWS::EC2::RouteServerPropagation"
}

resource_schema "aws_ec2_route_table" {
  cloudformation_type_name = "AWS::EC2::RouteTable"
}

resource_schema "aws_ec2_secondary_network" {
  cloudformation_type_name = "AWS::EC2::SecondaryNetwork"
}

resource_schema "aws_ec2_security_group" {
  cloudformation_type_name = "AWS::EC2::SecurityGroup"
}

resource_schema "aws_ec2_security_group_egress" {
  cloudformation_type_name = "AWS::EC2::SecurityGroupEgress"
}

resource_schema "aws_ec2_security_group_ingress" {
  cloudformation_type_name = "AWS::EC2::SecurityGroupIngress"
}

resource_schema "aws_ec2_security_group_vpc_association" {
  cloudformation_type_name = "AWS::EC2::SecurityGroupVpcAssociation"
}

resource_schema "aws_ec2_snapshot" {
  cloudformation_type_name = "AWS::EC2::Snapshot"
}

resource_schema "aws_ec2_snapshot_block_public_access" {
  cloudformation_type_name = "AWS::EC2::SnapshotBlockPublicAccess"
}

resource_schema "aws_ec2_spot_fleet" {
  cloudformation_type_name = "AWS::EC2::SpotFleet"
}

resource_schema "aws_ec2_sql_ha_standby_detected_instance" {
  cloudformation_type_name = "AWS::EC2::SqlHaStandbyDetectedInstance"
}

resource_schema "aws_ec2_subnet" {
  cloudformation_type_name = "AWS::EC2::Subnet"
}

resource_schema "aws_ec2_subnet_cidr_block" {
  cloudformation_type_name = "AWS::EC2::SubnetCidrBlock"
}

resource_schema "aws_ec2_subnet_cidr_reservation" {
  cloudformation_type_name               = "AWS::EC2::SubnetCidrReservation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_subnet_network_acl_association" {
  cloudformation_type_name = "AWS::EC2::SubnetNetworkAclAssociation"
}

resource_schema "aws_ec2_subnet_route_table_association" {
  cloudformation_type_name = "AWS::EC2::SubnetRouteTableAssociation"
}

resource_schema "aws_ec2_traffic_mirror_filter" {
  cloudformation_type_name = "AWS::EC2::TrafficMirrorFilter"
}

resource_schema "aws_ec2_traffic_mirror_filter_rule" {
  cloudformation_type_name = "AWS::EC2::TrafficMirrorFilterRule"
}

resource_schema "aws_ec2_traffic_mirror_session" {
  cloudformation_type_name = "AWS::EC2::TrafficMirrorSession"
}

resource_schema "aws_ec2_traffic_mirror_target" {
  cloudformation_type_name = "AWS::EC2::TrafficMirrorTarget"
}

resource_schema "aws_ec2_transit_gateway" {
  cloudformation_type_name = "AWS::EC2::TransitGateway"
}

resource_schema "aws_ec2_transit_gateway_attachment" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayAttachment"
}

resource_schema "aws_ec2_transit_gateway_attachment_nat_configuration" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayAttachmentNatConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_connect" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayConnect"
}

resource_schema "aws_ec2_transit_gateway_connect_peer" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayConnectPeer"
}

resource_schema "aws_ec2_transit_gateway_metering_policy" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayMeteringPolicy"
}

resource_schema "aws_ec2_transit_gateway_metering_policy_entry" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayMeteringPolicyEntry"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_multicast_domain" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayMulticastDomain"
}

resource_schema "aws_ec2_transit_gateway_multicast_domain_association" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayMulticastDomainAssociation"
}

resource_schema "aws_ec2_transit_gateway_multicast_group_member" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayMulticastGroupMember"
}

resource_schema "aws_ec2_transit_gateway_multicast_group_source" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayMulticastGroupSource"
}

resource_schema "aws_ec2_transit_gateway_network_function_attachment" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayNetworkFunctionAttachment"
}

resource_schema "aws_ec2_transit_gateway_peering_attachment" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayPeeringAttachment"
}

resource_schema "aws_ec2_transit_gateway_policy_table" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayPolicyTable"
}

resource_schema "aws_ec2_transit_gateway_policy_table_association" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayPolicyTableAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_policy_table_entry" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayPolicyTableEntry"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_route" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayRoute"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_route_table" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayRouteTable"
}

resource_schema "aws_ec2_transit_gateway_route_table_association" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayRouteTableAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_route_table_propagation" {
  cloudformation_type_name               = "AWS::EC2::TransitGatewayRouteTablePropagation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_transit_gateway_vpc_attachment" {
  cloudformation_type_name = "AWS::EC2::TransitGatewayVpcAttachment"
}

resource_schema "aws_ec2_vpc" {
  cloudformation_type_name = "AWS::EC2::VPC"
}

resource_schema "aws_ec2_vpc_block_public_access_exclusion" {
  cloudformation_type_name = "AWS::EC2::VPCBlockPublicAccessExclusion"
}

resource_schema "aws_ec2_vpc_block_public_access_options" {
  cloudformation_type_name               = "AWS::EC2::VPCBlockPublicAccessOptions"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_vpc_cidr_block" {
  cloudformation_type_name               = "AWS::EC2::VPCCidrBlock"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ec2_vpcdhcp_options_association" {
  cloudformation_type_name = "AWS::EC2::VPCDHCPOptionsAssociation"
}

resource_schema "aws_ec2_vpc_encryption_control" {
  cloudformation_type_name = "AWS::EC2::VPCEncryptionControl"
}

resource_schema "aws_ec2_vpc_endpoint" {
  cloudformation_type_name = "AWS::EC2::VPCEndpoint"
}

resource_schema "aws_ec2_vpc_endpoint_connection_notification" {
  cloudformation_type_name = "AWS::EC2::VPCEndpointConnectionNotification"
}

resource_schema "aws_ec2_vpc_endpoint_service" {
  cloudformation_type_name = "AWS::EC2::VPCEndpointService"
}

resource_schema "aws_ec2_vpc_endpoint_service_permissions" {
  cloudformation_type_name = "AWS::EC2::VPCEndpointServicePermissions"
}

resource_schema "aws_ec2_vpc_gateway_attachment" {
  cloudformation_type_name = "AWS::EC2::VPCGatewayAttachment"
}

resource_schema "aws_ec2_vpc_peering_connection" {
  cloudformation_type_name = "AWS::EC2::VPCPeeringConnection"
}

resource_schema "aws_ec2_vpn_concentrator" {
  cloudformation_type_name = "AWS::EC2::VPNConcentrator"
}

resource_schema "aws_ec2_vpn_connection" {
  cloudformation_type_name                 = "AWS::EC2::VPNConnection"
  frozen_reason                            = "generation_failed: schema pinned — one JSON backs all three artifacts, cannot partially advance"
  frozen_since                             = "2026-11-23"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: VpnTunnelOptionsSpecifications/Phase1AdditionalKeyExchanges is of unsupported type: list of "
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: VpnTunnelOptionsSpecifications/Phase1AdditionalKeyExchanges is of unsupported type: list of "
}

resource_schema "aws_ec2_vpn_connection_route" {
  cloudformation_type_name = "AWS::EC2::VPNConnectionRoute"
}

resource_schema "aws_ec2_vpn_gateway" {
  cloudformation_type_name = "AWS::EC2::VPNGateway"
}

resource_schema "aws_ec2_verified_access_endpoint" {
  cloudformation_type_name = "AWS::EC2::VerifiedAccessEndpoint"
}

resource_schema "aws_ec2_verified_access_group" {
  cloudformation_type_name = "AWS::EC2::VerifiedAccessGroup"
}

resource_schema "aws_ec2_verified_access_instance" {
  cloudformation_type_name = "AWS::EC2::VerifiedAccessInstance"
}

resource_schema "aws_ec2_verified_access_trust_provider" {
  cloudformation_type_name = "AWS::EC2::VerifiedAccessTrustProvider"
}

resource_schema "aws_ec2_volume" {
  cloudformation_type_name = "AWS::EC2::Volume"
}

resource_schema "aws_ec2_volume_attachment" {
  cloudformation_type_name = "AWS::EC2::VolumeAttachment"
}

resource_schema "aws_ecr_public_premium_repository" {
  cloudformation_type_name = "AWS::ECR::PublicPremiumRepository"
}

resource_schema "aws_ecr_public_repository" {
  cloudformation_type_name = "AWS::ECR::PublicRepository"
}

resource_schema "aws_ecr_pull_through_cache_rule" {
  cloudformation_type_name = "AWS::ECR::PullThroughCacheRule"
}

resource_schema "aws_ecr_pull_time_update_exclusion" {
  cloudformation_type_name = "AWS::ECR::PullTimeUpdateExclusion"
}

resource_schema "aws_ecr_registry_policy" {
  cloudformation_type_name = "AWS::ECR::RegistryPolicy"
}

resource_schema "aws_ecr_registry_scanning_configuration" {
  cloudformation_type_name = "AWS::ECR::RegistryScanningConfiguration"
}

resource_schema "aws_ecr_replication_configuration" {
  cloudformation_type_name = "AWS::ECR::ReplicationConfiguration"
}

resource_schema "aws_ecr_repository" {
  cloudformation_type_name = "AWS::ECR::Repository"
}

resource_schema "aws_ecr_repository_creation_template" {
  cloudformation_type_name = "AWS::ECR::RepositoryCreationTemplate"
}

resource_schema "aws_ecr_signing_configuration" {
  cloudformation_type_name = "AWS::ECR::SigningConfiguration"
}

resource_schema "aws_ecs_capacity_provider" {
  cloudformation_type_name = "AWS::ECS::CapacityProvider"
}

resource_schema "aws_ecs_cluster" {
  cloudformation_type_name = "AWS::ECS::Cluster"
}

resource_schema "aws_ecs_cluster_capacity_provider_associations" {
  cloudformation_type_name = "AWS::ECS::ClusterCapacityProviderAssociations"
}

resource_schema "aws_ecs_daemon" {
  cloudformation_type_name = "AWS::ECS::Daemon"
}

resource_schema "aws_ecs_daemon_task_definition" {
  cloudformation_type_name = "AWS::ECS::DaemonTaskDefinition"
}

resource_schema "aws_ecs_express_gateway_service" {
  cloudformation_type_name               = "AWS::ECS::ExpressGatewayService"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ecs_gateway" {
  cloudformation_type_name = "AWS::ECS::Gateway"
}

resource_schema "aws_ecs_gateway_cluster_associations" {
  cloudformation_type_name = "AWS::ECS::GatewayClusterAssociations"
}

resource_schema "aws_ecs_primary_task_set" {
  cloudformation_type_name               = "AWS::ECS::PrimaryTaskSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ecs_service" {
  cloudformation_type_name = "AWS::ECS::Service"
}

resource_schema "aws_ecs_task_definition" {
  cloudformation_type_name = "AWS::ECS::TaskDefinition"
}

resource_schema "aws_ecs_task_set" {
  cloudformation_type_name               = "AWS::ECS::TaskSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_efs_access_point" {
  cloudformation_type_name = "AWS::EFS::AccessPoint"
}

resource_schema "aws_efs_file_system" {
  cloudformation_type_name = "AWS::EFS::FileSystem"
}

resource_schema "aws_efs_mount_target" {
  cloudformation_type_name               = "AWS::EFS::MountTarget"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_access_entry" {
  cloudformation_type_name               = "AWS::EKS::AccessEntry"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_addon" {
  cloudformation_type_name               = "AWS::EKS::Addon"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_capability" {
  cloudformation_type_name               = "AWS::EKS::Capability"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_certificate_authority" {
  cloudformation_type_name               = "AWS::EKS::CertificateAuthority"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_cluster" {
  cloudformation_type_name = "AWS::EKS::Cluster"
  frozen_since             = "2026-08-12"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_EKS_Cluster.json
  # Suppression Reason: tfplugindocs Error executing command:
  # unable to generate website: error rendering static website: unable to render templated website to static markdown: unable to render template "resources/eks_cluster.md.tmpl": unable to execute template: template: docTemplate:5:18: executing "docTemplate" at <plainmarkdown>: invalid value; expected string
  frozen_reason = "manual: tfplugindocs Error executing command: unable to generate website: error rendering static website: unable to render templated website to static markdown: unable to render template \\\"resources/eks_cluster.md.tmpl\\\": unable to execute template: template: docTemplate:5:18: executing \\\"docTemplate\\\" at <plainmarkdown>: invalid value; expected string"
}

resource_schema "aws_eks_fargate_profile" {
  cloudformation_type_name               = "AWS::EKS::FargateProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_identity_provider_config" {
  cloudformation_type_name               = "AWS::EKS::IdentityProviderConfig"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eks_nodegroup" {
  cloudformation_type_name = "AWS::EKS::Nodegroup"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_eks_pod_identity_association" {
  cloudformation_type_name               = "AWS::EKS::PodIdentityAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_emr_cluster" {
  cloudformation_type_name                 = "AWS::EMR::Cluster"
  suppress_plural_data_source_generation   = true
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
}

resource_schema "aws_emr_instance_fleet_config" {
  cloudformation_type_name                 = "AWS::EMR::InstanceFleetConfig"
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_emr_instance_group_config" {
  cloudformation_type_name                 = "AWS::EMR::InstanceGroupConfig"
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_emr_security_configuration" {
  cloudformation_type_name = "AWS::EMR::SecurityConfiguration"
}

resource_schema "aws_emr_step" {
  cloudformation_type_name               = "AWS::EMR::Step"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_emr_studio" {
  cloudformation_type_name = "AWS::EMR::Studio"
}

resource_schema "aws_emr_studio_session_mapping" {
  cloudformation_type_name = "AWS::EMR::StudioSessionMapping"
}

resource_schema "aws_emr_wal_workspace" {
  cloudformation_type_name = "AWS::EMR::WALWorkspace"
}

resource_schema "aws_emrcontainers_endpoint" {
  cloudformation_type_name                 = "AWS::EMRContainers::Endpoint"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_emrcontainers_job_template" {
  cloudformation_type_name                 = "AWS::EMRContainers::JobTemplate"
  suppress_plural_data_source_generation   = true
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_resource              = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: probe crashed (signal/OOM/no self-reported error), output: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_emrcontainers_security_configuration" {
  cloudformation_type_name = "AWS::EMRContainers::SecurityConfiguration"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_emrcontainers_virtual_cluster" {
  cloudformation_type_name = "AWS::EMRContainers::VirtualCluster"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_emrserverless_application" {
  cloudformation_type_name = "AWS::EMRServerless::Application"
  frozen_since             = "2023-11-09"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_EC2_NetworkInsightsAnalysis.json
  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  frozen_reason = "manual: Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95"
}

resource_schema "aws_evs_environment" {
  cloudformation_type_name = "AWS::EVS::Environment"
}

resource_schema "aws_elasticache_cache_cluster" {
  cloudformation_type_name = "AWS::ElastiCache::CacheCluster"
}

resource_schema "aws_elasticache_global_replication_group" {
  cloudformation_type_name = "AWS::ElastiCache::GlobalReplicationGroup"
}

resource_schema "aws_elasticache_parameter_group" {
  cloudformation_type_name = "AWS::ElastiCache::ParameterGroup"
}

resource_schema "aws_elasticache_replication_group" {
  cloudformation_type_name = "AWS::ElastiCache::ReplicationGroup"
}

resource_schema "aws_elasticache_serverless_cache" {
  cloudformation_type_name = "AWS::ElastiCache::ServerlessCache"
}

resource_schema "aws_elasticache_serverless_cache_snapshot" {
  cloudformation_type_name = "AWS::ElastiCache::ServerlessCacheSnapshot"
}

resource_schema "aws_elasticache_snapshot" {
  cloudformation_type_name = "AWS::ElastiCache::Snapshot"
}

resource_schema "aws_elasticache_subnet_group" {
  cloudformation_type_name = "AWS::ElastiCache::SubnetGroup"
}

resource_schema "aws_elasticache_user" {
  cloudformation_type_name = "AWS::ElastiCache::User"
}

resource_schema "aws_elasticache_user_group" {
  cloudformation_type_name = "AWS::ElastiCache::UserGroup"
}

resource_schema "aws_elasticbeanstalk_application" {
  cloudformation_type_name = "AWS::ElasticBeanstalk::Application"
}

resource_schema "aws_elasticbeanstalk_application_version" {
  cloudformation_type_name = "AWS::ElasticBeanstalk::ApplicationVersion"
}

resource_schema "aws_elasticbeanstalk_configuration_template" {
  cloudformation_type_name = "AWS::ElasticBeanstalk::ConfigurationTemplate"
}

resource_schema "aws_elasticbeanstalk_environment" {
  cloudformation_type_name = "AWS::ElasticBeanstalk::Environment"
}

resource_schema "aws_elasticloadbalancing_load_balancer" {
  cloudformation_type_name = "AWS::ElasticLoadBalancing::LoadBalancer"
}

resource_schema "aws_elasticloadbalancingproxy_certificate_association" {
  cloudformation_type_name               = "AWS::ElasticLoadBalancingProxy::CertificateAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_elasticloadbalancingproxy_proxy" {
  cloudformation_type_name = "AWS::ElasticLoadBalancingProxy::Proxy"
}

resource_schema "aws_elasticloadbalancingv2_listener" {
  cloudformation_type_name = "AWS::ElasticLoadBalancingV2::Listener"

  # Suppression Reason: error creating write-only attribute path (/properties/DefaultActions/*/AuthenticateOidcConfig/ClientSecret): invalid property path segment: "*"
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1521
}

resource_schema "aws_elasticloadbalancingv2_listener_rule" {
  cloudformation_type_name = "AWS::ElasticLoadBalancingV2::ListenerRule"
  # Suppression Reason:  error creating write-only attribute path (/properties/Actions/*/AuthenticateOidcConfig/ClientSecret): invalid property path segment: "*"
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1521
}

resource_schema "aws_elasticloadbalancingv2_load_balancer" {
  cloudformation_type_name = "AWS::ElasticLoadBalancingV2::LoadBalancer"
}

resource_schema "aws_elasticloadbalancingv2_target_group" {
  cloudformation_type_name = "AWS::ElasticLoadBalancingV2::TargetGroup"
}

resource_schema "aws_elasticloadbalancingv2_trust_store" {
  cloudformation_type_name = "AWS::ElasticLoadBalancingV2::TrustStore"
}

resource_schema "aws_elasticloadbalancingv2_trust_store_revocation" {
  cloudformation_type_name               = "AWS::ElasticLoadBalancingV2::TrustStoreRevocation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_elementalinference_dictionary" {
  cloudformation_type_name = "AWS::ElementalInference::Dictionary"
}

resource_schema "aws_elementalinference_feed" {
  cloudformation_type_name = "AWS::ElementalInference::Feed"
}

resource_schema "aws_entityresolution_id_mapping_workflow" {
  cloudformation_type_name = "AWS::EntityResolution::IdMappingWorkflow"
}

resource_schema "aws_entityresolution_id_namespace" {
  cloudformation_type_name = "AWS::EntityResolution::IdNamespace"
}

resource_schema "aws_entityresolution_matching_workflow" {
  cloudformation_type_name = "AWS::EntityResolution::MatchingWorkflow"
}

resource_schema "aws_entityresolution_policy_statement" {
  cloudformation_type_name               = "AWS::EntityResolution::PolicyStatement"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_entityresolution_schema_mapping" {
  cloudformation_type_name = "AWS::EntityResolution::SchemaMapping"
}

resource_schema "aws_eventschemas_discoverer" {
  cloudformation_type_name = "AWS::EventSchemas::Discoverer"
}

resource_schema "aws_eventschemas_registry" {
  cloudformation_type_name = "AWS::EventSchemas::Registry"
}

resource_schema "aws_eventschemas_registry_policy" {
  cloudformation_type_name               = "AWS::EventSchemas::RegistryPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_eventschemas_schema" {
  cloudformation_type_name               = "AWS::EventSchemas::Schema"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_events_api_destination" {
  cloudformation_type_name = "AWS::Events::ApiDestination"
}

resource_schema "aws_events_archive" {
  cloudformation_type_name = "AWS::Events::Archive"
}

resource_schema "aws_events_connection" {
  cloudformation_type_name = "AWS::Events::Connection"
  # Suppression Update: the latest schema refer `Password` with type string.
  # Historical suppression Reason: error creating write-only attribute path (/definitions/BasicAuthParameters/Password): expected "properties" for the second property path segment, got: "definitions"
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1521
}

resource_schema "aws_events_endpoint" {
  cloudformation_type_name = "AWS::Events::Endpoint"
}

resource_schema "aws_events_event_bus" {
  cloudformation_type_name = "AWS::Events::EventBus"
}

resource_schema "aws_events_event_bus_policy" {
  cloudformation_type_name = "AWS::Events::EventBusPolicy"
}

resource_schema "aws_events_rule" {
  cloudformation_type_name = "AWS::Events::Rule"
}

resource_schema "aws_eventsv2_event_bus" {
  cloudformation_type_name = "AWS::EventsV2::EventBus"
}

resource_schema "aws_eventsv2_event_source" {
  cloudformation_type_name = "AWS::EventsV2::EventSource"
}

resource_schema "aws_eventsv2_resource_policy" {
  cloudformation_type_name = "AWS::EventsV2::ResourcePolicy"
}

resource_schema "aws_eventsv2_subscriber" {
  cloudformation_type_name = "AWS::EventsV2::Subscriber"
}

resource_schema "aws_evidently_experiment" {
  cloudformation_type_name               = "AWS::Evidently::Experiment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_evidently_feature" {
  cloudformation_type_name               = "AWS::Evidently::Feature"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_evidently_launch" {
  cloudformation_type_name               = "AWS::Evidently::Launch"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_evidently_project" {
  cloudformation_type_name               = "AWS::Evidently::Project"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_evidently_segment" {
  cloudformation_type_name = "AWS::Evidently::Segment"
}

resource_schema "aws_fis_experiment_template" {
  cloudformation_type_name = "AWS::FIS::ExperimentTemplate"
}

resource_schema "aws_fis_target_account_configuration" {
  cloudformation_type_name               = "AWS::FIS::TargetAccountConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_fms_applications_list" {
  cloudformation_type_name = "AWS::FMS::ApplicationsList"
}

resource_schema "aws_fms_notification_channel" {
  cloudformation_type_name = "AWS::FMS::NotificationChannel"
}

resource_schema "aws_fms_policy" {
  cloudformation_type_name = "AWS::FMS::Policy"
}

resource_schema "aws_fms_protocols_list" {
  cloudformation_type_name = "AWS::FMS::ProtocolsList"
}

resource_schema "aws_fms_resource_set" {
  cloudformation_type_name = "AWS::FMS::ResourceSet"
}

resource_schema "aws_fsx_backup" {
  cloudformation_type_name                 = "AWS::FSx::Backup"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_cluster_peer" {
  cloudformation_type_name                 = "AWS::FSx::ClusterPeer"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_data_repository_association" {
  cloudformation_type_name = "AWS::FSx::DataRepositoryAssociation"
}

resource_schema "aws_fsx_file_cache" {
  cloudformation_type_name                 = "AWS::FSx::FileCache"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_s3_access_point_attachment" {
  cloudformation_type_name = "AWS::FSx::S3AccessPointAttachment"
  frozen_since             = "2025-12-17"
  frozen_reason            = "manual: schema frozen; newer bytes fail generation — top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/3114)"
}

resource_schema "aws_fsx_snapmirror_policy" {
  cloudformation_type_name                 = "AWS::FSx::SnapmirrorPolicy"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_snapmirror_relationship" {
  cloudformation_type_name                 = "AWS::FSx::SnapmirrorRelationship"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_snapshot" {
  cloudformation_type_name = "AWS::FSx::Snapshot"
}

resource_schema "aws_fsx_snapshot_policy" {
  cloudformation_type_name                 = "AWS::FSx::SnapshotPolicy"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_storage_virtual_machine" {
  cloudformation_type_name = "AWS::FSx::StorageVirtualMachine"
}

resource_schema "aws_fsx_storage_virtual_machine_peer" {
  cloudformation_type_name                 = "AWS::FSx::StorageVirtualMachinePeer"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: top-level property Lifecycle conflicts with Terraform meta-argument: lifecycle"
}

resource_schema "aws_fsx_volume" {
  cloudformation_type_name = "AWS::FSx::Volume"
  non_provisionable        = true
}

resource_schema "aws_finspace_environment" {
  cloudformation_type_name = "AWS::FinSpace::Environment"
}

resource_schema "aws_forecast_dataset" {
  cloudformation_type_name = "AWS::Forecast::Dataset"
}

resource_schema "aws_forecast_dataset_group" {
  cloudformation_type_name = "AWS::Forecast::DatasetGroup"
}

resource_schema "aws_frauddetector_detector" {
  cloudformation_type_name = "AWS::FraudDetector::Detector"
}

resource_schema "aws_frauddetector_entity_type" {
  cloudformation_type_name = "AWS::FraudDetector::EntityType"
}

resource_schema "aws_frauddetector_event_type" {
  cloudformation_type_name = "AWS::FraudDetector::EventType"
}

resource_schema "aws_frauddetector_label" {
  cloudformation_type_name = "AWS::FraudDetector::Label"
}

resource_schema "aws_frauddetector_list" {
  cloudformation_type_name = "AWS::FraudDetector::List"
}

resource_schema "aws_frauddetector_outcome" {
  cloudformation_type_name = "AWS::FraudDetector::Outcome"
}

resource_schema "aws_frauddetector_variable" {
  cloudformation_type_name = "AWS::FraudDetector::Variable"
}

resource_schema "aws_gamelift_alias" {
  cloudformation_type_name = "AWS::GameLift::Alias"
}

resource_schema "aws_gamelift_build" {
  cloudformation_type_name = "AWS::GameLift::Build"
}

resource_schema "aws_gamelift_container_fleet" {
  cloudformation_type_name = "AWS::GameLift::ContainerFleet"
}

resource_schema "aws_gamelift_container_group_definition" {
  cloudformation_type_name = "AWS::GameLift::ContainerGroupDefinition"
}

resource_schema "aws_gamelift_fleet" {
  cloudformation_type_name = "AWS::GameLift::Fleet"
}

resource_schema "aws_gamelift_game_server_group" {
  cloudformation_type_name = "AWS::GameLift::GameServerGroup"
}

resource_schema "aws_gamelift_game_session_queue" {
  cloudformation_type_name = "AWS::GameLift::GameSessionQueue"
}

resource_schema "aws_gamelift_location" {
  cloudformation_type_name = "AWS::GameLift::Location"
}

resource_schema "aws_gamelift_matchmaking_configuration" {
  cloudformation_type_name = "AWS::GameLift::MatchmakingConfiguration"
}

resource_schema "aws_gamelift_matchmaking_rule_set" {
  cloudformation_type_name = "AWS::GameLift::MatchmakingRuleSet"
}

resource_schema "aws_gamelift_script" {
  cloudformation_type_name = "AWS::GameLift::Script"
}

resource_schema "aws_globalaccelerator_accelerator" {
  cloudformation_type_name = "AWS::GlobalAccelerator::Accelerator"
}

resource_schema "aws_globalaccelerator_cross_account_attachment" {
  cloudformation_type_name = "AWS::GlobalAccelerator::CrossAccountAttachment"
}

resource_schema "aws_globalaccelerator_endpoint_group" {
  cloudformation_type_name = "AWS::GlobalAccelerator::EndpointGroup"
}

resource_schema "aws_globalaccelerator_listener" {
  cloudformation_type_name = "AWS::GlobalAccelerator::Listener"
}

resource_schema "aws_glue_blueprint" {
  cloudformation_type_name = "AWS::Glue::Blueprint"
}

resource_schema "aws_glue_catalog" {
  cloudformation_type_name = "AWS::Glue::Catalog"
}

resource_schema "aws_glue_classifier" {
  cloudformation_type_name = "AWS::Glue::Classifier"
}

resource_schema "aws_glue_connection" {
  cloudformation_type_name               = "AWS::Glue::Connection"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_connection_type" {
  cloudformation_type_name = "AWS::Glue::ConnectionType"
}

resource_schema "aws_glue_crawler" {
  cloudformation_type_name = "AWS::Glue::Crawler"
}

resource_schema "aws_glue_custom_entity_type" {
  cloudformation_type_name = "AWS::Glue::CustomEntityType"
}

resource_schema "aws_glue_data_catalog_encryption_settings" {
  cloudformation_type_name               = "AWS::Glue::DataCatalogEncryptionSettings"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_data_quality_ruleset" {
  cloudformation_type_name = "AWS::Glue::DataQualityRuleset"
}

resource_schema "aws_glue_database" {
  cloudformation_type_name = "AWS::Glue::Database"
}

resource_schema "aws_glue_identity_center_configuration" {
  cloudformation_type_name               = "AWS::Glue::IdentityCenterConfiguration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_integration" {
  cloudformation_type_name = "AWS::Glue::Integration"
}

resource_schema "aws_glue_integration_resource_property" {
  cloudformation_type_name = "AWS::Glue::IntegrationResourceProperty"
}

resource_schema "aws_glue_job" {
  cloudformation_type_name = "AWS::Glue::Job"
}

resource_schema "aws_glue_ml_transform" {
  cloudformation_type_name = "AWS::Glue::MLTransform"
}

resource_schema "aws_glue_partition" {
  cloudformation_type_name               = "AWS::Glue::Partition"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_registry" {
  cloudformation_type_name = "AWS::Glue::Registry"
}

resource_schema "aws_glue_schema" {
  cloudformation_type_name = "AWS::Glue::Schema"
}

resource_schema "aws_glue_schema_version" {
  cloudformation_type_name               = "AWS::Glue::SchemaVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_schema_version_metadata" {
  cloudformation_type_name               = "AWS::Glue::SchemaVersionMetadata"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_security_configuration" {
  cloudformation_type_name = "AWS::Glue::SecurityConfiguration"
}

resource_schema "aws_glue_session" {
  cloudformation_type_name = "AWS::Glue::Session"
}

resource_schema "aws_glue_table" {
  cloudformation_type_name               = "AWS::Glue::Table"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_table_optimizer" {
  cloudformation_type_name               = "AWS::Glue::TableOptimizer"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_trigger" {
  cloudformation_type_name = "AWS::Glue::Trigger"
}

resource_schema "aws_glue_usage_profile" {
  cloudformation_type_name = "AWS::Glue::UsageProfile"

  # Suppression Reason: Configuration/JobConfiguration is of unsupported type: key-value map of ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/2070
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Configuration/JobConfiguration is of unsupported type: key-value map of"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Configuration/JobConfiguration is of unsupported type: key-value map of"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_glue_user_defined_function" {
  cloudformation_type_name               = "AWS::Glue::UserDefinedFunction"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_glue_workflow" {
  cloudformation_type_name = "AWS::Glue::Workflow"
}

resource_schema "aws_grafana_workspace" {
  cloudformation_type_name = "AWS::Grafana::Workspace"
}

resource_schema "aws_greengrassv2_component_version" {
  cloudformation_type_name               = "AWS::GreengrassV2::ComponentVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_greengrassv2_deployment" {
  cloudformation_type_name = "AWS::GreengrassV2::Deployment"
}

resource_schema "aws_groundstation_config" {
  cloudformation_type_name = "AWS::GroundStation::Config"
}

resource_schema "aws_groundstation_dataflow_endpoint_group" {
  cloudformation_type_name = "AWS::GroundStation::DataflowEndpointGroup"
}

resource_schema "aws_groundstation_dataflow_endpoint_group_v2" {
  cloudformation_type_name = "AWS::GroundStation::DataflowEndpointGroupV2"
}

resource_schema "aws_groundstation_mission_profile" {
  cloudformation_type_name = "AWS::GroundStation::MissionProfile"
}

resource_schema "aws_guardduty_custom_detection_rule_association" {
  cloudformation_type_name = "AWS::GuardDuty::CustomDetectionRuleAssociation"
}

resource_schema "aws_guardduty_detector" {
  cloudformation_type_name = "AWS::GuardDuty::Detector"
}

resource_schema "aws_guardduty_filter" {
  cloudformation_type_name = "AWS::GuardDuty::Filter"
}

resource_schema "aws_guardduty_ip_set" {
  cloudformation_type_name = "AWS::GuardDuty::IPSet"
}

resource_schema "aws_guardduty_malware_protection_plan" {
  cloudformation_type_name = "AWS::GuardDuty::MalwareProtectionPlan"
}

resource_schema "aws_guardduty_master" {
  cloudformation_type_name = "AWS::GuardDuty::Master"
}

resource_schema "aws_guardduty_member" {
  cloudformation_type_name = "AWS::GuardDuty::Member"
}

resource_schema "aws_guardduty_publishing_destination" {
  cloudformation_type_name = "AWS::GuardDuty::PublishingDestination"
}

resource_schema "aws_guardduty_threat_entity_set" {
  cloudformation_type_name = "AWS::GuardDuty::ThreatEntitySet"
}

resource_schema "aws_guardduty_threat_intel_set" {
  cloudformation_type_name = "AWS::GuardDuty::ThreatIntelSet"
}

resource_schema "aws_guardduty_trusted_entity_set" {
  cloudformation_type_name = "AWS::GuardDuty::TrustedEntitySet"
}

resource_schema "aws_healthagent_domain" {
  cloudformation_type_name = "AWS::HealthAgent::Domain"
}

resource_schema "aws_healthimaging_datastore" {
  cloudformation_type_name = "AWS::HealthImaging::Datastore"
}

resource_schema "aws_healthlake_data_transformation_profile" {
  cloudformation_type_name               = "AWS::HealthLake::DataTransformationProfile"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_healthlake_fhir_datastore" {
  cloudformation_type_name = "AWS::HealthLake::FHIRDatastore"
}

resource_schema "aws_iam_group" {
  cloudformation_type_name = "AWS::IAM::Group"
}

resource_schema "aws_iam_group_policy" {
  cloudformation_type_name               = "AWS::IAM::GroupPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iam_instance_profile" {
  cloudformation_type_name = "AWS::IAM::InstanceProfile"
}

resource_schema "aws_iam_managed_policy" {
  cloudformation_type_name = "AWS::IAM::ManagedPolicy"
}

resource_schema "aws_iam_oidc_provider" {
  cloudformation_type_name = "AWS::IAM::OIDCProvider"
}

resource_schema "aws_iam_role" {
  cloudformation_type_name = "AWS::IAM::Role"
}

resource_schema "aws_iam_role_policy" {
  cloudformation_type_name               = "AWS::IAM::RolePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iam_saml_provider" {
  cloudformation_type_name = "AWS::IAM::SAMLProvider"
}

resource_schema "aws_iam_server_certificate" {
  cloudformation_type_name = "AWS::IAM::ServerCertificate"
}

resource_schema "aws_iam_service_linked_role" {
  cloudformation_type_name               = "AWS::IAM::ServiceLinkedRole"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iam_user" {
  cloudformation_type_name = "AWS::IAM::User"
}

resource_schema "aws_iam_user_policy" {
  cloudformation_type_name               = "AWS::IAM::UserPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iam_virtual_mfa_device" {
  cloudformation_type_name = "AWS::IAM::VirtualMFADevice"
}

resource_schema "aws_ivs_ad_configuration" {
  cloudformation_type_name = "AWS::IVS::AdConfiguration"
}

resource_schema "aws_ivs_channel" {
  cloudformation_type_name = "AWS::IVS::Channel"
}

resource_schema "aws_ivs_encoder_configuration" {
  cloudformation_type_name = "AWS::IVS::EncoderConfiguration"
}

resource_schema "aws_ivs_ingest_configuration" {
  cloudformation_type_name = "AWS::IVS::IngestConfiguration"
}

resource_schema "aws_ivs_playback_key_pair" {
  cloudformation_type_name = "AWS::IVS::PlaybackKeyPair"
}

resource_schema "aws_ivs_playback_restriction_policy" {
  cloudformation_type_name = "AWS::IVS::PlaybackRestrictionPolicy"
}

resource_schema "aws_ivs_public_key" {
  cloudformation_type_name = "AWS::IVS::PublicKey"
}

resource_schema "aws_ivs_recording_configuration" {
  cloudformation_type_name = "AWS::IVS::RecordingConfiguration"
}

resource_schema "aws_ivs_stage" {
  cloudformation_type_name = "AWS::IVS::Stage"
}

resource_schema "aws_ivs_storage_configuration" {
  cloudformation_type_name = "AWS::IVS::StorageConfiguration"
}

resource_schema "aws_ivs_stream_key" {
  cloudformation_type_name               = "AWS::IVS::StreamKey"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ivschat_logging_configuration" {
  cloudformation_type_name = "AWS::IVSChat::LoggingConfiguration"
}

resource_schema "aws_ivschat_room" {
  cloudformation_type_name = "AWS::IVSChat::Room"
}

resource_schema "aws_identitystore_group" {
  cloudformation_type_name               = "AWS::IdentityStore::Group"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_identitystore_group_membership" {
  cloudformation_type_name               = "AWS::IdentityStore::GroupMembership"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_identitystore_user" {
  cloudformation_type_name               = "AWS::IdentityStore::User"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_imagebuilder_component" {
  cloudformation_type_name               = "AWS::ImageBuilder::Component"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_imagebuilder_container_recipe" {
  cloudformation_type_name = "AWS::ImageBuilder::ContainerRecipe"
}

resource_schema "aws_imagebuilder_distribution_configuration" {
  cloudformation_type_name = "AWS::ImageBuilder::DistributionConfiguration"
}

resource_schema "aws_imagebuilder_image" {
  cloudformation_type_name               = "AWS::ImageBuilder::Image"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_imagebuilder_image_pipeline" {
  cloudformation_type_name = "AWS::ImageBuilder::ImagePipeline"
}

resource_schema "aws_imagebuilder_image_recipe" {
  cloudformation_type_name = "AWS::ImageBuilder::ImageRecipe"
}

resource_schema "aws_imagebuilder_infrastructure_configuration" {
  cloudformation_type_name = "AWS::ImageBuilder::InfrastructureConfiguration"
}

resource_schema "aws_imagebuilder_lifecycle_policy" {
  cloudformation_type_name = "AWS::ImageBuilder::LifecyclePolicy"
}

resource_schema "aws_imagebuilder_workflow" {
  cloudformation_type_name               = "AWS::ImageBuilder::Workflow"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_inspector_assessment_target" {
  cloudformation_type_name = "AWS::Inspector::AssessmentTarget"
}

resource_schema "aws_inspector_assessment_template" {
  cloudformation_type_name = "AWS::Inspector::AssessmentTemplate"
}

resource_schema "aws_inspector_resource_group" {
  cloudformation_type_name               = "AWS::Inspector::ResourceGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_inspectorv2_cis_scan_configuration" {
  cloudformation_type_name = "AWS::InspectorV2::CisScanConfiguration"
}

resource_schema "aws_inspectorv2_code_security_integration" {
  cloudformation_type_name = "AWS::InspectorV2::CodeSecurityIntegration"
}

resource_schema "aws_inspectorv2_code_security_scan_configuration" {
  cloudformation_type_name = "AWS::InspectorV2::CodeSecurityScanConfiguration"
}

resource_schema "aws_inspectorv2_connector" {
  cloudformation_type_name = "AWS::InspectorV2::Connector"
}

resource_schema "aws_inspectorv2_filter" {
  cloudformation_type_name = "AWS::InspectorV2::Filter"
}

resource_schema "aws_interconnect_connection" {
  cloudformation_type_name = "AWS::Interconnect::Connection"
}

resource_schema "aws_internetmonitor_monitor" {
  cloudformation_type_name = "AWS::InternetMonitor::Monitor"
}

resource_schema "aws_invoicing_invoice_unit" {
  cloudformation_type_name = "AWS::Invoicing::InvoiceUnit"
}

resource_schema "aws_invoicing_procurement_portal_preference" {
  cloudformation_type_name = "AWS::Invoicing::ProcurementPortalPreference"
}

resource_schema "aws_iot_account_audit_configuration" {
  cloudformation_type_name = "AWS::IoT::AccountAuditConfiguration"
}

resource_schema "aws_iot_authorizer" {
  cloudformation_type_name = "AWS::IoT::Authorizer"
}

resource_schema "aws_iot_billing_group" {
  cloudformation_type_name = "AWS::IoT::BillingGroup"
}

resource_schema "aws_iot_ca_certificate" {
  cloudformation_type_name = "AWS::IoT::CACertificate"
}

resource_schema "aws_iot_certificate" {
  cloudformation_type_name = "AWS::IoT::Certificate"
}

resource_schema "aws_iot_certificate_provider" {
  cloudformation_type_name = "AWS::IoT::CertificateProvider"
}

resource_schema "aws_iot_command" {
  cloudformation_type_name = "AWS::IoT::Command"
}

resource_schema "aws_iot_custom_metric" {
  cloudformation_type_name = "AWS::IoT::CustomMetric"
}

resource_schema "aws_iot_dimension" {
  cloudformation_type_name = "AWS::IoT::Dimension"
}

resource_schema "aws_iot_domain_configuration" {
  cloudformation_type_name = "AWS::IoT::DomainConfiguration"
}

resource_schema "aws_iot_encryption_configuration" {
  cloudformation_type_name = "AWS::IoT::EncryptionConfiguration"
}

resource_schema "aws_iot_fleet_metric" {
  cloudformation_type_name = "AWS::IoT::FleetMetric"
}

resource_schema "aws_iot_job" {
  cloudformation_type_name = "AWS::IoT::Job"
}

resource_schema "aws_iot_job_template" {
  cloudformation_type_name = "AWS::IoT::JobTemplate"
}

resource_schema "aws_iot_logging" {
  cloudformation_type_name = "AWS::IoT::Logging"
}

resource_schema "aws_iot_mitigation_action" {
  cloudformation_type_name = "AWS::IoT::MitigationAction"
}

resource_schema "aws_iot_ota_update" {
  cloudformation_type_name = "AWS::IoT::OTAUpdate"
}

resource_schema "aws_iot_policy" {
  cloudformation_type_name = "AWS::IoT::Policy"
}

resource_schema "aws_iot_policy_principal_attachment" {
  cloudformation_type_name               = "AWS::IoT::PolicyPrincipalAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iot_provisioning_template" {
  cloudformation_type_name = "AWS::IoT::ProvisioningTemplate"
}

resource_schema "aws_iot_resource_specific_logging" {
  cloudformation_type_name = "AWS::IoT::ResourceSpecificLogging"
}

resource_schema "aws_iot_role_alias" {
  cloudformation_type_name = "AWS::IoT::RoleAlias"
}

resource_schema "aws_iot_scheduled_audit" {
  cloudformation_type_name = "AWS::IoT::ScheduledAudit"
}

resource_schema "aws_iot_security_profile" {
  cloudformation_type_name = "AWS::IoT::SecurityProfile"
}

resource_schema "aws_iot_software_package" {
  cloudformation_type_name = "AWS::IoT::SoftwarePackage"
}

resource_schema "aws_iot_software_package_version" {
  cloudformation_type_name = "AWS::IoT::SoftwarePackageVersion"
}

resource_schema "aws_iot_stream" {
  cloudformation_type_name = "AWS::IoT::Stream"
}

resource_schema "aws_iot_thing" {
  cloudformation_type_name = "AWS::IoT::Thing"
}

resource_schema "aws_iot_thing_group" {
  cloudformation_type_name = "AWS::IoT::ThingGroup"
}

resource_schema "aws_iot_thing_principal_attachment" {
  cloudformation_type_name               = "AWS::IoT::ThingPrincipalAttachment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iot_thing_type" {
  cloudformation_type_name = "AWS::IoT::ThingType"
}

resource_schema "aws_iot_topic_rule" {
  cloudformation_type_name = "AWS::IoT::TopicRule"
}

resource_schema "aws_iot_topic_rule_destination" {
  cloudformation_type_name = "AWS::IoT::TopicRuleDestination"
}

resource_schema "aws_iotanalytics_channel" {
  cloudformation_type_name = "AWS::IoTAnalytics::Channel"
}

resource_schema "aws_iotanalytics_dataset" {
  cloudformation_type_name = "AWS::IoTAnalytics::Dataset"
}

resource_schema "aws_iotanalytics_datastore" {
  cloudformation_type_name = "AWS::IoTAnalytics::Datastore"
}

resource_schema "aws_iotanalytics_pipeline" {
  cloudformation_type_name = "AWS::IoTAnalytics::Pipeline"
}

resource_schema "aws_iotcoredeviceadvisor_suite_definition" {
  cloudformation_type_name = "AWS::IoTCoreDeviceAdvisor::SuiteDefinition"
}

resource_schema "aws_iotevents_alarm_model" {
  cloudformation_type_name = "AWS::IoTEvents::AlarmModel"
  frozen_reason            = "manual: withdrawn from AWS, pending major-version removal"
  frozen_since             = "2026-12-03"
  non_provisionable        = true
}

resource_schema "aws_iotevents_detector_model" {
  cloudformation_type_name = "AWS::IoTEvents::DetectorModel"
  frozen_reason            = "manual: withdrawn from AWS, pending major-version removal"
  frozen_since             = "2026-12-03"
}

resource_schema "aws_iotevents_input" {
  cloudformation_type_name = "AWS::IoTEvents::Input"
  frozen_reason            = "manual: withdrawn from AWS, pending major-version removal"
  frozen_since             = "2026-12-03"
}

resource_schema "aws_iotfleethub_application" {
  cloudformation_type_name = "AWS::IoTFleetHub::Application"
  frozen_since             = "2022-02-18"
  frozen_reason            = "manual: withdrawn from AWS (TypeNotFoundException, service EOL), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2948)"
}

resource_schema "aws_iotfleetwise_campaign" {
  cloudformation_type_name = "AWS::IoTFleetWise::Campaign"
}

resource_schema "aws_iotfleetwise_decoder_manifest" {
  cloudformation_type_name = "AWS::IoTFleetWise::DecoderManifest"
  frozen_since             = "2024-08-08"

  # Suppression Reason: NetworkInterfaces is of unsupported type: list of ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1515
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: NetworkInterfaces is of unsupported type: list of"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: NetworkInterfaces is of unsupported type: list of"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  frozen_reason                            = "manual: schema frozen; newer bytes fail — NetworkInterfaces is of unsupported type: list of \"\" (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/1515)"
}

resource_schema "aws_iotfleetwise_fleet" {
  cloudformation_type_name = "AWS::IoTFleetWise::Fleet"
}

resource_schema "aws_iotfleetwise_model_manifest" {
  cloudformation_type_name = "AWS::IoTFleetWise::ModelManifest"
}

resource_schema "aws_iotfleetwise_signal_catalog" {
  cloudformation_type_name = "AWS::IoTFleetWise::SignalCatalog"
}

resource_schema "aws_iotfleetwise_state_template" {
  cloudformation_type_name = "AWS::IoTFleetWise::StateTemplate"
}

resource_schema "aws_iotfleetwise_vehicle" {
  cloudformation_type_name = "AWS::IoTFleetWise::Vehicle"
}

resource_schema "aws_iotsecuretunneling_tunnel" {
  cloudformation_type_name = "AWS::IoTSecureTunneling::Tunnel"
}

resource_schema "aws_iotsitewise_access_policy" {
  cloudformation_type_name = "AWS::IoTSiteWise::AccessPolicy"
}

resource_schema "aws_iotsitewise_application" {
  cloudformation_type_name = "AWS::IoTSiteWise::Application"
}

resource_schema "aws_iotsitewise_asset" {
  cloudformation_type_name = "AWS::IoTSiteWise::Asset"
}

resource_schema "aws_iotsitewise_asset_model" {
  cloudformation_type_name = "AWS::IoTSiteWise::AssetModel"
}

resource_schema "aws_iotsitewise_computation_model" {
  cloudformation_type_name = "AWS::IoTSiteWise::ComputationModel"

  # Stack overflow
  # Ref: https://github.com/hashicorp/terraform-provider-awscc/issues/2737
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_iotsitewise_dashboard" {
  cloudformation_type_name = "AWS::IoTSiteWise::Dashboard"
}

resource_schema "aws_iotsitewise_dataset" {
  cloudformation_type_name = "AWS::IoTSiteWise::Dataset"
}

resource_schema "aws_iotsitewise_gateway" {
  cloudformation_type_name = "AWS::IoTSiteWise::Gateway"
}

resource_schema "aws_iotsitewise_pipeline" {
  cloudformation_type_name               = "AWS::IoTSiteWise::Pipeline"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iotsitewise_portal" {
  cloudformation_type_name = "AWS::IoTSiteWise::Portal"
}

resource_schema "aws_iotsitewise_project" {
  cloudformation_type_name = "AWS::IoTSiteWise::Project"
}

resource_schema "aws_iotsitewise_task" {
  cloudformation_type_name               = "AWS::IoTSiteWise::Task"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iotsitewise_workspace" {
  cloudformation_type_name = "AWS::IoTSiteWise::Workspace"
}

resource_schema "aws_iottwinmaker_component_type" {
  cloudformation_type_name               = "AWS::IoTTwinMaker::ComponentType"
  suppress_plural_data_source_generation = true

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_iottwinmaker_entity" {
  cloudformation_type_name               = "AWS::IoTTwinMaker::Entity"
  suppress_plural_data_source_generation = true

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_iottwinmaker_scene" {
  cloudformation_type_name               = "AWS::IoTTwinMaker::Scene"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iottwinmaker_sync_job" {
  cloudformation_type_name               = "AWS::IoTTwinMaker::SyncJob"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_iottwinmaker_workspace" {
  cloudformation_type_name = "AWS::IoTTwinMaker::Workspace"
}

resource_schema "aws_iotwireless_destination" {
  cloudformation_type_name = "AWS::IoTWireless::Destination"
}

resource_schema "aws_iotwireless_device_profile" {
  cloudformation_type_name = "AWS::IoTWireless::DeviceProfile"
}

resource_schema "aws_iotwireless_fuota_task" {
  cloudformation_type_name = "AWS::IoTWireless::FuotaTask"
}

resource_schema "aws_iotwireless_multicast_group" {
  cloudformation_type_name = "AWS::IoTWireless::MulticastGroup"
}

resource_schema "aws_iotwireless_network_analyzer_configuration" {
  cloudformation_type_name = "AWS::IoTWireless::NetworkAnalyzerConfiguration"
}

resource_schema "aws_iotwireless_partner_account" {
  cloudformation_type_name = "AWS::IoTWireless::PartnerAccount"
}

resource_schema "aws_iotwireless_service_profile" {
  cloudformation_type_name = "AWS::IoTWireless::ServiceProfile"
}

resource_schema "aws_iotwireless_task_definition" {
  cloudformation_type_name = "AWS::IoTWireless::TaskDefinition"
}

resource_schema "aws_iotwireless_wireless_device" {
  cloudformation_type_name = "AWS::IoTWireless::WirelessDevice"
}

resource_schema "aws_iotwireless_wireless_device_import_task" {
  cloudformation_type_name = "AWS::IoTWireless::WirelessDeviceImportTask"
}

resource_schema "aws_iotwireless_wireless_gateway" {
  cloudformation_type_name = "AWS::IoTWireless::WirelessGateway"
}

resource_schema "aws_kms_alias" {
  cloudformation_type_name = "AWS::KMS::Alias"
}

resource_schema "aws_kms_key" {
  cloudformation_type_name = "AWS::KMS::Key"
}

resource_schema "aws_kms_replica_key" {
  cloudformation_type_name = "AWS::KMS::ReplicaKey"
}

resource_schema "aws_kafkaconnect_connector" {
  cloudformation_type_name = "AWS::KafkaConnect::Connector"
}

resource_schema "aws_kafkaconnect_custom_plugin" {
  cloudformation_type_name = "AWS::KafkaConnect::CustomPlugin"
}

resource_schema "aws_kafkaconnect_worker_configuration" {
  cloudformation_type_name = "AWS::KafkaConnect::WorkerConfiguration"
}

resource_schema "aws_kendra_data_source" {
  cloudformation_type_name = "AWS::Kendra::DataSource"
}

resource_schema "aws_kendra_faq" {
  cloudformation_type_name = "AWS::Kendra::Faq"
}

resource_schema "aws_kendra_featured_results_set" {
  cloudformation_type_name               = "AWS::Kendra::FeaturedResultsSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_kendra_index" {
  cloudformation_type_name = "AWS::Kendra::Index"
}

resource_schema "aws_kendra_query_suggestions_block_list" {
  cloudformation_type_name               = "AWS::Kendra::QuerySuggestionsBlockList"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_kendra_thesaurus" {
  cloudformation_type_name               = "AWS::Kendra::Thesaurus"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_kendraranking_execution_plan" {
  cloudformation_type_name = "AWS::KendraRanking::ExecutionPlan"
}

resource_schema "aws_kinesis_channel" {
  cloudformation_type_name = "AWS::Kinesis::Channel"
}

resource_schema "aws_kinesis_queue" {
  cloudformation_type_name = "AWS::Kinesis::Queue"
}

resource_schema "aws_kinesis_resource_policy" {
  cloudformation_type_name               = "AWS::Kinesis::ResourcePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_kinesis_stream" {
  cloudformation_type_name = "AWS::Kinesis::Stream"
}

resource_schema "aws_kinesis_stream_consumer" {
  cloudformation_type_name = "AWS::Kinesis::StreamConsumer"
}

resource_schema "aws_kinesisanalyticsv2_application" {
  cloudformation_type_name = "AWS::KinesisAnalyticsV2::Application"
}

resource_schema "aws_kinesisanalyticsv2_snapshot" {
  cloudformation_type_name = "AWS::KinesisAnalyticsV2::Snapshot"
}

resource_schema "aws_kinesisfirehose_delivery_stream" {
  cloudformation_type_name = "AWS::KinesisFirehose::DeliveryStream"
}

resource_schema "aws_kinesisvideo_signaling_channel" {
  cloudformation_type_name               = "AWS::KinesisVideo::SignalingChannel"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_kinesisvideo_stream" {
  cloudformation_type_name               = "AWS::KinesisVideo::Stream"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_lakeformation_data_cells_filter" {
  cloudformation_type_name = "AWS::LakeFormation::DataCellsFilter"
}

resource_schema "aws_lakeformation_principal_permissions" {
  cloudformation_type_name               = "AWS::LakeFormation::PrincipalPermissions"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lakeformation_resource" {
  cloudformation_type_name = "AWS::LakeFormation::Resource"
}

resource_schema "aws_lakeformation_tag" {
  cloudformation_type_name = "AWS::LakeFormation::Tag"
}

resource_schema "aws_lakeformation_tag_association" {
  cloudformation_type_name               = "AWS::LakeFormation::TagAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_alias" {
  cloudformation_type_name               = "AWS::Lambda::Alias"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_capacity_provider" {
  cloudformation_type_name = "AWS::Lambda::CapacityProvider"
}

resource_schema "aws_lambda_code_signing_config" {
  cloudformation_type_name = "AWS::Lambda::CodeSigningConfig"
}

resource_schema "aws_lambda_event_invoke_config" {
  cloudformation_type_name               = "AWS::Lambda::EventInvokeConfig"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_event_source_mapping" {
  cloudformation_type_name = "AWS::Lambda::EventSourceMapping"
}

resource_schema "aws_lambda_function" {
  cloudformation_type_name = "AWS::Lambda::Function"
  frozen_since             = "2026-07-01"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_Lambda_Function.json
  # Suppression Reason: KmsKeyArn overwrites KMSKeyArn for Terraform attribute kms_key_arn.
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/3229
  frozen_reason = "manual: KmsKeyArn overwrites KMSKeyArn for Terraform attribute kms_key_arn. Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/3229"
}

resource_schema "aws_lambda_layer_version" {
  cloudformation_type_name = "AWS::Lambda::LayerVersion"
}

resource_schema "aws_lambda_layer_version_permission" {
  cloudformation_type_name = "AWS::Lambda::LayerVersionPermission"
}

resource_schema "aws_lambda_microvm_image" {
  cloudformation_type_name = "AWS::Lambda::MicrovmImage"
}

resource_schema "aws_lambda_network_connector" {
  cloudformation_type_name = "AWS::Lambda::NetworkConnector"
}

resource_schema "aws_lambda_permission" {
  cloudformation_type_name               = "AWS::Lambda::Permission"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_resource_policy" {
  cloudformation_type_name               = "AWS::Lambda::ResourcePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_runtime" {
  cloudformation_type_name = "AWS::Lambda::Runtime"
}

resource_schema "aws_lambda_runtime_alias" {
  cloudformation_type_name               = "AWS::Lambda::RuntimeAlias"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_runtime_version" {
  cloudformation_type_name               = "AWS::Lambda::RuntimeVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_url" {
  cloudformation_type_name               = "AWS::Lambda::Url"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_version" {
  cloudformation_type_name               = "AWS::Lambda::Version"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_web_function" {
  cloudformation_type_name = "AWS::Lambda::WebFunction"
}

resource_schema "aws_lambda_web_function_endpoint" {
  cloudformation_type_name               = "AWS::Lambda::WebFunctionEndpoint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_lambda_web_function_revision" {
  cloudformation_type_name               = "AWS::Lambda::WebFunctionRevision"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_launchwizard_deployment" {
  cloudformation_type_name = "AWS::LaunchWizard::Deployment"
}

resource_schema "aws_lex_bot" {
  cloudformation_type_name = "AWS::Lex::Bot"
  frozen_since             = "2023-02-09"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_Lex_Bot.json
  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  frozen_reason = "manual: Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95"
}

resource_schema "aws_lex_bot_alias" {
  cloudformation_type_name = "AWS::Lex::BotAlias"
}

resource_schema "aws_lex_bot_version" {
  cloudformation_type_name = "AWS::Lex::BotVersion"
}

resource_schema "aws_lex_resource_policy" {
  cloudformation_type_name = "AWS::Lex::ResourcePolicy"
}

resource_schema "aws_licensemanager_grant" {
  cloudformation_type_name = "AWS::LicenseManager::Grant"
}

resource_schema "aws_licensemanager_license" {
  cloudformation_type_name = "AWS::LicenseManager::License"
}

resource_schema "aws_licensemanager_license_asset_group" {
  cloudformation_type_name = "AWS::LicenseManager::LicenseAssetGroup"
}

resource_schema "aws_licensemanager_license_asset_rule_set" {
  cloudformation_type_name = "AWS::LicenseManager::LicenseAssetRuleSet"
}

resource_schema "aws_licensemanager_license_configuration" {
  cloudformation_type_name = "AWS::LicenseManager::LicenseConfiguration"
}

resource_schema "aws_licensemanager_report_generator" {
  cloudformation_type_name = "AWS::LicenseManager::ReportGenerator"
}

resource_schema "aws_licensemanagerlinuxsubscriptions_subscription_provider" {
  cloudformation_type_name = "AWS::LicenseManagerLinuxSubscriptions::SubscriptionProvider"
}

resource_schema "aws_licensemanagerusersubscriptions_license_server_endpoint" {
  cloudformation_type_name = "AWS::LicenseManagerUserSubscriptions::LicenseServerEndpoint"
}

resource_schema "aws_lightsail_alarm" {
  cloudformation_type_name = "AWS::Lightsail::Alarm"
}

resource_schema "aws_lightsail_bucket" {
  cloudformation_type_name = "AWS::Lightsail::Bucket"
}

resource_schema "aws_lightsail_certificate" {
  cloudformation_type_name = "AWS::Lightsail::Certificate"
}

resource_schema "aws_lightsail_contact_method" {
  cloudformation_type_name = "AWS::Lightsail::ContactMethod"
}

resource_schema "aws_lightsail_container" {
  cloudformation_type_name = "AWS::Lightsail::Container"
}

resource_schema "aws_lightsail_database" {
  cloudformation_type_name = "AWS::Lightsail::Database"
}

resource_schema "aws_lightsail_database_snapshot" {
  cloudformation_type_name = "AWS::Lightsail::DatabaseSnapshot"
}

resource_schema "aws_lightsail_disk" {
  cloudformation_type_name = "AWS::Lightsail::Disk"
}

resource_schema "aws_lightsail_disk_snapshot" {
  cloudformation_type_name = "AWS::Lightsail::DiskSnapshot"
}

resource_schema "aws_lightsail_distribution" {
  cloudformation_type_name = "AWS::Lightsail::Distribution"
}

resource_schema "aws_lightsail_domain" {
  cloudformation_type_name = "AWS::Lightsail::Domain"
}

resource_schema "aws_lightsail_instance" {
  cloudformation_type_name = "AWS::Lightsail::Instance"
}

resource_schema "aws_lightsail_instance_snapshot" {
  cloudformation_type_name = "AWS::Lightsail::InstanceSnapshot"
}

resource_schema "aws_lightsail_key_pair" {
  cloudformation_type_name = "AWS::Lightsail::KeyPair"
}

resource_schema "aws_lightsail_load_balancer" {
  cloudformation_type_name = "AWS::Lightsail::LoadBalancer"
}

resource_schema "aws_lightsail_load_balancer_tls_certificate" {
  cloudformation_type_name = "AWS::Lightsail::LoadBalancerTlsCertificate"
}

resource_schema "aws_lightsail_static_ip" {
  cloudformation_type_name = "AWS::Lightsail::StaticIp"
}

resource_schema "aws_location_api_key" {
  cloudformation_type_name = "AWS::Location::APIKey"
}

resource_schema "aws_location_geofence_collection" {
  cloudformation_type_name = "AWS::Location::GeofenceCollection"
}

resource_schema "aws_location_map" {
  cloudformation_type_name = "AWS::Location::Map"
}

resource_schema "aws_location_place_index" {
  cloudformation_type_name = "AWS::Location::PlaceIndex"
}

resource_schema "aws_location_route_calculator" {
  cloudformation_type_name = "AWS::Location::RouteCalculator"
}

resource_schema "aws_location_tracker" {
  cloudformation_type_name = "AWS::Location::Tracker"
}

resource_schema "aws_location_tracker_consumer" {
  cloudformation_type_name = "AWS::Location::TrackerConsumer"
}

resource_schema "aws_logs_account_policy" {
  cloudformation_type_name               = "AWS::Logs::AccountPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_logs_delivery" {
  cloudformation_type_name = "AWS::Logs::Delivery"
}

resource_schema "aws_logs_delivery_destination" {
  cloudformation_type_name = "AWS::Logs::DeliveryDestination"
}

resource_schema "aws_logs_delivery_source" {
  cloudformation_type_name = "AWS::Logs::DeliverySource"
}

resource_schema "aws_logs_destination" {
  cloudformation_type_name = "AWS::Logs::Destination"
}

resource_schema "aws_logs_integration" {
  cloudformation_type_name = "AWS::Logs::Integration"
}

resource_schema "aws_logs_log_anomaly_detector" {
  cloudformation_type_name = "AWS::Logs::LogAnomalyDetector"
}

resource_schema "aws_logs_log_group" {
  cloudformation_type_name = "AWS::Logs::LogGroup"
  frozen_since             = "2024-04-04"
  frozen_reason            = "manual: schema pinned at last-good bytes (frozen 2024-04-04) to avoid a log group Arn regression — the read stores an invalid \":*\"-suffixed Arn (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/1028)"
}

resource_schema "aws_logs_log_stream" {
  cloudformation_type_name               = "AWS::Logs::LogStream"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_logs_metric_filter" {
  cloudformation_type_name = "AWS::Logs::MetricFilter"
}

resource_schema "aws_logs_query_definition" {
  cloudformation_type_name = "AWS::Logs::QueryDefinition"
}

resource_schema "aws_logs_resource_policy" {
  cloudformation_type_name = "AWS::Logs::ResourcePolicy"
}

resource_schema "aws_logs_scheduled_query" {
  cloudformation_type_name = "AWS::Logs::ScheduledQuery"
}

resource_schema "aws_logs_storage_tier_policy" {
  cloudformation_type_name = "AWS::Logs::StorageTierPolicy"
}

resource_schema "aws_logs_subscription_filter" {
  cloudformation_type_name               = "AWS::Logs::SubscriptionFilter"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_logs_transformer" {
  cloudformation_type_name = "AWS::Logs::Transformer"

  # Suppression Reason: TransformerConfig/Csv/Columns is of unsupported type: list of ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1515
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_lookoutequipment_inference_scheduler" {
  cloudformation_type_name = "AWS::LookoutEquipment::InferenceScheduler"
}

resource_schema "aws_lookoutmetrics_alert" {
  cloudformation_type_name = "AWS::LookoutMetrics::Alert"
  frozen_since             = "2022-02-18"
  frozen_reason            = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2947)"
}

resource_schema "aws_lookoutmetrics_anomaly_detector" {
  cloudformation_type_name = "AWS::LookoutMetrics::AnomalyDetector"
  frozen_since             = "2022-02-18"
  frozen_reason            = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2947)"
}

resource_schema "aws_lookoutvision_project" {
  cloudformation_type_name = "AWS::LookoutVision::Project"
  frozen_reason            = "manual: withdrawn from AWS, pending major-version removal"
  frozen_since             = "2026-10-28"
}

resource_schema "aws_m2_application" {
  cloudformation_type_name = "AWS::M2::Application"
}

resource_schema "aws_m2_deployment" {
  cloudformation_type_name               = "AWS::M2::Deployment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_m2_environment" {
  cloudformation_type_name = "AWS::M2::Environment"
}

resource_schema "aws_mgn_application" {
  cloudformation_type_name = "AWS::MGN::Application"
}

resource_schema "aws_mgn_connector" {
  cloudformation_type_name = "AWS::MGN::Connector"
}

resource_schema "aws_mgn_launch_configuration_template" {
  cloudformation_type_name                 = "AWS::MGN::LaunchConfigurationTemplate"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "generation_failed: emitting schema code: PostLaunchActions/SsmDocuments/Parameters is of unsupported type: key-value map of list of object"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: PostLaunchActions/SsmDocuments/Parameters is of unsupported type: key-value map of list of object"
}

resource_schema "aws_mgn_network_migration_definition" {
  cloudformation_type_name = "AWS::MGN::NetworkMigrationDefinition"
}

resource_schema "aws_mgn_replication_configuration_template" {
  cloudformation_type_name = "AWS::MGN::ReplicationConfigurationTemplate"
}

resource_schema "aws_mgn_wave" {
  cloudformation_type_name = "AWS::MGN::Wave"
}

resource_schema "aws_mpa_approval_team" {
  cloudformation_type_name = "AWS::MPA::ApprovalTeam"

  # Suppression Reason: Policies is of unsupported type: set of ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1510
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Policies is of unsupported type: set of"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Policies is of unsupported type: set of"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_mpa_identity_source" {
  cloudformation_type_name = "AWS::MPA::IdentitySource"
}

resource_schema "aws_msk_batch_scram_secret" {
  cloudformation_type_name               = "AWS::MSK::BatchScramSecret"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_msk_channel" {
  cloudformation_type_name = "AWS::MSK::Channel"
}

resource_schema "aws_msk_cluster" {
  cloudformation_type_name = "AWS::MSK::Cluster"
}

resource_schema "aws_msk_cluster_policy" {
  cloudformation_type_name               = "AWS::MSK::ClusterPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_msk_configuration" {
  cloudformation_type_name = "AWS::MSK::Configuration"
}

resource_schema "aws_msk_replicator" {
  cloudformation_type_name = "AWS::MSK::Replicator"
}

resource_schema "aws_msk_serverless_cluster" {
  cloudformation_type_name = "AWS::MSK::ServerlessCluster"
}

resource_schema "aws_msk_topic" {
  cloudformation_type_name = "AWS::MSK::Topic"
}

resource_schema "aws_msk_vpc_connection" {
  cloudformation_type_name = "AWS::MSK::VpcConnection"
}

resource_schema "aws_mwaa_environment" {
  cloudformation_type_name = "AWS::MWAA::Environment"
}

resource_schema "aws_mwaaserverless_workflow" {
  cloudformation_type_name = "AWS::MWAAServerless::Workflow"
}

resource_schema "aws_macie_allow_list" {
  cloudformation_type_name = "AWS::Macie::AllowList"
}

resource_schema "aws_macie_custom_data_identifier" {
  cloudformation_type_name = "AWS::Macie::CustomDataIdentifier"
}

resource_schema "aws_macie_findings_filter" {
  cloudformation_type_name = "AWS::Macie::FindingsFilter"
}

resource_schema "aws_macie_member" {
  cloudformation_type_name = "AWS::Macie::Member"
}

resource_schema "aws_macie_session" {
  cloudformation_type_name = "AWS::Macie::Session"
}

resource_schema "aws_managedblockchain_accessor" {
  cloudformation_type_name = "AWS::ManagedBlockchain::Accessor"
}

resource_schema "aws_mediaconnect_bridge" {
  cloudformation_type_name = "AWS::MediaConnect::Bridge"
}

resource_schema "aws_mediaconnect_bridge_output" {
  cloudformation_type_name               = "AWS::MediaConnect::BridgeOutput"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediaconnect_bridge_source" {
  cloudformation_type_name               = "AWS::MediaConnect::BridgeSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediaconnect_destination_endpoint" {
  cloudformation_type_name = "AWS::MediaConnect::DestinationEndpoint"
}

resource_schema "aws_mediaconnect_flow" {
  cloudformation_type_name = "AWS::MediaConnect::Flow"
  frozen_since             = "2025-02-26"
  frozen_reason            = "manual: schema pinned at last-good bytes (frozen 2025-02-26); newer upstream refresh held back; original trigger not recorded in-tree"
}

resource_schema "aws_mediaconnect_flow_entitlement" {
  cloudformation_type_name = "AWS::MediaConnect::FlowEntitlement"
}

resource_schema "aws_mediaconnect_flow_media_stream" {
  cloudformation_type_name               = "AWS::MediaConnect::FlowMediaStream"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediaconnect_flow_output" {
  cloudformation_type_name = "AWS::MediaConnect::FlowOutput"
}

resource_schema "aws_mediaconnect_flow_source" {
  cloudformation_type_name = "AWS::MediaConnect::FlowSource"
}

resource_schema "aws_mediaconnect_flow_vpc_interface" {
  cloudformation_type_name               = "AWS::MediaConnect::FlowVpcInterface"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediaconnect_gateway" {
  cloudformation_type_name = "AWS::MediaConnect::Gateway"
}

resource_schema "aws_mediaconnect_router_input" {
  cloudformation_type_name = "AWS::MediaConnect::RouterInput"
}

resource_schema "aws_mediaconnect_router_network_interface" {
  cloudformation_type_name = "AWS::MediaConnect::RouterNetworkInterface"
}

resource_schema "aws_mediaconnect_router_output" {
  cloudformation_type_name = "AWS::MediaConnect::RouterOutput"
}

resource_schema "aws_mediaconnect_source_endpoint" {
  cloudformation_type_name = "AWS::MediaConnect::SourceEndpoint"
}

resource_schema "aws_mediaconvert_certificate_association" {
  cloudformation_type_name = "AWS::MediaConvert::CertificateAssociation"
}

resource_schema "aws_mediaconvert_job_template" {
  cloudformation_type_name = "AWS::MediaConvert::JobTemplate"
}

resource_schema "aws_mediaconvert_preset" {
  cloudformation_type_name = "AWS::MediaConvert::Preset"
}

resource_schema "aws_mediaconvert_queue" {
  cloudformation_type_name = "AWS::MediaConvert::Queue"
}

resource_schema "aws_medialive_channel_placement_group" {
  cloudformation_type_name               = "AWS::MediaLive::ChannelPlacementGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_medialive_cloudwatch_alarm_template" {
  cloudformation_type_name = "AWS::MediaLive::CloudWatchAlarmTemplate"
}

resource_schema "aws_medialive_cloudwatch_alarm_template_group" {
  cloudformation_type_name = "AWS::MediaLive::CloudWatchAlarmTemplateGroup"
}

resource_schema "aws_medialive_cluster" {
  cloudformation_type_name = "AWS::MediaLive::Cluster"
}

resource_schema "aws_medialive_event_bridge_rule_template" {
  cloudformation_type_name = "AWS::MediaLive::EventBridgeRuleTemplate"
}

resource_schema "aws_medialive_event_bridge_rule_template_group" {
  cloudformation_type_name = "AWS::MediaLive::EventBridgeRuleTemplateGroup"
}

resource_schema "aws_medialive_input" {
  cloudformation_type_name   = "AWS::MediaLive::Input"
  path_aware_attribute_names = true
}

resource_schema "aws_medialive_input_security_group" {
  cloudformation_type_name = "AWS::MediaLive::InputSecurityGroup"
}

resource_schema "aws_medialive_multiplex" {
  cloudformation_type_name = "AWS::MediaLive::Multiplex"
}

resource_schema "aws_medialive_multiplexprogram" {
  cloudformation_type_name               = "AWS::MediaLive::Multiplexprogram"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_medialive_network" {
  cloudformation_type_name = "AWS::MediaLive::Network"
}

resource_schema "aws_medialive_node" {
  cloudformation_type_name               = "AWS::MediaLive::Node"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_medialive_sdi_source" {
  cloudformation_type_name = "AWS::MediaLive::SdiSource"
}

resource_schema "aws_medialive_signal_map" {
  cloudformation_type_name = "AWS::MediaLive::SignalMap"
}

resource_schema "aws_mediapackage_asset" {
  cloudformation_type_name = "AWS::MediaPackage::Asset"
}

resource_schema "aws_mediapackage_channel" {
  cloudformation_type_name = "AWS::MediaPackage::Channel"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_mediapackage_origin_endpoint" {
  cloudformation_type_name = "AWS::MediaPackage::OriginEndpoint"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_mediapackage_packaging_configuration" {
  cloudformation_type_name = "AWS::MediaPackage::PackagingConfiguration"
}

resource_schema "aws_mediapackage_packaging_group" {
  cloudformation_type_name = "AWS::MediaPackage::PackagingGroup"
}

resource_schema "aws_mediapackagev2_channel" {
  cloudformation_type_name               = "AWS::MediaPackageV2::Channel"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediapackagev2_channel_group" {
  cloudformation_type_name = "AWS::MediaPackageV2::ChannelGroup"
}

resource_schema "aws_mediapackagev2_channel_policy" {
  cloudformation_type_name               = "AWS::MediaPackageV2::ChannelPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediapackagev2_origin_endpoint" {
  cloudformation_type_name               = "AWS::MediaPackageV2::OriginEndpoint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediapackagev2_origin_endpoint_policy" {
  cloudformation_type_name               = "AWS::MediaPackageV2::OriginEndpointPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediatailor_channel" {
  cloudformation_type_name = "AWS::MediaTailor::Channel"
}

resource_schema "aws_mediatailor_channel_policy" {
  cloudformation_type_name               = "AWS::MediaTailor::ChannelPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediatailor_function" {
  cloudformation_type_name = "AWS::MediaTailor::Function"
}

resource_schema "aws_mediatailor_live_source" {
  cloudformation_type_name               = "AWS::MediaTailor::LiveSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediatailor_playback_configuration" {
  cloudformation_type_name = "AWS::MediaTailor::PlaybackConfiguration"

  # Suppression Reason: ConfigurationAliases is of unsupported type: ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1506
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: ConfigurationAliases is of unsupported type: key-value map of undefined schema"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: ConfigurationAliases is of unsupported type: key-value map of undefined schema"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_mediatailor_prefetch_schedule" {
  cloudformation_type_name               = "AWS::MediaTailor::PrefetchSchedule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediatailor_program" {
  cloudformation_type_name               = "AWS::MediaTailor::Program"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_mediatailor_source_location" {
  cloudformation_type_name = "AWS::MediaTailor::SourceLocation"
}

resource_schema "aws_mediatailor_vod_source" {
  cloudformation_type_name               = "AWS::MediaTailor::VodSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_memorydb_acl" {
  cloudformation_type_name = "AWS::MemoryDB::ACL"
}

resource_schema "aws_memorydb_cluster" {
  cloudformation_type_name = "AWS::MemoryDB::Cluster"
}

resource_schema "aws_memorydb_multi_region_cluster" {
  cloudformation_type_name = "AWS::MemoryDB::MultiRegionCluster"
}

resource_schema "aws_memorydb_parameter_group" {
  cloudformation_type_name = "AWS::MemoryDB::ParameterGroup"
}

resource_schema "aws_memorydb_snapshot" {
  cloudformation_type_name = "AWS::MemoryDB::Snapshot"
}

resource_schema "aws_memorydb_subnet_group" {
  cloudformation_type_name = "AWS::MemoryDB::SubnetGroup"
}

resource_schema "aws_memorydb_user" {
  cloudformation_type_name = "AWS::MemoryDB::User"
}

resource_schema "aws_neptune_db_cluster" {
  cloudformation_type_name = "AWS::Neptune::DBCluster"
}

resource_schema "aws_neptune_db_cluster_parameter_group" {
  cloudformation_type_name = "AWS::Neptune::DBClusterParameterGroup"
}

resource_schema "aws_neptune_db_instance" {
  cloudformation_type_name = "AWS::Neptune::DBInstance"
}

resource_schema "aws_neptune_db_parameter_group" {
  cloudformation_type_name = "AWS::Neptune::DBParameterGroup"
}

resource_schema "aws_neptune_db_subnet_group" {
  cloudformation_type_name = "AWS::Neptune::DBSubnetGroup"
}

resource_schema "aws_neptune_event_subscription" {
  cloudformation_type_name = "AWS::Neptune::EventSubscription"
}

resource_schema "aws_neptune_global_cluster" {
  cloudformation_type_name = "AWS::Neptune::GlobalCluster"
}

resource_schema "aws_neptunegraph_graph" {
  cloudformation_type_name = "AWS::NeptuneGraph::Graph"
}

resource_schema "aws_neptunegraph_graph_snapshot" {
  cloudformation_type_name = "AWS::NeptuneGraph::GraphSnapshot"
}

resource_schema "aws_neptunegraph_private_graph_endpoint" {
  cloudformation_type_name = "AWS::NeptuneGraph::PrivateGraphEndpoint"
}

resource_schema "aws_networkfirewall_container_association" {
  cloudformation_type_name = "AWS::NetworkFirewall::ContainerAssociation"
}

resource_schema "aws_networkfirewall_firewall" {
  cloudformation_type_name = "AWS::NetworkFirewall::Firewall"
}

resource_schema "aws_networkfirewall_firewall_policy" {
  cloudformation_type_name = "AWS::NetworkFirewall::FirewallPolicy"
}

resource_schema "aws_networkfirewall_logging_configuration" {
  cloudformation_type_name = "AWS::NetworkFirewall::LoggingConfiguration"
}

resource_schema "aws_networkfirewall_rule_group" {
  cloudformation_type_name = "AWS::NetworkFirewall::RuleGroup"
}

resource_schema "aws_networkfirewall_tls_inspection_configuration" {
  cloudformation_type_name = "AWS::NetworkFirewall::TLSInspectionConfiguration"
}

resource_schema "aws_networkfirewall_vpc_endpoint_association" {
  cloudformation_type_name = "AWS::NetworkFirewall::VpcEndpointAssociation"
}

resource_schema "aws_networkflowmonitor_monitor" {
  cloudformation_type_name = "AWS::NetworkFlowMonitor::Monitor"
}

resource_schema "aws_networkflowmonitor_performance_monitor" {
  cloudformation_type_name = "AWS::NetworkFlowMonitor::PerformanceMonitor"
}

resource_schema "aws_networkflowmonitor_scope" {
  cloudformation_type_name = "AWS::NetworkFlowMonitor::Scope"
}

resource_schema "aws_networkmanager_connect_attachment" {
  cloudformation_type_name = "AWS::NetworkManager::ConnectAttachment"
}

resource_schema "aws_networkmanager_connect_peer" {
  cloudformation_type_name = "AWS::NetworkManager::ConnectPeer"
}

resource_schema "aws_networkmanager_connection" {
  cloudformation_type_name               = "AWS::NetworkManager::Connection"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_context_store" {
  cloudformation_type_name = "AWS::NetworkManager::ContextStore"
}

resource_schema "aws_networkmanager_context_store_association" {
  cloudformation_type_name               = "AWS::NetworkManager::ContextStoreAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_core_network" {
  cloudformation_type_name = "AWS::NetworkManager::CoreNetwork"
}

resource_schema "aws_networkmanager_core_network_prefix_list_association" {
  cloudformation_type_name               = "AWS::NetworkManager::CoreNetworkPrefixListAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_customer_gateway_association" {
  cloudformation_type_name               = "AWS::NetworkManager::CustomerGatewayAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_device" {
  cloudformation_type_name               = "AWS::NetworkManager::Device"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_direct_connect_gateway_attachment" {
  cloudformation_type_name = "AWS::NetworkManager::DirectConnectGatewayAttachment"
}

resource_schema "aws_networkmanager_global_network" {
  cloudformation_type_name = "AWS::NetworkManager::GlobalNetwork"
}

resource_schema "aws_networkmanager_link" {
  cloudformation_type_name               = "AWS::NetworkManager::Link"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_link_association" {
  cloudformation_type_name               = "AWS::NetworkManager::LinkAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_site" {
  cloudformation_type_name               = "AWS::NetworkManager::Site"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_site_to_site_vpn_attachment" {
  cloudformation_type_name = "AWS::NetworkManager::SiteToSiteVpnAttachment"
}

resource_schema "aws_networkmanager_sse_connect" {
  cloudformation_type_name = "AWS::NetworkManager::SseConnect"
}

resource_schema "aws_networkmanager_sse_connect_transit_gateway_attachment" {
  cloudformation_type_name = "AWS::NetworkManager::SseConnectTransitGatewayAttachment"
}

resource_schema "aws_networkmanager_transit_gateway_peering" {
  cloudformation_type_name = "AWS::NetworkManager::TransitGatewayPeering"
}

resource_schema "aws_networkmanager_transit_gateway_registration" {
  cloudformation_type_name               = "AWS::NetworkManager::TransitGatewayRegistration"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networkmanager_transit_gateway_route_table_attachment" {
  cloudformation_type_name = "AWS::NetworkManager::TransitGatewayRouteTableAttachment"
}

resource_schema "aws_networkmanager_vpc_attachment" {
  cloudformation_type_name = "AWS::NetworkManager::VpcAttachment"
}

resource_schema "aws_networkmonitor_monitor" {
  cloudformation_type_name = "AWS::NetworkMonitor::Monitor"
}

resource_schema "aws_networkmonitor_probe" {
  cloudformation_type_name               = "AWS::NetworkMonitor::Probe"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_networksecuritymanager_deployment" {
  cloudformation_type_name = "AWS::NetworkSecurityManager::Deployment"
}

resource_schema "aws_networksecuritymanager_policy" {
  cloudformation_type_name = "AWS::NetworkSecurityManager::Policy"
}

resource_schema "aws_networksecuritymanager_rule" {
  cloudformation_type_name = "AWS::NetworkSecurityManager::Rule"
}

resource_schema "aws_networksecuritymanager_scope" {
  cloudformation_type_name = "AWS::NetworkSecurityManager::Scope"
}

resource_schema "aws_networksecuritymanager_template" {
  cloudformation_type_name = "AWS::NetworkSecurityManager::Template"
}

resource_schema "aws_nimblestudio_launch_profile" {
  cloudformation_type_name               = "AWS::NimbleStudio::LaunchProfile"
  frozen_since                           = "2024-11-08"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_NimbleStudio_LaunchProfile.json
  # TypeNotFoundException during schema refresh
  suppression_reason_plural_data_source = "structural: no list handler with zero required arguments"
  frozen_reason                         = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2320)"
}

resource_schema "aws_nimblestudio_streaming_image" {
  cloudformation_type_name               = "AWS::NimbleStudio::StreamingImage"
  frozen_since                           = "2024-11-08"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_NimbleStudio_StreamingImage.json
  # TypeNotFoundException during schema refresh
  suppression_reason_plural_data_source = "structural: no list handler with zero required arguments"
  frozen_reason                         = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2320)"
}

resource_schema "aws_nimblestudio_studio" {
  cloudformation_type_name = "AWS::NimbleStudio::Studio"
  frozen_since             = "2024-11-08"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_NimbleStudio_Studio.json
  # TypeNotFoundException during schema refresh
  frozen_reason = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2320)"
}

resource_schema "aws_nimblestudio_studio_component" {
  cloudformation_type_name               = "AWS::NimbleStudio::StudioComponent"
  frozen_since                           = "2024-11-08"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_NimbleStudio_StudioComponent.json
  # TypeNotFoundException during schema refresh
  suppression_reason_plural_data_source = "structural: no list handler with zero required arguments"
  frozen_reason                         = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2320)"
}

resource_schema "aws_notifications_channel_association" {
  cloudformation_type_name               = "AWS::Notifications::ChannelAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_notifications_event_rule" {
  cloudformation_type_name               = "AWS::Notifications::EventRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_notifications_managed_notification_account_contact_association" {
  cloudformation_type_name = "AWS::Notifications::ManagedNotificationAccountContactAssociation"
}

resource_schema "aws_notifications_managed_notification_additional_channel_association" {
  cloudformation_type_name               = "AWS::Notifications::ManagedNotificationAdditionalChannelAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_notifications_notification_configuration" {
  cloudformation_type_name = "AWS::Notifications::NotificationConfiguration"
}

resource_schema "aws_notifications_notification_hub" {
  cloudformation_type_name = "AWS::Notifications::NotificationHub"
}

resource_schema "aws_notifications_organizational_unit_association" {
  cloudformation_type_name               = "AWS::Notifications::OrganizationalUnitAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_notificationscontacts_email_contact" {
  cloudformation_type_name = "AWS::NotificationsContacts::EmailContact"
}

resource_schema "aws_novaact_workflow_definition" {
  cloudformation_type_name = "AWS::NovaAct::WorkflowDefinition"

  # Suppression Reason: TypeNotFoundException: The type 'AWS::NovaAct::WorkflowDefinition' cannot be found
  # https://github.com/hashicorp/terraform-provider-awscc/issues/3105
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = false
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_odb_cloud_autonomous_vm_cluster" {
  cloudformation_type_name = "AWS::ODB::CloudAutonomousVmCluster"
}

resource_schema "aws_odb_cloud_exadata_infrastructure" {
  cloudformation_type_name = "AWS::ODB::CloudExadataInfrastructure"
}

resource_schema "aws_odb_cloud_vm_cluster" {
  cloudformation_type_name = "AWS::ODB::CloudVmCluster"
}

resource_schema "aws_odb_odb_network" {
  cloudformation_type_name = "AWS::ODB::OdbNetwork"
}

resource_schema "aws_odb_odb_peering_connection" {
  cloudformation_type_name = "AWS::ODB::OdbPeeringConnection"
}

resource_schema "aws_osis_pipeline" {
  cloudformation_type_name = "AWS::OSIS::Pipeline"
}

resource_schema "aws_osis_pipeline_endpoint" {
  cloudformation_type_name = "AWS::OSIS::PipelineEndpoint"
}

resource_schema "aws_oam_link" {
  cloudformation_type_name = "AWS::Oam::Link"
}

resource_schema "aws_oam_sink" {
  cloudformation_type_name = "AWS::Oam::Sink"
}

resource_schema "aws_observabilityadmin_dataset_integration" {
  cloudformation_type_name = "AWS::ObservabilityAdmin::DatasetIntegration"
}

resource_schema "aws_observabilityadmin_organization_centralization_rule" {
  cloudformation_type_name = "AWS::ObservabilityAdmin::OrganizationCentralizationRule"
}

resource_schema "aws_observabilityadmin_organization_telemetry_rule" {
  cloudformation_type_name = "AWS::ObservabilityAdmin::OrganizationTelemetryRule"
}

resource_schema "aws_observabilityadmin_s3_table_integration" {
  cloudformation_type_name = "AWS::ObservabilityAdmin::S3TableIntegration"
}

resource_schema "aws_observabilityadmin_telemetry_enrichment" {
  cloudformation_type_name = "AWS::ObservabilityAdmin::TelemetryEnrichment"
}

resource_schema "aws_observabilityadmin_telemetry_pipelines" {
  cloudformation_type_name                 = "AWS::ObservabilityAdmin::TelemetryPipelines"
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_observabilityadmin_telemetry_rule" {
  cloudformation_type_name = "AWS::ObservabilityAdmin::TelemetryRule"
}

resource_schema "aws_omics_annotation_store" {
  cloudformation_type_name = "AWS::Omics::AnnotationStore"
}

resource_schema "aws_omics_configuration" {
  cloudformation_type_name = "AWS::Omics::Configuration"
}

resource_schema "aws_omics_reference_store" {
  cloudformation_type_name = "AWS::Omics::ReferenceStore"
}

resource_schema "aws_omics_run_cache" {
  cloudformation_type_name = "AWS::Omics::RunCache"
}

resource_schema "aws_omics_run_group" {
  cloudformation_type_name = "AWS::Omics::RunGroup"
}

resource_schema "aws_omics_sequence_store" {
  cloudformation_type_name = "AWS::Omics::SequenceStore"
}

resource_schema "aws_omics_variant_store" {
  cloudformation_type_name = "AWS::Omics::VariantStore"
}

resource_schema "aws_omics_workflow" {
  cloudformation_type_name = "AWS::Omics::Workflow"
  frozen_since             = "2025-05-15"
  frozen_reason            = "manual: schema frozen; newer bytes fail generation — Type overwrites type for Terraform attribute type (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2830)"
}

resource_schema "aws_omics_workflow_version" {
  cloudformation_type_name = "AWS::Omics::WorkflowVersion"
  frozen_since             = "2025-05-15"
  frozen_reason            = "manual: schema frozen; newer bytes fail generation — Type overwrites type for Terraform attribute type (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/2831)"
}

resource_schema "aws_opensearch_data_source" {
  cloudformation_type_name               = "AWS::OpenSearch::DataSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchmemory_space" {
  cloudformation_type_name = "AWS::OpenSearchMemory::Space"
}

resource_schema "aws_opensearchserverless_access_policy" {
  cloudformation_type_name               = "AWS::OpenSearchServerless::AccessPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchserverless_collection" {
  cloudformation_type_name = "AWS::OpenSearchServerless::Collection"
}

resource_schema "aws_opensearchserverless_collection_group" {
  cloudformation_type_name = "AWS::OpenSearchServerless::CollectionGroup"
}

resource_schema "aws_opensearchserverless_collection_index" {
  cloudformation_type_name               = "AWS::OpenSearchServerless::CollectionIndex"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchserverless_index" {
  cloudformation_type_name = "AWS::OpenSearchServerless::Index"

  # Suppression Reason:
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
  suppression_reason_singular_data_source  = "generation_failed: probe timed out after 30s (possible runaway/recursive schema)"
}

resource_schema "aws_opensearchserverless_lifecycle_policy" {
  cloudformation_type_name               = "AWS::OpenSearchServerless::LifecyclePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchserverless_security_config" {
  cloudformation_type_name               = "AWS::OpenSearchServerless::SecurityConfig"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchserverless_security_policy" {
  cloudformation_type_name               = "AWS::OpenSearchServerless::SecurityPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchserverless_vpc_endpoint" {
  cloudformation_type_name = "AWS::OpenSearchServerless::VpcEndpoint"
}

resource_schema "aws_opensearchservice_application" {
  cloudformation_type_name = "AWS::OpenSearchService::Application"
}

resource_schema "aws_opensearchservice_domain" {
  cloudformation_type_name               = "AWS::OpenSearchService::Domain"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_opensearchservice_replication_peer" {
  cloudformation_type_name = "AWS::OpenSearchService::ReplicationPeer"
}

resource_schema "aws_opsworkscm_server" {
  cloudformation_type_name = "AWS::OpsWorksCM::Server"
  frozen_since             = "2025-06-19"
  frozen_reason            = "manual: withdrawn from AWS — ProvisioningType became NON_PROVISIONABLE, later TypeNotFoundException; last schema retained to avoid a breaking removal, pending v2.0.0 (issues: https://github.com/hashicorp/terraform-provider-awscc/issues/2340, https://github.com/hashicorp/terraform-provider-awscc/issues/2829)"
}

resource_schema "aws_organizations_account" {
  cloudformation_type_name = "AWS::Organizations::Account"
}

resource_schema "aws_organizations_organization" {
  cloudformation_type_name = "AWS::Organizations::Organization"
}

resource_schema "aws_organizations_organizational_unit" {
  cloudformation_type_name               = "AWS::Organizations::OrganizationalUnit"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_organizations_policy" {
  cloudformation_type_name               = "AWS::Organizations::Policy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_organizations_resource_policy" {
  cloudformation_type_name = "AWS::Organizations::ResourcePolicy"
}

resource_schema "aws_outposts_outpost" {
  cloudformation_type_name = "AWS::Outposts::Outpost"
}

resource_schema "aws_outposts_site" {
  cloudformation_type_name = "AWS::Outposts::Site"
}

resource_schema "aws_pcaconnectorad_connector" {
  cloudformation_type_name = "AWS::PCAConnectorAD::Connector"
}

resource_schema "aws_pcaconnectorad_directory_registration" {
  cloudformation_type_name = "AWS::PCAConnectorAD::DirectoryRegistration"
}

resource_schema "aws_pcaconnectorad_service_principal_name" {
  cloudformation_type_name               = "AWS::PCAConnectorAD::ServicePrincipalName"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_pcaconnectorad_template" {
  cloudformation_type_name               = "AWS::PCAConnectorAD::Template"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_pcaconnectorad_template_group_access_control_entry" {
  cloudformation_type_name               = "AWS::PCAConnectorAD::TemplateGroupAccessControlEntry"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_pcaconnectorscep_challenge" {
  cloudformation_type_name               = "AWS::PCAConnectorSCEP::Challenge"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_pcaconnectorscep_connector" {
  cloudformation_type_name = "AWS::PCAConnectorSCEP::Connector"
}

resource_schema "aws_pcs_cluster" {
  cloudformation_type_name = "AWS::PCS::Cluster"
}

resource_schema "aws_pcs_compute_node_group" {
  cloudformation_type_name               = "AWS::PCS::ComputeNodeGroup"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_pcs_queue" {
  cloudformation_type_name               = "AWS::PCS::Queue"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_pi_perf_reports" {
  cloudformation_type_name               = "AWS::PI::PerfReports"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_panorama_application_instance" {
  cloudformation_type_name = "AWS::Panorama::ApplicationInstance"
}

resource_schema "aws_panorama_package" {
  cloudformation_type_name = "AWS::Panorama::Package"
}

resource_schema "aws_panorama_package_version" {
  cloudformation_type_name               = "AWS::Panorama::PackageVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_paymentcryptography_alias" {
  cloudformation_type_name = "AWS::PaymentCryptography::Alias"
}

resource_schema "aws_paymentcryptography_key" {
  cloudformation_type_name = "AWS::PaymentCryptography::Key"
}

resource_schema "aws_personalize_campaign" {
  cloudformation_type_name = "AWS::Personalize::Campaign"
}

resource_schema "aws_personalize_dataset" {
  cloudformation_type_name = "AWS::Personalize::Dataset"
}

resource_schema "aws_personalize_dataset_group" {
  cloudformation_type_name = "AWS::Personalize::DatasetGroup"
}

resource_schema "aws_personalize_event_tracker" {
  cloudformation_type_name = "AWS::Personalize::EventTracker"
}

resource_schema "aws_personalize_filter" {
  cloudformation_type_name = "AWS::Personalize::Filter"
}

resource_schema "aws_personalize_metric_attribution" {
  cloudformation_type_name = "AWS::Personalize::MetricAttribution"
}

resource_schema "aws_personalize_recommender" {
  cloudformation_type_name = "AWS::Personalize::Recommender"
}

resource_schema "aws_personalize_schema" {
  cloudformation_type_name = "AWS::Personalize::Schema"
}

resource_schema "aws_personalize_solution" {
  cloudformation_type_name = "AWS::Personalize::Solution"
}

resource_schema "aws_pinpoint_in_app_template" {
  cloudformation_type_name = "AWS::Pinpoint::InAppTemplate"
}

resource_schema "aws_pipes_pipe" {
  cloudformation_type_name = "AWS::Pipes::Pipe"
}

resource_schema "aws_polly_lexicon" {
  cloudformation_type_name = "AWS::Polly::Lexicon"
}

resource_schema "aws_pricingplanmanager_subscription" {
  cloudformation_type_name = "AWS::PricingPlanManager::Subscription"
}

resource_schema "aws_proton_environment_account_connection" {
  cloudformation_type_name = "AWS::Proton::EnvironmentAccountConnection"
}

resource_schema "aws_proton_environment_template" {
  cloudformation_type_name = "AWS::Proton::EnvironmentTemplate"
}

resource_schema "aws_proton_service_template" {
  cloudformation_type_name = "AWS::Proton::ServiceTemplate"
}

resource_schema "aws_qbusiness_application" {
  cloudformation_type_name = "AWS::QBusiness::Application"
}

resource_schema "aws_qbusiness_data_accessor" {
  cloudformation_type_name               = "AWS::QBusiness::DataAccessor"
  suppress_plural_data_source_generation = true

  # Suppression Reason: stack overflow
  # https://github.com/hashicorp/terraform-provider-awscc/issues/2134
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
  suppression_reason_singular_data_source  = "generation_failed: runtime: goroutine stack exceeds 1000000000-byte limit"
}

resource_schema "aws_qbusiness_data_source" {
  cloudformation_type_name               = "AWS::QBusiness::DataSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_qbusiness_index" {
  cloudformation_type_name               = "AWS::QBusiness::Index"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_qbusiness_permission" {
  cloudformation_type_name               = "AWS::QBusiness::Permission"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_qbusiness_plugin" {
  cloudformation_type_name               = "AWS::QBusiness::Plugin"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_qbusiness_retriever" {
  cloudformation_type_name               = "AWS::QBusiness::Retriever"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_qbusiness_web_experience" {
  cloudformation_type_name               = "AWS::QBusiness::WebExperience"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_qldb_stream" {
  cloudformation_type_name = "AWS::QLDB::Stream"
}

resource_schema "aws_quicksight_action_connector" {
  cloudformation_type_name = "AWS::QuickSight::ActionConnector"
}

resource_schema "aws_quicksight_agent" {
  cloudformation_type_name               = "AWS::QuickSight::Agent"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_quicksight_analysis" {
  cloudformation_type_name = "AWS::QuickSight::Analysis"
  frozen_since             = "2022-02-18"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_QuickSight_Analysis.json
  # Suppression Reason: internal compiler error: NewBulk too big.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1531
  frozen_reason = "manual: internal compiler error: NewBulk too big. https://github.com/hashicorp/terraform-provider-awscc/issues/1531"
}

resource_schema "aws_quicksight_approval_policy" {
  cloudformation_type_name = "AWS::QuickSight::ApprovalPolicy"

  # Suppression Reason: Actions is of unsupported type: list of "".
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1515
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Actions is of unsupported type: list of"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Actions is of unsupported type: list of"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_quicksight_assignment" {
  cloudformation_type_name               = "AWS::QuickSight::Assignment"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_quicksight_brand" {
  cloudformation_type_name = "AWS::QuickSight::Brand"
}

resource_schema "aws_quicksight_custom_permissions" {
  cloudformation_type_name = "AWS::QuickSight::CustomPermissions"
}

resource_schema "aws_quicksight_customization" {
  cloudformation_type_name               = "AWS::QuickSight::Customization"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_quicksight_dlp_setting" {
  cloudformation_type_name = "AWS::QuickSight::DLPSetting"
}

resource_schema "aws_quicksight_dashboard" {
  cloudformation_type_name               = "AWS::QuickSight::Dashboard"
  frozen_since                           = "2022-02-18"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_QuickSight_Dashboard.json
  # Suppression Reason: internal compiler error: NewBulk too big.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1531
  suppression_reason_plural_data_source = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  frozen_reason                         = "build_failed: schema frozen; newer bytes fail — internal compiler error: NewBulk too big (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/1531)"
}

resource_schema "aws_quicksight_data_set" {
  cloudformation_type_name = "AWS::QuickSight::DataSet"
  frozen_since             = "2023-06-01"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_QuickSight_DataSet.json
  # Suppression Reason: internal compiler error: NewBulk too big.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1531
  frozen_reason = "manual: internal compiler error: NewBulk too big. https://github.com/hashicorp/terraform-provider-awscc/issues/1531"
}

resource_schema "aws_quicksight_data_source" {
  cloudformation_type_name = "AWS::QuickSight::DataSource"
}

resource_schema "aws_quicksight_flow" {
  cloudformation_type_name = "AWS::QuickSight::Flow"
}

resource_schema "aws_quicksight_folder" {
  cloudformation_type_name = "AWS::QuickSight::Folder"
}

resource_schema "aws_quicksight_group" {
  cloudformation_type_name               = "AWS::QuickSight::Group"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_quicksight_knowledge_base" {
  cloudformation_type_name = "AWS::QuickSight::KnowledgeBase"
}

resource_schema "aws_quicksight_limits_profile" {
  cloudformation_type_name = "AWS::QuickSight::LimitsProfile"
}

resource_schema "aws_quicksight_o_auth_client_application" {
  cloudformation_type_name = "AWS::QuickSight::OAuthClientApplication"
}

resource_schema "aws_quicksight_refresh_schedule" {
  cloudformation_type_name = "AWS::QuickSight::RefreshSchedule"
}

resource_schema "aws_quicksight_space" {
  cloudformation_type_name               = "AWS::QuickSight::Space"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_quicksight_template" {
  cloudformation_type_name               = "AWS::QuickSight::Template"
  frozen_since                           = "2022-02-18"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_QuickSight_Template.json
  # Suppression Reason: internal compiler error: NewBulk too big.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1531
  suppression_reason_plural_data_source = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  frozen_reason                         = "build_failed: schema frozen; newer bytes fail — internal compiler error: NewBulk too big (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/1531)"
}

resource_schema "aws_quicksight_theme" {
  cloudformation_type_name               = "AWS::QuickSight::Theme"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_quicksight_topic" {
  cloudformation_type_name = "AWS::QuickSight::Topic"
}

resource_schema "aws_quicksight_topic_v2" {
  cloudformation_type_name = "AWS::QuickSight::TopicV2"
}

resource_schema "aws_quicksight_vpc_connection" {
  cloudformation_type_name = "AWS::QuickSight::VPCConnection"
}

resource_schema "aws_ram_permission" {
  cloudformation_type_name = "AWS::RAM::Permission"
}

resource_schema "aws_ram_permission_association" {
  cloudformation_type_name = "AWS::RAM::PermissionAssociation"
}

resource_schema "aws_ram_principal_association" {
  cloudformation_type_name = "AWS::RAM::PrincipalAssociation"
}

resource_schema "aws_ram_resource_association" {
  cloudformation_type_name = "AWS::RAM::ResourceAssociation"
}

resource_schema "aws_ram_resource_share" {
  cloudformation_type_name = "AWS::RAM::ResourceShare"
}

resource_schema "aws_ram_source_association" {
  cloudformation_type_name = "AWS::RAM::SourceAssociation"
}

resource_schema "aws_rds_cluster_snapshot" {
  cloudformation_type_name = "AWS::RDS::ClusterSnapshot"
}

resource_schema "aws_rds_custom_db_engine_version" {
  cloudformation_type_name = "AWS::RDS::CustomDBEngineVersion"
}

resource_schema "aws_rds_db_cluster" {
  cloudformation_type_name = "AWS::RDS::DBCluster"
}

resource_schema "aws_rds_db_cluster_endpoint" {
  cloudformation_type_name = "AWS::RDS::DBClusterEndpoint"
}

resource_schema "aws_rds_db_cluster_parameter_group" {
  cloudformation_type_name = "AWS::RDS::DBClusterParameterGroup"
}

resource_schema "aws_rds_db_instance" {
  cloudformation_type_name = "AWS::RDS::DBInstance"
}

resource_schema "aws_rds_db_parameter_group" {
  cloudformation_type_name = "AWS::RDS::DBParameterGroup"
}

resource_schema "aws_rds_db_proxy" {
  cloudformation_type_name = "AWS::RDS::DBProxy"
}

resource_schema "aws_rds_db_proxy_endpoint" {
  cloudformation_type_name = "AWS::RDS::DBProxyEndpoint"
}

resource_schema "aws_rds_db_proxy_target_group" {
  cloudformation_type_name = "AWS::RDS::DBProxyTargetGroup"
}

resource_schema "aws_rds_db_shard_group" {
  cloudformation_type_name = "AWS::RDS::DBShardGroup"
}

resource_schema "aws_rds_db_snapshot" {
  cloudformation_type_name = "AWS::RDS::DBSnapshot"
}

resource_schema "aws_rds_db_subnet_group" {
  cloudformation_type_name = "AWS::RDS::DBSubnetGroup"
}

resource_schema "aws_rds_deployment" {
  cloudformation_type_name = "AWS::RDS::Deployment"
}

resource_schema "aws_rds_event_subscription" {
  cloudformation_type_name = "AWS::RDS::EventSubscription"
}

resource_schema "aws_rds_global_cluster" {
  cloudformation_type_name = "AWS::RDS::GlobalCluster"
}

resource_schema "aws_rds_integration" {
  cloudformation_type_name = "AWS::RDS::Integration"
}

resource_schema "aws_rds_option_group" {
  cloudformation_type_name = "AWS::RDS::OptionGroup"
}

resource_schema "aws_rtbfabric_inbound_external_link" {
  cloudformation_type_name               = "AWS::RTBFabric::InboundExternalLink"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rtbfabric_link" {
  cloudformation_type_name               = "AWS::RTBFabric::Link"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rtbfabric_link_routing_rule" {
  cloudformation_type_name               = "AWS::RTBFabric::LinkRoutingRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rtbfabric_outbound_external_link" {
  cloudformation_type_name               = "AWS::RTBFabric::OutboundExternalLink"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rtbfabric_requester_gateway" {
  cloudformation_type_name = "AWS::RTBFabric::RequesterGateway"
}

resource_schema "aws_rtbfabric_responder_gateway" {
  cloudformation_type_name = "AWS::RTBFabric::ResponderGateway"
}

resource_schema "aws_rum_app_monitor" {
  cloudformation_type_name = "AWS::RUM::AppMonitor"
}

resource_schema "aws_rbin_rule" {
  cloudformation_type_name               = "AWS::Rbin::Rule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_redshift_cluster" {
  cloudformation_type_name = "AWS::Redshift::Cluster"
}

resource_schema "aws_redshift_cluster_parameter_group" {
  cloudformation_type_name = "AWS::Redshift::ClusterParameterGroup"
}

resource_schema "aws_redshift_cluster_subnet_group" {
  cloudformation_type_name = "AWS::Redshift::ClusterSubnetGroup"
}

resource_schema "aws_redshift_endpoint_access" {
  cloudformation_type_name = "AWS::Redshift::EndpointAccess"
}

resource_schema "aws_redshift_endpoint_authorization" {
  cloudformation_type_name = "AWS::Redshift::EndpointAuthorization"
}

resource_schema "aws_redshift_event_subscription" {
  cloudformation_type_name = "AWS::Redshift::EventSubscription"
}

resource_schema "aws_redshift_integration" {
  cloudformation_type_name = "AWS::Redshift::Integration"
}

resource_schema "aws_redshift_qev2_idc_application" {
  cloudformation_type_name = "AWS::Redshift::QEV2IdcApplication"
}

resource_schema "aws_redshift_redshift_idc_application" {
  cloudformation_type_name = "AWS::Redshift::RedshiftIdcApplication"
}

resource_schema "aws_redshift_scheduled_action" {
  cloudformation_type_name = "AWS::Redshift::ScheduledAction"
}

resource_schema "aws_redshift_snapshot" {
  cloudformation_type_name = "AWS::Redshift::Snapshot"
}

resource_schema "aws_redshift_snapshot_copy_grant" {
  cloudformation_type_name = "AWS::Redshift::SnapshotCopyGrant"
}

resource_schema "aws_redshift_snapshot_schedule" {
  cloudformation_type_name = "AWS::Redshift::SnapshotSchedule"
}

resource_schema "aws_redshift_usage_limit" {
  cloudformation_type_name = "AWS::Redshift::UsageLimit"
}

resource_schema "aws_redshiftserverless_express_configuration" {
  cloudformation_type_name = "AWS::RedshiftServerless::ExpressConfiguration"
}

resource_schema "aws_redshiftserverless_namespace" {
  cloudformation_type_name = "AWS::RedshiftServerless::Namespace"
}

resource_schema "aws_redshiftserverless_snapshot" {
  cloudformation_type_name = "AWS::RedshiftServerless::Snapshot"
}

resource_schema "aws_redshiftserverless_workgroup" {
  cloudformation_type_name = "AWS::RedshiftServerless::Workgroup"
}

resource_schema "aws_refactorspaces_application" {
  cloudformation_type_name               = "AWS::RefactorSpaces::Application"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_refactorspaces_environment" {
  cloudformation_type_name = "AWS::RefactorSpaces::Environment"
}

resource_schema "aws_refactorspaces_route" {
  cloudformation_type_name               = "AWS::RefactorSpaces::Route"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_refactorspaces_service" {
  cloudformation_type_name               = "AWS::RefactorSpaces::Service"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rekognition_collection" {
  cloudformation_type_name = "AWS::Rekognition::Collection"
}

resource_schema "aws_rekognition_dataset" {
  cloudformation_type_name               = "AWS::Rekognition::Dataset"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rekognition_project" {
  cloudformation_type_name = "AWS::Rekognition::Project"
}

resource_schema "aws_rekognition_stream_processor" {
  cloudformation_type_name = "AWS::Rekognition::StreamProcessor"

  # Suppression Reason: PolygonRegionsOfInterest is of unsupported type: set of array.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1516
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: PolygonRegionsOfInterest is of unsupported type: set of array"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: PolygonRegionsOfInterest is of unsupported type: set of array"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_resiliencehub_app" {
  cloudformation_type_name = "AWS::ResilienceHub::App"
}

resource_schema "aws_resiliencehub_resiliency_policy" {
  cloudformation_type_name = "AWS::ResilienceHub::ResiliencyPolicy"
}

resource_schema "aws_resiliencehubv2_policy" {
  cloudformation_type_name = "AWS::ResilienceHubV2::Policy"
}

resource_schema "aws_resiliencehubv2_service" {
  cloudformation_type_name = "AWS::ResilienceHubV2::Service"
}

resource_schema "aws_resiliencehubv2_service_function" {
  cloudformation_type_name               = "AWS::ResilienceHubV2::ServiceFunction"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_resiliencehubv2_system" {
  cloudformation_type_name = "AWS::ResilienceHubV2::System"
}

resource_schema "aws_resiliencehubv2_user_journey" {
  cloudformation_type_name               = "AWS::ResilienceHubV2::UserJourney"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_resourceexplorer2_default_view_association" {
  cloudformation_type_name               = "AWS::ResourceExplorer2::DefaultViewAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_resourceexplorer2_index" {
  cloudformation_type_name = "AWS::ResourceExplorer2::Index"
}

resource_schema "aws_resourceexplorer2_view" {
  cloudformation_type_name = "AWS::ResourceExplorer2::View"
}

resource_schema "aws_resourcegroups_group" {
  cloudformation_type_name = "AWS::ResourceGroups::Group"
}

resource_schema "aws_resourcegroups_tag_sync_task" {
  cloudformation_type_name = "AWS::ResourceGroups::TagSyncTask"
}

resource_schema "aws_robomaker_fleet" {
  cloudformation_type_name = "AWS::RoboMaker::Fleet"
}

resource_schema "aws_robomaker_robot" {
  cloudformation_type_name = "AWS::RoboMaker::Robot"
}

resource_schema "aws_robomaker_robot_application" {
  cloudformation_type_name = "AWS::RoboMaker::RobotApplication"
}

resource_schema "aws_robomaker_robot_application_version" {
  cloudformation_type_name               = "AWS::RoboMaker::RobotApplicationVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_robomaker_simulation_application" {
  cloudformation_type_name = "AWS::RoboMaker::SimulationApplication"
}

resource_schema "aws_robomaker_simulation_application_version" {
  cloudformation_type_name               = "AWS::RoboMaker::SimulationApplicationVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_rolesanywhere_crl" {
  cloudformation_type_name = "AWS::RolesAnywhere::CRL"
}

resource_schema "aws_rolesanywhere_profile" {
  cloudformation_type_name = "AWS::RolesAnywhere::Profile"
}

resource_schema "aws_rolesanywhere_trust_anchor" {
  cloudformation_type_name = "AWS::RolesAnywhere::TrustAnchor"
}

resource_schema "aws_route53_cidr_collection" {
  cloudformation_type_name = "AWS::Route53::CidrCollection"
}

resource_schema "aws_route53_dnssec" {
  cloudformation_type_name = "AWS::Route53::DNSSEC"
}

resource_schema "aws_route53_delegation_set" {
  cloudformation_type_name = "AWS::Route53::DelegationSet"
}

resource_schema "aws_route53_health_check" {
  cloudformation_type_name = "AWS::Route53::HealthCheck"
}

resource_schema "aws_route53_health_check_source" {
  cloudformation_type_name = "AWS::Route53::HealthCheckSource"
}

resource_schema "aws_route53_hosted_zone" {
  cloudformation_type_name = "AWS::Route53::HostedZone"
}

resource_schema "aws_route53_key_signing_key" {
  cloudformation_type_name = "AWS::Route53::KeySigningKey"
}

resource_schema "aws_route53_query_logging_config" {
  cloudformation_type_name = "AWS::Route53::QueryLoggingConfig"
}

resource_schema "aws_route53_record_set" {
  cloudformation_type_name               = "AWS::Route53::RecordSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53_record_set_protection" {
  cloudformation_type_name               = "AWS::Route53::RecordSetProtection"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53_traffic_policy" {
  cloudformation_type_name = "AWS::Route53::TrafficPolicy"
}

resource_schema "aws_route53_traffic_policy_instance" {
  cloudformation_type_name = "AWS::Route53::TrafficPolicyInstance"
}

resource_schema "aws_route53globalresolver_access_source" {
  cloudformation_type_name               = "AWS::Route53GlobalResolver::AccessSource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53globalresolver_access_token" {
  cloudformation_type_name               = "AWS::Route53GlobalResolver::AccessToken"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53globalresolver_core_network_endpoint" {
  cloudformation_type_name = "AWS::Route53GlobalResolver::CoreNetworkEndpoint"
}

resource_schema "aws_route53globalresolver_dns_view" {
  cloudformation_type_name               = "AWS::Route53GlobalResolver::DnsView"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53globalresolver_firewall_domain_list" {
  cloudformation_type_name = "AWS::Route53GlobalResolver::FirewallDomainList"
}

resource_schema "aws_route53globalresolver_firewall_rule" {
  cloudformation_type_name               = "AWS::Route53GlobalResolver::FirewallRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53globalresolver_global_resolver" {
  cloudformation_type_name = "AWS::Route53GlobalResolver::GlobalResolver"
}

resource_schema "aws_route53globalresolver_hosted_zone_association" {
  cloudformation_type_name               = "AWS::Route53GlobalResolver::HostedZoneAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53profiles_profile" {
  cloudformation_type_name = "AWS::Route53Profiles::Profile"
}

resource_schema "aws_route53profiles_profile_association" {
  cloudformation_type_name = "AWS::Route53Profiles::ProfileAssociation"
}

resource_schema "aws_route53profiles_profile_resource_association" {
  cloudformation_type_name               = "AWS::Route53Profiles::ProfileResourceAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53recoverycontrol_cluster" {
  cloudformation_type_name = "AWS::Route53RecoveryControl::Cluster"
}

resource_schema "aws_route53recoverycontrol_control_panel" {
  cloudformation_type_name = "AWS::Route53RecoveryControl::ControlPanel"
}

resource_schema "aws_route53recoverycontrol_routing_control" {
  cloudformation_type_name               = "AWS::Route53RecoveryControl::RoutingControl"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53recoverycontrol_safety_rule" {
  cloudformation_type_name               = "AWS::Route53RecoveryControl::SafetyRule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_route53recoveryreadiness_cell" {
  cloudformation_type_name = "AWS::Route53RecoveryReadiness::Cell"
}

resource_schema "aws_route53recoveryreadiness_readiness_check" {
  cloudformation_type_name = "AWS::Route53RecoveryReadiness::ReadinessCheck"
}

resource_schema "aws_route53recoveryreadiness_recovery_group" {
  cloudformation_type_name = "AWS::Route53RecoveryReadiness::RecoveryGroup"
}

resource_schema "aws_route53recoveryreadiness_resource_set" {
  cloudformation_type_name = "AWS::Route53RecoveryReadiness::ResourceSet"
}

resource_schema "aws_route53resolver_firewall_config" {
  cloudformation_type_name = "AWS::Route53Resolver::FirewallConfig"
}

resource_schema "aws_route53resolver_firewall_domain_list" {
  cloudformation_type_name = "AWS::Route53Resolver::FirewallDomainList"
}

resource_schema "aws_route53resolver_firewall_rule_group" {
  cloudformation_type_name = "AWS::Route53Resolver::FirewallRuleGroup"
}

resource_schema "aws_route53resolver_firewall_rule_group_association" {
  cloudformation_type_name = "AWS::Route53Resolver::FirewallRuleGroupAssociation"
}

resource_schema "aws_route53resolver_outpost_resolver" {
  cloudformation_type_name = "AWS::Route53Resolver::OutpostResolver"
}

resource_schema "aws_route53resolver_resolver_config" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverConfig"
}

resource_schema "aws_route53resolver_resolver_dnssec_config" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverDNSSECConfig"
}

resource_schema "aws_route53resolver_resolver_endpoint" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverEndpoint"
}

resource_schema "aws_route53resolver_resolver_query_logging_config" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverQueryLoggingConfig"
}

resource_schema "aws_route53resolver_resolver_query_logging_config_association" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverQueryLoggingConfigAssociation"
}

resource_schema "aws_route53resolver_resolver_rule" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverRule"
}

resource_schema "aws_route53resolver_resolver_rule_association" {
  cloudformation_type_name = "AWS::Route53Resolver::ResolverRuleAssociation"
}

resource_schema "aws_s3_access_grant" {
  cloudformation_type_name = "AWS::S3::AccessGrant"
}

resource_schema "aws_s3_access_grants_instance" {
  cloudformation_type_name = "AWS::S3::AccessGrantsInstance"
}

resource_schema "aws_s3_access_grants_location" {
  cloudformation_type_name = "AWS::S3::AccessGrantsLocation"
}

resource_schema "aws_s3_access_point" {
  cloudformation_type_name = "AWS::S3::AccessPoint"
}

resource_schema "aws_s3_bucket" {
  cloudformation_type_name = "AWS::S3::Bucket"
  path_aware_attribute_names = true
}

resource_schema "aws_s3_bucket_policy" {
  cloudformation_type_name = "AWS::S3::BucketPolicy"
}

resource_schema "aws_s3_multi_region_access_point" {
  cloudformation_type_name = "AWS::S3::MultiRegionAccessPoint"
}

resource_schema "aws_s3_multi_region_access_point_policy" {
  cloudformation_type_name = "AWS::S3::MultiRegionAccessPointPolicy"
}

resource_schema "aws_s3_storage_lens" {
  cloudformation_type_name = "AWS::S3::StorageLens"
}

resource_schema "aws_s3_storage_lens_group" {
  cloudformation_type_name = "AWS::S3::StorageLensGroup"
}

resource_schema "aws_s3express_access_point" {
  cloudformation_type_name = "AWS::S3Express::AccessPoint"
}

resource_schema "aws_s3express_bucket_policy" {
  cloudformation_type_name = "AWS::S3Express::BucketPolicy"
}

resource_schema "aws_s3express_directory_bucket" {
  cloudformation_type_name = "AWS::S3Express::DirectoryBucket"
}

resource_schema "aws_s3files_access_point" {
  cloudformation_type_name               = "AWS::S3Files::AccessPoint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3files_file_system" {
  cloudformation_type_name = "AWS::S3Files::FileSystem"
}

resource_schema "aws_s3files_file_system_policy" {
  cloudformation_type_name = "AWS::S3Files::FileSystemPolicy"
}

resource_schema "aws_s3files_mount_target" {
  cloudformation_type_name               = "AWS::S3Files::MountTarget"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3objectlambda_access_point" {
  cloudformation_type_name = "AWS::S3ObjectLambda::AccessPoint"
}

resource_schema "aws_s3objectlambda_access_point_policy" {
  cloudformation_type_name               = "AWS::S3ObjectLambda::AccessPointPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3outposts_access_point" {
  cloudformation_type_name = "AWS::S3Outposts::AccessPoint"
}

resource_schema "aws_s3outposts_bucket" {
  cloudformation_type_name               = "AWS::S3Outposts::Bucket"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3outposts_bucket_policy" {
  cloudformation_type_name               = "AWS::S3Outposts::BucketPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3outposts_endpoint" {
  cloudformation_type_name = "AWS::S3Outposts::Endpoint"
}

resource_schema "aws_s3tables_namespace" {
  cloudformation_type_name               = "AWS::S3Tables::Namespace"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3tables_storage_lens" {
  cloudformation_type_name = "AWS::S3Tables::StorageLens"
}

resource_schema "aws_s3tables_table" {
  cloudformation_type_name               = "AWS::S3Tables::Table"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3tables_table_bucket" {
  cloudformation_type_name = "AWS::S3Tables::TableBucket"
}

resource_schema "aws_s3tables_table_bucket_policy" {
  cloudformation_type_name = "AWS::S3Tables::TableBucketPolicy"
}

resource_schema "aws_s3tables_table_policy" {
  cloudformation_type_name               = "AWS::S3Tables::TablePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3vectors_index" {
  cloudformation_type_name               = "AWS::S3Vectors::Index"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_s3vectors_vector_bucket" {
  cloudformation_type_name = "AWS::S3Vectors::VectorBucket"
}

resource_schema "aws_s3vectors_vector_bucket_policy" {
  cloudformation_type_name = "AWS::S3Vectors::VectorBucketPolicy"
}

resource_schema "aws_scn_data_integration_flow" {
  cloudformation_type_name               = "AWS::SCN::DataIntegrationFlow"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_scn_dataset" {
  cloudformation_type_name               = "AWS::SCN::Dataset"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_scn_instance" {
  cloudformation_type_name = "AWS::SCN::Instance"
}

resource_schema "aws_scn_namespace" {
  cloudformation_type_name               = "AWS::SCN::Namespace"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sdb_domain" {
  cloudformation_type_name = "AWS::SDB::Domain"
}

resource_schema "aws_ses_configuration_set" {
  cloudformation_type_name = "AWS::SES::ConfigurationSet"
}

resource_schema "aws_ses_configuration_set_event_destination" {
  cloudformation_type_name               = "AWS::SES::ConfigurationSetEventDestination"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ses_contact_list" {
  cloudformation_type_name = "AWS::SES::ContactList"
}

resource_schema "aws_ses_custom_verification_email_template" {
  cloudformation_type_name = "AWS::SES::CustomVerificationEmailTemplate"
}

resource_schema "aws_ses_dedicated_ip_pool" {
  cloudformation_type_name = "AWS::SES::DedicatedIpPool"
}

resource_schema "aws_ses_email_identity" {
  cloudformation_type_name = "AWS::SES::EmailIdentity"
}

resource_schema "aws_ses_email_identity_certificate" {
  cloudformation_type_name               = "AWS::SES::EmailIdentityCertificate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ses_mail_manager_addon_instance" {
  cloudformation_type_name = "AWS::SES::MailManagerAddonInstance"
}

resource_schema "aws_ses_mail_manager_addon_subscription" {
  cloudformation_type_name = "AWS::SES::MailManagerAddonSubscription"
}

resource_schema "aws_ses_mail_manager_address_list" {
  cloudformation_type_name = "AWS::SES::MailManagerAddressList"
}

resource_schema "aws_ses_mail_manager_archive" {
  cloudformation_type_name = "AWS::SES::MailManagerArchive"
}

resource_schema "aws_ses_mail_manager_ingress_point" {
  cloudformation_type_name = "AWS::SES::MailManagerIngressPoint"
}

resource_schema "aws_ses_mail_manager_relay" {
  cloudformation_type_name = "AWS::SES::MailManagerRelay"
}

resource_schema "aws_ses_mail_manager_rule_set" {
  cloudformation_type_name = "AWS::SES::MailManagerRuleSet"
}

resource_schema "aws_ses_mail_manager_traffic_policy" {
  cloudformation_type_name = "AWS::SES::MailManagerTrafficPolicy"
}

resource_schema "aws_ses_multi_region_endpoint" {
  cloudformation_type_name = "AWS::SES::MultiRegionEndpoint"
}

resource_schema "aws_ses_receipt_filter" {
  cloudformation_type_name = "AWS::SES::ReceiptFilter"
}

resource_schema "aws_ses_receipt_rule" {
  cloudformation_type_name = "AWS::SES::ReceiptRule"

  # Suppression Reason: IamRoleArn overwrites IAMRoleARN for Terraform attribute iam_role_arn.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/3280
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: emitting schema code: IamRoleArn overwrites IAMRoleARN for Terraform attribute iam_role_arn"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: IamRoleArn overwrites IAMRoleARN for Terraform attribute iam_role_arn"
}

resource_schema "aws_ses_receipt_rule_set" {
  cloudformation_type_name = "AWS::SES::ReceiptRuleSet"
}

resource_schema "aws_ses_template" {
  cloudformation_type_name = "AWS::SES::Template"
}

resource_schema "aws_ses_tenant" {
  cloudformation_type_name = "AWS::SES::Tenant"
}

resource_schema "aws_ses_vdm_attributes" {
  cloudformation_type_name               = "AWS::SES::VdmAttributes"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_smsvoice_configuration_set" {
  cloudformation_type_name = "AWS::SMSVOICE::ConfigurationSet"
}

resource_schema "aws_smsvoice_notify_configuration" {
  cloudformation_type_name = "AWS::SMSVOICE::NotifyConfiguration"
}

resource_schema "aws_smsvoice_opt_out_list" {
  cloudformation_type_name = "AWS::SMSVOICE::OptOutList"
}

resource_schema "aws_smsvoice_phone_number" {
  cloudformation_type_name = "AWS::SMSVOICE::PhoneNumber"
}

resource_schema "aws_smsvoice_pool" {
  cloudformation_type_name = "AWS::SMSVOICE::Pool"
}

resource_schema "aws_smsvoice_protect_configuration" {
  cloudformation_type_name = "AWS::SMSVOICE::ProtectConfiguration"
}

resource_schema "aws_smsvoice_rcs_agent" {
  cloudformation_type_name = "AWS::SMSVOICE::RcsAgent"
}

resource_schema "aws_smsvoice_registration" {
  cloudformation_type_name = "AWS::SMSVOICE::Registration"
}

resource_schema "aws_smsvoice_registration_attachment" {
  cloudformation_type_name = "AWS::SMSVOICE::RegistrationAttachment"
}

resource_schema "aws_smsvoice_resource_policy" {
  cloudformation_type_name = "AWS::SMSVOICE::ResourcePolicy"
}

resource_schema "aws_smsvoice_sender_id" {
  cloudformation_type_name = "AWS::SMSVOICE::SenderId"
}

resource_schema "aws_smsvoice_verified_destination_number" {
  cloudformation_type_name = "AWS::SMSVOICE::VerifiedDestinationNumber"
}

resource_schema "aws_sns_subscription" {
  cloudformation_type_name = "AWS::SNS::Subscription"
}

resource_schema "aws_sns_topic" {
  cloudformation_type_name = "AWS::SNS::Topic"
}

resource_schema "aws_sns_topic_inline_policy" {
  cloudformation_type_name               = "AWS::SNS::TopicInlinePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sqs_queue" {
  cloudformation_type_name = "AWS::SQS::Queue"
}

resource_schema "aws_sqs_queue_inline_policy" {
  cloudformation_type_name               = "AWS::SQS::QueueInlinePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ssm_association" {
  cloudformation_type_name = "AWS::SSM::Association"
}

resource_schema "aws_ssm_cloud_connector" {
  cloudformation_type_name = "AWS::SSM::CloudConnector"
}

resource_schema "aws_ssm_default_host_management_configuration" {
  cloudformation_type_name = "AWS::SSM::DefaultHostManagementConfiguration"
}

resource_schema "aws_ssm_document" {
  cloudformation_type_name = "AWS::SSM::Document"
}

resource_schema "aws_ssm_maintenance_window" {
  cloudformation_type_name = "AWS::SSM::MaintenanceWindow"
}

resource_schema "aws_ssm_maintenance_window_target" {
  cloudformation_type_name               = "AWS::SSM::MaintenanceWindowTarget"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ssm_maintenance_window_task" {
  cloudformation_type_name               = "AWS::SSM::MaintenanceWindowTask"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ssm_ops_item" {
  cloudformation_type_name = "AWS::SSM::OpsItem"
}

resource_schema "aws_ssm_parameter" {
  cloudformation_type_name = "AWS::SSM::Parameter"
}

resource_schema "aws_ssm_patch_baseline" {
  cloudformation_type_name = "AWS::SSM::PatchBaseline"
}

resource_schema "aws_ssm_resource_data_sync" {
  cloudformation_type_name = "AWS::SSM::ResourceDataSync"
}

resource_schema "aws_ssm_resource_policy" {
  cloudformation_type_name = "AWS::SSM::ResourcePolicy"
}

resource_schema "aws_ssm_service_setting" {
  cloudformation_type_name               = "AWS::SSM::ServiceSetting"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_ssmcontacts_contact" {
  cloudformation_type_name = "AWS::SSMContacts::Contact"
}

resource_schema "aws_ssmcontacts_contact_channel" {
  cloudformation_type_name = "AWS::SSMContacts::ContactChannel"
}

resource_schema "aws_ssmcontacts_plan" {
  cloudformation_type_name               = "AWS::SSMContacts::Plan"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_ssmcontacts_rotation" {
  cloudformation_type_name = "AWS::SSMContacts::Rotation"
}

resource_schema "aws_ssmguiconnect_preferences" {
  cloudformation_type_name = "AWS::SSMGuiConnect::Preferences"
}

resource_schema "aws_ssmincidents_replication_set" {
  cloudformation_type_name = "AWS::SSMIncidents::ReplicationSet"
}

resource_schema "aws_ssmincidents_response_plan" {
  cloudformation_type_name = "AWS::SSMIncidents::ResponsePlan"
}

resource_schema "aws_ssmquicksetup_configuration_manager" {
  cloudformation_type_name = "AWS::SSMQuickSetup::ConfigurationManager"
}

resource_schema "aws_ssmquicksetup_lifecycle_automation" {
  cloudformation_type_name               = "AWS::SSMQuickSetup::LifecycleAutomation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_sso_application" {
  cloudformation_type_name               = "AWS::SSO::Application"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sso_application_assignment" {
  cloudformation_type_name = "AWS::SSO::ApplicationAssignment"
}

resource_schema "aws_sso_assignment" {
  cloudformation_type_name = "AWS::SSO::Assignment"
}

resource_schema "aws_sso_instance" {
  cloudformation_type_name = "AWS::SSO::Instance"
}

resource_schema "aws_sso_instance_access_control_attribute_configuration" {
  cloudformation_type_name = "AWS::SSO::InstanceAccessControlAttributeConfiguration"
}

resource_schema "aws_sso_permission_set" {
  cloudformation_type_name = "AWS::SSO::PermissionSet"
}

resource_schema "aws_sagemaker_ai_workload_config" {
  cloudformation_type_name = "AWS::SageMaker::AIWorkloadConfig"
}

resource_schema "aws_sagemaker_action" {
  cloudformation_type_name = "AWS::SageMaker::Action"
}

resource_schema "aws_sagemaker_algorithm" {
  cloudformation_type_name = "AWS::SageMaker::Algorithm"
}

resource_schema "aws_sagemaker_app" {
  cloudformation_type_name = "AWS::SageMaker::App"
}

resource_schema "aws_sagemaker_app_image_config" {
  cloudformation_type_name = "AWS::SageMaker::AppImageConfig"
}

resource_schema "aws_sagemaker_artifact" {
  cloudformation_type_name = "AWS::SageMaker::Artifact"
}

resource_schema "aws_sagemaker_cluster" {
  cloudformation_type_name   = "AWS::SageMaker::Cluster"
  path_aware_attribute_names = true
}

resource_schema "aws_sagemaker_cluster_scheduler_config" {
  cloudformation_type_name = "AWS::SageMaker::ClusterSchedulerConfig"
}

resource_schema "aws_sagemaker_code_repository" {
  cloudformation_type_name = "AWS::SageMaker::CodeRepository"
}

resource_schema "aws_sagemaker_compute_quota" {
  cloudformation_type_name = "AWS::SageMaker::ComputeQuota"
}

resource_schema "aws_sagemaker_context" {
  cloudformation_type_name = "AWS::SageMaker::Context"
}

resource_schema "aws_sagemaker_data_quality_job_definition" {
  cloudformation_type_name = "AWS::SageMaker::DataQualityJobDefinition"
}

resource_schema "aws_sagemaker_device" {
  cloudformation_type_name               = "AWS::SageMaker::Device"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sagemaker_device_fleet" {
  cloudformation_type_name               = "AWS::SageMaker::DeviceFleet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sagemaker_domain" {
  cloudformation_type_name = "AWS::SageMaker::Domain"
}

resource_schema "aws_sagemaker_endpoint" {
  cloudformation_type_name = "AWS::SageMaker::Endpoint"
}

resource_schema "aws_sagemaker_endpoint_config" {
  cloudformation_type_name = "AWS::SageMaker::EndpointConfig"
}

resource_schema "aws_sagemaker_endpoint_policy" {
  cloudformation_type_name               = "AWS::SageMaker::EndpointPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sagemaker_experiment" {
  cloudformation_type_name = "AWS::SageMaker::Experiment"
}

resource_schema "aws_sagemaker_experiment_trial_component" {
  cloudformation_type_name = "AWS::SageMaker::ExperimentTrialComponent"
  frozen_since             = "2026-07-22"
  non_provisionable        = true
  frozen_reason            = "manual: withdrawn from AWS (TypeNotFoundException), pending v2.0.0 removal (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/3271)"
}

resource_schema "aws_sagemaker_extension" {
  cloudformation_type_name               = "AWS::SageMaker::Extension"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sagemaker_feature_group" {
  cloudformation_type_name = "AWS::SageMaker::FeatureGroup"
}

resource_schema "aws_sagemaker_hub" {
  cloudformation_type_name = "AWS::SageMaker::Hub"
}

resource_schema "aws_sagemaker_human_task_ui" {
  cloudformation_type_name = "AWS::SageMaker::HumanTaskUi"
}

resource_schema "aws_sagemaker_image" {
  cloudformation_type_name = "AWS::SageMaker::Image"
}

resource_schema "aws_sagemaker_image_version" {
  cloudformation_type_name               = "AWS::SageMaker::ImageVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_sagemaker_inference_component" {
  cloudformation_type_name = "AWS::SageMaker::InferenceComponent"
}

resource_schema "aws_sagemaker_inference_experiment" {
  cloudformation_type_name = "AWS::SageMaker::InferenceExperiment"
}

resource_schema "aws_sagemaker_inference_router" {
  cloudformation_type_name = "AWS::SageMaker::InferenceRouter"
}

resource_schema "aws_sagemaker_mlflow_app" {
  cloudformation_type_name = "AWS::SageMaker::MlflowApp"
}

resource_schema "aws_sagemaker_mlflow_tracking_server" {
  cloudformation_type_name = "AWS::SageMaker::MlflowTrackingServer"
}

resource_schema "aws_sagemaker_model" {
  cloudformation_type_name = "AWS::SageMaker::Model"
}

resource_schema "aws_sagemaker_model_bias_job_definition" {
  cloudformation_type_name = "AWS::SageMaker::ModelBiasJobDefinition"
}

resource_schema "aws_sagemaker_model_card" {
  cloudformation_type_name = "AWS::SageMaker::ModelCard"

  # Suppression Reason: Properties with anyOf indicator
  # Content/EvaluationDetails/MetricGroups/MetricData is of unsupported type: list of ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/98
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Content/EvaluationDetails/MetricGroups/MetricData is of unsupported type: list of"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Content/EvaluationDetails/MetricGroups/MetricData is of unsupported type: list of"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_sagemaker_model_explainability_job_definition" {
  cloudformation_type_name = "AWS::SageMaker::ModelExplainabilityJobDefinition"
}

resource_schema "aws_sagemaker_model_package" {
  cloudformation_type_name = "AWS::SageMaker::ModelPackage"
}

resource_schema "aws_sagemaker_model_package_group" {
  cloudformation_type_name = "AWS::SageMaker::ModelPackageGroup"
}

resource_schema "aws_sagemaker_model_quality_job_definition" {
  cloudformation_type_name = "AWS::SageMaker::ModelQualityJobDefinition"
}

resource_schema "aws_sagemaker_monitoring_schedule" {
  cloudformation_type_name = "AWS::SageMaker::MonitoringSchedule"
}

resource_schema "aws_sagemaker_notebook_instance" {
  cloudformation_type_name = "AWS::SageMaker::NotebookInstance"
}

resource_schema "aws_sagemaker_notebook_instance_lifecycle_config" {
  cloudformation_type_name = "AWS::SageMaker::NotebookInstanceLifecycleConfig"
}

resource_schema "aws_sagemaker_partner_app" {
  cloudformation_type_name = "AWS::SageMaker::PartnerApp"
}

resource_schema "aws_sagemaker_pipeline" {
  cloudformation_type_name = "AWS::SageMaker::Pipeline"
}

resource_schema "aws_sagemaker_processing_job" {
  cloudformation_type_name = "AWS::SageMaker::ProcessingJob"
}

resource_schema "aws_sagemaker_project" {
  cloudformation_type_name = "AWS::SageMaker::Project"
}

resource_schema "aws_sagemaker_space" {
  cloudformation_type_name = "AWS::SageMaker::Space"
}

resource_schema "aws_sagemaker_studio_lifecycle_config" {
  cloudformation_type_name = "AWS::SageMaker::StudioLifecycleConfig"
}

resource_schema "aws_sagemaker_trial_component" {
  cloudformation_type_name = "AWS::SageMaker::TrialComponent"
}

resource_schema "aws_sagemaker_user_profile" {
  cloudformation_type_name = "AWS::SageMaker::UserProfile"
}

resource_schema "aws_sagemaker_workforce" {
  cloudformation_type_name = "AWS::SageMaker::Workforce"
}

resource_schema "aws_sagemaker_workteam" {
  cloudformation_type_name = "AWS::SageMaker::Workteam"
}

resource_schema "aws_scheduler_schedule" {
  cloudformation_type_name = "AWS::Scheduler::Schedule"
}

resource_schema "aws_scheduler_schedule_group" {
  cloudformation_type_name = "AWS::Scheduler::ScheduleGroup"
}

resource_schema "aws_secretsmanager_resource_policy" {
  cloudformation_type_name = "AWS::SecretsManager::ResourcePolicy"
}

resource_schema "aws_secretsmanager_rotation_schedule" {
  cloudformation_type_name = "AWS::SecretsManager::RotationSchedule"
}

resource_schema "aws_secretsmanager_secret" {
  cloudformation_type_name = "AWS::SecretsManager::Secret"
}

resource_schema "aws_secretsmanager_secret_target_attachment" {
  cloudformation_type_name = "AWS::SecretsManager::SecretTargetAttachment"
}

resource_schema "aws_securityagent_agent_space" {
  cloudformation_type_name = "AWS::SecurityAgent::AgentSpace"
}

resource_schema "aws_securityagent_application" {
  cloudformation_type_name = "AWS::SecurityAgent::Application"
}

resource_schema "aws_securityagent_artifact" {
  cloudformation_type_name               = "AWS::SecurityAgent::Artifact"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_securityagent_integration" {
  cloudformation_type_name = "AWS::SecurityAgent::Integration"
}

resource_schema "aws_securityagent_pentest" {
  cloudformation_type_name               = "AWS::SecurityAgent::Pentest"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_securityagent_private_connection" {
  cloudformation_type_name = "AWS::SecurityAgent::PrivateConnection"
}

resource_schema "aws_securityagent_security_requirement_pack" {
  cloudformation_type_name = "AWS::SecurityAgent::SecurityRequirementPack"
}

resource_schema "aws_securityagent_target_domain" {
  cloudformation_type_name = "AWS::SecurityAgent::TargetDomain"
}

resource_schema "aws_securityhub_action_target" {
  cloudformation_type_name = "AWS::SecurityHub::ActionTarget"
}

resource_schema "aws_securityhub_aggregator_v2" {
  cloudformation_type_name = "AWS::SecurityHub::AggregatorV2"
}

resource_schema "aws_securityhub_automation_rule" {
  cloudformation_type_name = "AWS::SecurityHub::AutomationRule"

  # Suppression Reason:
  # Properties with anyOf indicator https://github.com/hashicorp/terraform-provider-awscc/issues/98
  # Actions/FindingFieldsUpdate/Note/UpdatedBy
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_securityhub_automation_rule_v2" {
  cloudformation_type_name = "AWS::SecurityHub::AutomationRuleV2"
}

resource_schema "aws_securityhub_configuration_policy" {
  cloudformation_type_name = "AWS::SecurityHub::ConfigurationPolicy"
}

resource_schema "aws_securityhub_connector" {
  cloudformation_type_name = "AWS::SecurityHub::Connector"
}

resource_schema "aws_securityhub_connector_v2" {
  cloudformation_type_name = "AWS::SecurityHub::ConnectorV2"
}

resource_schema "aws_securityhub_delegated_admin" {
  cloudformation_type_name = "AWS::SecurityHub::DelegatedAdmin"
}

resource_schema "aws_securityhub_finding_aggregator" {
  cloudformation_type_name = "AWS::SecurityHub::FindingAggregator"
}

resource_schema "aws_securityhub_hub" {
  cloudformation_type_name = "AWS::SecurityHub::Hub"
}

resource_schema "aws_securityhub_hub_v2" {
  cloudformation_type_name = "AWS::SecurityHub::HubV2"
}

resource_schema "aws_securityhub_insight" {
  cloudformation_type_name = "AWS::SecurityHub::Insight"
}

resource_schema "aws_securityhub_organization_configuration" {
  cloudformation_type_name = "AWS::SecurityHub::OrganizationConfiguration"
}

resource_schema "aws_securityhub_policy_association" {
  cloudformation_type_name = "AWS::SecurityHub::PolicyAssociation"
}

resource_schema "aws_securityhub_product_subscription" {
  cloudformation_type_name = "AWS::SecurityHub::ProductSubscription"
}

resource_schema "aws_securityhub_security_control" {
  cloudformation_type_name = "AWS::SecurityHub::SecurityControl"
}

resource_schema "aws_securityhub_standard" {
  cloudformation_type_name = "AWS::SecurityHub::Standard"
}

resource_schema "aws_securitylake_aws_log_source" {
  cloudformation_type_name = "AWS::SecurityLake::AwsLogSource"
}

resource_schema "aws_securitylake_data_lake" {
  cloudformation_type_name = "AWS::SecurityLake::DataLake"
}

resource_schema "aws_securitylake_subscriber" {
  cloudformation_type_name = "AWS::SecurityLake::Subscriber"

  # Suppression Reason: Sources is of unsupported type: list of ""
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1515
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: Sources is of unsupported type: list of"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: Sources is of unsupported type: list of"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_securitylake_subscriber_notification" {
  cloudformation_type_name = "AWS::SecurityLake::SubscriberNotification"
}

resource_schema "aws_serverlessrepo_application" {
  cloudformation_type_name = "AWS::ServerlessRepo::Application"
}

resource_schema "aws_servicecatalog_accepted_portfolio_share" {
  cloudformation_type_name = "AWS::ServiceCatalog::AcceptedPortfolioShare"
}

resource_schema "aws_servicecatalog_cloudformation_product" {
  cloudformation_type_name = "AWS::ServiceCatalog::CloudFormationProduct"
}

resource_schema "aws_servicecatalog_cloudformation_provisioned_product" {
  cloudformation_type_name               = "AWS::ServiceCatalog::CloudFormationProvisionedProduct"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_launch_notification_constraint" {
  cloudformation_type_name = "AWS::ServiceCatalog::LaunchNotificationConstraint"
}

resource_schema "aws_servicecatalog_launch_role_constraint" {
  cloudformation_type_name               = "AWS::ServiceCatalog::LaunchRoleConstraint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_launch_template_constraint" {
  cloudformation_type_name               = "AWS::ServiceCatalog::LaunchTemplateConstraint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_portfolio" {
  cloudformation_type_name = "AWS::ServiceCatalog::Portfolio"
}

resource_schema "aws_servicecatalog_portfolio_principal_association" {
  cloudformation_type_name               = "AWS::ServiceCatalog::PortfolioPrincipalAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_portfolio_product_association" {
  cloudformation_type_name               = "AWS::ServiceCatalog::PortfolioProductAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_portfolio_share" {
  cloudformation_type_name               = "AWS::ServiceCatalog::PortfolioShare"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_resource_update_constraint" {
  cloudformation_type_name               = "AWS::ServiceCatalog::ResourceUpdateConstraint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_service_action" {
  cloudformation_type_name = "AWS::ServiceCatalog::ServiceAction"
}

resource_schema "aws_servicecatalog_service_action_association" {
  cloudformation_type_name               = "AWS::ServiceCatalog::ServiceActionAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_stack_set_constraint" {
  cloudformation_type_name               = "AWS::ServiceCatalog::StackSetConstraint"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalog_tag_option" {
  cloudformation_type_name = "AWS::ServiceCatalog::TagOption"
}

resource_schema "aws_servicecatalog_tag_option_association" {
  cloudformation_type_name               = "AWS::ServiceCatalog::TagOptionAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalogappregistry_application" {
  cloudformation_type_name = "AWS::ServiceCatalogAppRegistry::Application"
}

resource_schema "aws_servicecatalogappregistry_attribute_group" {
  cloudformation_type_name = "AWS::ServiceCatalogAppRegistry::AttributeGroup"
}

resource_schema "aws_servicecatalogappregistry_attribute_group_association" {
  cloudformation_type_name               = "AWS::ServiceCatalogAppRegistry::AttributeGroupAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicecatalogappregistry_resource_association" {
  cloudformation_type_name               = "AWS::ServiceCatalogAppRegistry::ResourceAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicediscovery_http_namespace" {
  cloudformation_type_name = "AWS::ServiceDiscovery::HttpNamespace"
}

resource_schema "aws_servicediscovery_instance" {
  cloudformation_type_name               = "AWS::ServiceDiscovery::Instance"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_servicediscovery_private_dns_namespace" {
  cloudformation_type_name = "AWS::ServiceDiscovery::PrivateDnsNamespace"
}

resource_schema "aws_servicediscovery_public_dns_namespace" {
  cloudformation_type_name = "AWS::ServiceDiscovery::PublicDnsNamespace"
}

resource_schema "aws_servicediscovery_service" {
  cloudformation_type_name = "AWS::ServiceDiscovery::Service"
}

resource_schema "aws_shield_drt_access" {
  cloudformation_type_name = "AWS::Shield::DRTAccess"
}

resource_schema "aws_shield_proactive_engagement" {
  cloudformation_type_name = "AWS::Shield::ProactiveEngagement"
}

resource_schema "aws_shield_protection" {
  cloudformation_type_name = "AWS::Shield::Protection"
}

resource_schema "aws_shield_protection_group" {
  cloudformation_type_name = "AWS::Shield::ProtectionGroup"
}

resource_schema "aws_signer_profile_permission" {
  cloudformation_type_name = "AWS::Signer::ProfilePermission"
}

resource_schema "aws_signer_signing_profile" {
  cloudformation_type_name = "AWS::Signer::SigningProfile"
}

resource_schema "aws_simspaceweaver_simulation" {
  cloudformation_type_name = "AWS::SimSpaceWeaver::Simulation"
}

resource_schema "aws_stepfunctions_activity" {
  cloudformation_type_name = "AWS::StepFunctions::Activity"
}

resource_schema "aws_stepfunctions_state_machine" {
  cloudformation_type_name = "AWS::StepFunctions::StateMachine"
  frozen_since             = "2022-02-17"

  # Latest schema updates are suppressed.
  # git checkout internal/service/cloudformation/schemas/AWS_StepFunctions_StateMachine.json
  # Suppression Reason: DefinitionSubstitutions is of unsupported type: key-value map of .
  # https://github.com/hashicorp/terraform-provider-awscc/issues/1530
  frozen_reason = "manual: DefinitionSubstitutions is of unsupported type: key-value map of . https://github.com/hashicorp/terraform-provider-awscc/issues/1530"
}

resource_schema "aws_stepfunctions_state_machine_alias" {
  cloudformation_type_name               = "AWS::StepFunctions::StateMachineAlias"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_stepfunctions_state_machine_version" {
  cloudformation_type_name               = "AWS::StepFunctions::StateMachineVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_storagegateway_nfs_file_share" {
  cloudformation_type_name = "AWS::StorageGateway::NFSFileShare"
}

resource_schema "aws_storagegateway_smb_file_share" {
  cloudformation_type_name = "AWS::StorageGateway::SMBFileShare"
}

resource_schema "aws_storagegateway_tape" {
  cloudformation_type_name = "AWS::StorageGateway::Tape"
}

resource_schema "aws_storagegateway_tape_pool" {
  cloudformation_type_name = "AWS::StorageGateway::TapePool"
}

resource_schema "aws_storagegateway_volume" {
  cloudformation_type_name               = "AWS::StorageGateway::Volume"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_supportapp_account_alias" {
  cloudformation_type_name = "AWS::SupportApp::AccountAlias"
}

resource_schema "aws_supportapp_slack_channel_configuration" {
  cloudformation_type_name = "AWS::SupportApp::SlackChannelConfiguration"
}

resource_schema "aws_supportapp_slack_workspace_configuration" {
  cloudformation_type_name = "AWS::SupportApp::SlackWorkspaceConfiguration"
}

resource_schema "aws_supportauthz_support_permit" {
  cloudformation_type_name = "AWS::SupportAuthZ::SupportPermit"
}

resource_schema "aws_synthetics_canary" {
  cloudformation_type_name = "AWS::Synthetics::Canary"
  frozen_since             = "2025-10-16"
  frozen_reason            = "manual: schema frozen; newer bytes fail generation — VPCConfig overwrites VpcConfig for Terraform attribute vpc_config (issue: https://github.com/hashicorp/terraform-provider-awscc/issues/3263)"
}

resource_schema "aws_synthetics_group" {
  cloudformation_type_name = "AWS::Synthetics::Group"
}

resource_schema "aws_systemsmanagersap_application" {
  cloudformation_type_name = "AWS::SystemsManagerSAP::Application"
}

resource_schema "aws_textract_adapter" {
  cloudformation_type_name = "AWS::Textract::Adapter"
}

resource_schema "aws_timestream_database" {
  cloudformation_type_name = "AWS::Timestream::Database"
}

resource_schema "aws_timestream_influx_db_backup" {
  cloudformation_type_name = "AWS::Timestream::InfluxDBBackup"
}

resource_schema "aws_timestream_influx_db_cluster" {
  cloudformation_type_name = "AWS::Timestream::InfluxDBCluster"
}

resource_schema "aws_timestream_influx_db_instance" {
  cloudformation_type_name = "AWS::Timestream::InfluxDBInstance"
}

resource_schema "aws_timestream_scheduled_query" {
  cloudformation_type_name = "AWS::Timestream::ScheduledQuery"
}

resource_schema "aws_timestream_table" {
  cloudformation_type_name = "AWS::Timestream::Table"
}

resource_schema "aws_transcribe_call_analytics_category" {
  cloudformation_type_name = "AWS::Transcribe::CallAnalyticsCategory"
}

resource_schema "aws_transcribe_medical_vocabulary" {
  cloudformation_type_name = "AWS::Transcribe::MedicalVocabulary"
}

resource_schema "aws_transcribe_vocabulary" {
  cloudformation_type_name = "AWS::Transcribe::Vocabulary"
}

resource_schema "aws_transcribe_vocabulary_filter" {
  cloudformation_type_name = "AWS::Transcribe::VocabularyFilter"
}

resource_schema "aws_transfer_agreement" {
  cloudformation_type_name               = "AWS::Transfer::Agreement"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_transfer_certificate" {
  cloudformation_type_name = "AWS::Transfer::Certificate"
}

resource_schema "aws_transfer_connector" {
  cloudformation_type_name = "AWS::Transfer::Connector"
}

resource_schema "aws_transfer_host_key" {
  cloudformation_type_name               = "AWS::Transfer::HostKey"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_transfer_profile" {
  cloudformation_type_name = "AWS::Transfer::Profile"
}

resource_schema "aws_transfer_server" {
  cloudformation_type_name = "AWS::Transfer::Server"
}

resource_schema "aws_transfer_user" {
  cloudformation_type_name               = "AWS::Transfer::User"
  suppress_plural_data_source_generation = true

  # Suppression Reason:
  # PosixProfile/SecondaryGids is of unsupported type for list item validation: number
  # Ref: https://github.com/hashicorp/terraform-provider-awscc/issues/2095
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_plural_data_source    = "structural: no list handler with zero required arguments"
  suppression_reason_resource              = "generation_failed: emitting schema code: PosixProfile/SecondaryGids is of unsupported type for list item validation: number"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: PosixProfile/SecondaryGids is of unsupported type for list item validation: number"
}

resource_schema "aws_transfer_web_app" {
  cloudformation_type_name = "AWS::Transfer::WebApp"
}

resource_schema "aws_transfer_workflow" {
  cloudformation_type_name = "AWS::Transfer::Workflow"
}

resource_schema "aws_translate_parallel_data" {
  cloudformation_type_name = "AWS::Translate::ParallelData"
}

resource_schema "aws_translate_terminology" {
  cloudformation_type_name = "AWS::Translate::Terminology"
}

resource_schema "aws_uxc_account_customization" {
  cloudformation_type_name               = "AWS::UXC::AccountCustomization"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_verifiedpermissions_identity_source" {
  cloudformation_type_name               = "AWS::VerifiedPermissions::IdentitySource"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_verifiedpermissions_policy" {
  cloudformation_type_name               = "AWS::VerifiedPermissions::Policy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_verifiedpermissions_policy_store" {
  cloudformation_type_name = "AWS::VerifiedPermissions::PolicyStore"
}

resource_schema "aws_verifiedpermissions_policy_store_alias" {
  cloudformation_type_name = "AWS::VerifiedPermissions::PolicyStoreAlias"
}

resource_schema "aws_verifiedpermissions_policy_template" {
  cloudformation_type_name               = "AWS::VerifiedPermissions::PolicyTemplate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_voiceid_domain" {
  cloudformation_type_name = "AWS::VoiceID::Domain"
}

resource_schema "aws_vpclattice_access_log_subscription" {
  cloudformation_type_name               = "AWS::VpcLattice::AccessLogSubscription"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_vpclattice_auth_policy" {
  cloudformation_type_name               = "AWS::VpcLattice::AuthPolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_vpclattice_domain_verification" {
  cloudformation_type_name = "AWS::VpcLattice::DomainVerification"

  # Suppression Reason:
  # error generating Terraform resource import examples generation instructions: ../service/cloudformation/schemas/AWS_VpcLattice_DomainVerification.json:
  # emitting schema code: value overwrites Value for Terraform attribute value
  #
  # Ref: https://github.com/hashicorp/terraform-provider-awscc/issues/2901
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: value overwrites Value for Terraform attribute value"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: value overwrites Value for Terraform attribute value"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_vpclattice_listener" {
  cloudformation_type_name               = "AWS::VpcLattice::Listener"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_vpclattice_resource_configuration" {
  cloudformation_type_name = "AWS::VpcLattice::ResourceConfiguration"
}

resource_schema "aws_vpclattice_resource_gateway" {
  cloudformation_type_name = "AWS::VpcLattice::ResourceGateway"
}

resource_schema "aws_vpclattice_resource_policy" {
  cloudformation_type_name               = "AWS::VpcLattice::ResourcePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_vpclattice_rule" {
  cloudformation_type_name               = "AWS::VpcLattice::Rule"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_vpclattice_service" {
  cloudformation_type_name = "AWS::VpcLattice::Service"
}

resource_schema "aws_vpclattice_service_network" {
  cloudformation_type_name = "AWS::VpcLattice::ServiceNetwork"
}

resource_schema "aws_vpclattice_service_network_resource_association" {
  cloudformation_type_name = "AWS::VpcLattice::ServiceNetworkResourceAssociation"
}

resource_schema "aws_vpclattice_service_network_service_association" {
  cloudformation_type_name = "AWS::VpcLattice::ServiceNetworkServiceAssociation"
}

resource_schema "aws_vpclattice_service_network_vpc_association" {
  cloudformation_type_name = "AWS::VpcLattice::ServiceNetworkVpcAssociation"
}

resource_schema "aws_vpclattice_target_group" {
  cloudformation_type_name = "AWS::VpcLattice::TargetGroup"

  # Suppression Reason: duplicate attribute name mapping for CloudFormation property Id
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppression_reason_resource              = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
  suppression_reason_singular_data_source  = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_wafv2_ip_set" {
  cloudformation_type_name               = "AWS::WAFv2::IPSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wafv2_logging_configuration" {
  cloudformation_type_name = "AWS::WAFv2::LoggingConfiguration"
}

resource_schema "aws_wafv2_regex_pattern_set" {
  cloudformation_type_name               = "AWS::WAFv2::RegexPatternSet"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wafv2_rule_group" {
  cloudformation_type_name               = "AWS::WAFv2::RuleGroup"
  frozen_since                           = "2026-09-11"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # Local schema is de-recursed via
  # go run ./internal/tools/derecurse-schema --depth 4 internal/service/cloudformation/schemas/AWS_WAFv2_RuleGroup.json
  # to 4 levels of Statement nesting = 3 chained logical statements (And/Or/Not) above a
  # match statement - parity with terraform-provider-aws's hand-written WAFv2 schemas.
  # Statements deeper than the schema are omitted from state on import/read (a warning
  # diagnostic lists the dropped paths) and updates touching them are rejected.
  # Re-apply the tool after refreshing the schema.
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
  frozen_reason                          = "manual: schema de-recursed to depth 4 by internal/tools/derecurse-schema (recursive Statement definitions, issue: https://github.com/hashicorp/terraform-provider-awscc/issues/95); a refresh would restore the recursive bytes - re-run the tool after refreshing"
}

resource_schema "aws_wafv2_web_acl" {
  cloudformation_type_name               = "AWS::WAFv2::WebACL"
  frozen_since                           = "2026-09-11"
  suppress_plural_data_source_generation = true

  # Latest schema updates are suppressed.
  # Local schema is de-recursed via
  # go run ./internal/tools/derecurse-schema --depth 4 internal/service/cloudformation/schemas/AWS_WAFv2_WebACL.json
  # to 4 levels of Statement nesting = 3 chained logical statements (And/Or/Not) above a
  # match statement - parity with terraform-provider-aws's hand-written WAFv2 schemas.
  # Statements deeper than the schema are omitted from state on import/read (a warning
  # diagnostic lists the dropped paths) and updates touching them are rejected.
  # Re-apply the tool after refreshing the schema.
  # Recursive Attribute Definitions https://github.com/hashicorp/terraform-provider-awscc/issues/95
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
  frozen_reason                          = "manual: schema de-recursed to depth 4 by internal/tools/derecurse-schema (recursive Statement definitions, issue: https://github.com/hashicorp/terraform-provider-awscc/issues/95); a refresh would restore the recursive bytes - re-run the tool after refreshing"
}

resource_schema "aws_wafv2_web_acl_association" {
  cloudformation_type_name               = "AWS::WAFv2::WebACLAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wellarchitected_agent_context" {
  cloudformation_type_name               = "AWS::WellArchitected::AgentContext"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wellarchitected_agent_goal" {
  cloudformation_type_name               = "AWS::WellArchitected::AgentGoal"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wellarchitected_agent_organizational_profile" {
  cloudformation_type_name = "AWS::WellArchitected::AgentOrganizationalProfile"
}

resource_schema "aws_wellarchitected_agent_profile" {
  cloudformation_type_name = "AWS::WellArchitected::AgentProfile"
}

resource_schema "aws_wellarchitected_agent_profile_policy" {
  cloudformation_type_name               = "AWS::WellArchitected::AgentProfilePolicy"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wellarchitected_lens" {
  cloudformation_type_name = "AWS::WellArchitected::Lens"
}

resource_schema "aws_wellarchitected_profile" {
  cloudformation_type_name = "AWS::WellArchitected::Profile"
}

resource_schema "aws_wellarchitected_review_template" {
  cloudformation_type_name = "AWS::WellArchitected::ReviewTemplate"
}

resource_schema "aws_wellarchitected_workload" {
  cloudformation_type_name = "AWS::WellArchitected::Workload"
}

resource_schema "aws_wickr_network" {
  cloudformation_type_name = "AWS::Wickr::Network"
}

resource_schema "aws_wisdom_ai_agent" {
  cloudformation_type_name               = "AWS::Wisdom::AIAgent"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
  frozen_reason                          = "generation_failed: resource: emitting schema code: Configuration/OrchestrationAIAgentConfiguration/InputSchemas is of unsupported type: list of undefined schema; singular_data_source: emitting schema code: Configuration/OrchestrationAIAgentConfiguration/InputSchemas is of unsupported type: list of undefined schema"
  frozen_since                           = "2026-11-11"
}

resource_schema "aws_wisdom_ai_agent_version" {
  cloudformation_type_name               = "AWS::Wisdom::AIAgentVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_ai_guardrail" {
  cloudformation_type_name               = "AWS::Wisdom::AIGuardrail"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_ai_guardrail_version" {
  cloudformation_type_name               = "AWS::Wisdom::AIGuardrailVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_ai_prompt" {
  cloudformation_type_name               = "AWS::Wisdom::AIPrompt"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_ai_prompt_version" {
  cloudformation_type_name               = "AWS::Wisdom::AIPromptVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_assistant" {
  cloudformation_type_name = "AWS::Wisdom::Assistant"
}

resource_schema "aws_wisdom_assistant_association" {
  cloudformation_type_name               = "AWS::Wisdom::AssistantAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_content" {
  cloudformation_type_name               = "AWS::Wisdom::Content"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_content_association" {
  cloudformation_type_name               = "AWS::Wisdom::ContentAssociation"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_knowledge_base" {
  cloudformation_type_name = "AWS::Wisdom::KnowledgeBase"
}

resource_schema "aws_wisdom_message_template" {
  cloudformation_type_name               = "AWS::Wisdom::MessageTemplate"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_message_template_version" {
  cloudformation_type_name               = "AWS::Wisdom::MessageTemplateVersion"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_wisdom_quick_response" {
  cloudformation_type_name               = "AWS::Wisdom::QuickResponse"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_workspaces_connection_alias" {
  cloudformation_type_name = "AWS::WorkSpaces::ConnectionAlias"
}

resource_schema "aws_workspaces_directory" {
  cloudformation_type_name = "AWS::WorkSpaces::Directory"
}

resource_schema "aws_workspaces_workspace" {
  cloudformation_type_name = "AWS::WorkSpaces::Workspace"

  # Suppression Reason:
  # WorkspaceId overwrites Id for Terraform attribute workspace_id.
  # https://github.com/hashicorp/terraform-provider-awscc/issues/3021
  suppress_resource_generation             = true
  suppress_singular_data_source_generation = true
  suppress_plural_data_source_generation   = true
  suppression_reason_resource              = "generation_failed: emitting schema code: WorkspaceId overwrites Id for Terraform attribute workspace_id"
  suppression_reason_singular_data_source  = "generation_failed: emitting schema code: WorkspaceId overwrites Id for Terraform attribute workspace_id"
  suppression_reason_plural_data_source    = "manual: lift candidate; generates and compiles cleanly as of 2026-09-09 (bigdiffer -heal); suppression retained pending a batched lift"
}

resource_schema "aws_workspaces_workspace_ip_group" {
  cloudformation_type_name = "AWS::WorkSpaces::WorkspaceIpGroup"
}

resource_schema "aws_workspaces_workspaces_pool" {
  cloudformation_type_name = "AWS::WorkSpaces::WorkspacesPool"
}

resource_schema "aws_workspacesthinclient_environment" {
  cloudformation_type_name = "AWS::WorkSpacesThinClient::Environment"
}

resource_schema "aws_workspacesweb_browser_settings" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::BrowserSettings"
}

resource_schema "aws_workspacesweb_data_protection_settings" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::DataProtectionSettings"
}

resource_schema "aws_workspacesweb_identity_provider" {
  cloudformation_type_name               = "AWS::WorkSpacesWeb::IdentityProvider"
  suppress_plural_data_source_generation = true
  suppression_reason_plural_data_source  = "structural: no list handler with zero required arguments"
}

resource_schema "aws_workspacesweb_ip_access_settings" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::IpAccessSettings"
}

resource_schema "aws_workspacesweb_network_settings" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::NetworkSettings"
}

resource_schema "aws_workspacesweb_portal" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::Portal"
}

resource_schema "aws_workspacesweb_session_logger" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::SessionLogger"
}

resource_schema "aws_workspacesweb_trust_store" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::TrustStore"
}

resource_schema "aws_workspacesweb_user_access_logging_settings" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::UserAccessLoggingSettings"
}

resource_schema "aws_workspacesweb_user_settings" {
  cloudformation_type_name = "AWS::WorkSpacesWeb::UserSettings"
}

resource_schema "aws_workspacesinstances_volume" {
  cloudformation_type_name = "AWS::WorkspacesInstances::Volume"
}

resource_schema "aws_workspacesinstances_volume_association" {
  cloudformation_type_name = "AWS::WorkspacesInstances::VolumeAssociation"
}

resource_schema "aws_workspacesinstances_workspace_instance" {
  cloudformation_type_name = "AWS::WorkspacesInstances::WorkspaceInstance"
}

resource_schema "aws_xray_group" {
  cloudformation_type_name = "AWS::XRay::Group"
}

resource_schema "aws_xray_resource_policy" {
  cloudformation_type_name = "AWS::XRay::ResourcePolicy"
}

resource_schema "aws_xray_sampling_rule" {
  cloudformation_type_name = "AWS::XRay::SamplingRule"
}

resource_schema "aws_xray_transaction_search_config" {
  cloudformation_type_name = "AWS::XRay::TransactionSearchConfig"
}
