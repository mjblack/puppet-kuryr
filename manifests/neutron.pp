# == Class: kuryr::neutron
#
# Configure the [neutron] section of kuryr.conf
#
# === Parameters
#
# [*auth_url*]
#   (Optional) Authentication URL
#   Defaults to undef
#
# [*auth_type*]
#   (Optional) Authentication type to load
#   Defaults to undef
#
# [*cafile*]
#   (Optional) PEM encoded Certificate Authority to use when verifying HTTPs connections
#   Defaults to undef
#
# [*certfile*]
#   (Optional) PEM encoded client certificate cert file
#   Defaults to undef
#
# [*collect_timing*]
#   (Optional) Collect per-API call timing information
#   Defaults to false
#
# [*default_domain_id*]
#   (Optional) Optional domain ID to use with v3 and v2 parameters
#   Defaults to undef
#
# [*default_domain_name*]
#   (Optional) Optional domain name to use with v3 API and v2 parameters
#   Defaults to undef
#
# [*default_subnetpool_v4*]
#   (Optional) Name of default subnetpool version 4
#   Defaults to 'kuryr'
#
# [*default_subnetpool_v6*]
#   (Optional) Name of default subnetpool version 6
#   Defaults to 'kuryr6'
#
# [*domain_id*]
#   (Optional) Domain ID to scope to
#   Defaults to undef
#
# [*domain_name*]
#   (Optional) Domain name to scope to
#   Defaults to undef
#
# [*enable_dhcp*]
#   (Optional) Enable or Disable dhcp for neutron subnets
#   Defaults to 'True'
#
# [*endpoint_type*]
#   (Optional) Type of the neutron endpoint to use
#   Defaults to 'public'
#
# [*insecure*]
#   (Optional) Verify HTTPS connections
#   Defaults to false
#
# [*keyfile*]
#   (Optional) PEM encoded client certificate key file
#   Defaults to undef
#
# [*password*]
#   (Optional) User's password
#   Defaults to undef
#
# [*project_domain_id*]
#   (Optional) Domain ID containing project
#   Defaults to undef
#
# [*project_domain_name*]
#   (Optional) Domain name containing project
#   Defaults to undef
#
# [*project_id*]
#   (Optional) Project ID to scope to
#   Defaults to undef
#
# [*project_name*]
#   (Optional) Project name to scope to
#   Defaults to undef
#
# [*region_name*]
#   (Optional) Region name of the neutron endpoint to use
#   Defaults to undef
#
# [*split_loggers*]
#   (Optional) Log requests to multiple loggers
#   Defaults to false
#
# [*system_scope*]
#   (Optional) Scope for system operations
#   Defaults to undef
#
# [*tenant_id*]
#   (Optional) Tenant ID
#   Defaults to undef
#
# [*tenant_name*]
#   (Optional) Tenant Name
#   Defaults to undef
#
# [*timeout*]
#   (Optional) Timeout value for http requests
#   Defaults to undef
#
# [*token*]
#   (Optional) Token
#   Defaults to undef
#
# [*trust_id*]
#   (Optional) ID of the trust to use as a trustee use
#   Defaults to undef
#
# [*user_domain_id*]
#   (Optional) User's domain id
#   Defaults to undef
#
# [*user_domain_name*]
#   (Optional) User's domain name
#   Defaults to undef
#
# [*user_id*]
#   (Optional) User id
#   Defaults to undef
#
# [*username*]
#   (Optional) Username
#   Defaults to undef
#
# [*vif_plugging_is_fatal*]
#   (Optional) Whether a plugging operation is failed if the port to plug does not become active
#   Defaults to false
#
# [*vif_plugging_timeout*]
#   (Optional) Seconds to wait for port to become active
#   Defaults to 0
#
class kuryr::neutron (
  $password,
  $auth_url                    = "http://127.0.0.1:5000",
  $auth_type                   = "password",
  $default_domain_name         = "Default",
  $default_subnetpool_v4       = 'kuryr',
  $default_subnetpool_v6       = 'kuryr6',
  $enable_dhcp                 = 'True',
  $endpoint_type               = 'public',
  $insecure                    = false,
  $project_domain_name         = "Default",
  $project_name                = "services",
  $region_name                 = "RegionOne",
  $split_loggers               = false,
  $system_scope                = "all",
  $timeout                     = $facts['os_service_default'],
  $token                       = $facts['os_service_default'],
  $trust_id                    = $facts['os_service_default'],
  $user_domain_name            = "Default",
  $username                    = "kuryr",
  $vif_plugging_is_fatal       = false,
  $vif_plugging_timeout        = $facts['os_service_default'],
) {

  include kuryr::deps

  # Create neutron configuration section
  kuryr_config {
    'neutron/auth_url':                    value => $auth_url;
    'neutron/auth_type':                   value => $auth_type;
    'neutron/default_domain_name':         value => $default_domain_name;
    'neutron/default_subnetpool_v4':       value => $default_subnetpool_v4;
    'neutron/default_subnetpool_v6':       value => $default_subnetpool_v6;
    'neutron/enable_dhcp':                 value => $enable_dhcp;
    'neutron/endpoint_type':               value => $endpoint_type;
    'neutron/insecure':                    value => $insecure;
    'neutron/password':                    value => $password;
    'neutron/project_domain_name':         value => $project_domain_name;
    'neutron/project_name':                value => $project_name;
    'neutron/region_name':                 value => $region_name;
    'neutron/split_loggers':               value => $split_loggers;
    'neutron/system_scope':                value => $system_scope;
    'neutron/timeout':                     value => $timeout;
    'neutron/token':                       value => $token;
    'neutron/trust_id':                    value => $trust_id;
    'neutron/user_domain_name':            value => $user_domain_name;
    'neutron/username':                    value => $username;
    'neutron/vif_plugging_is_fatal':       value => $vif_plugging_is_fatal;
    'neutron/vif_plugging_timeout':        value => $vif_plugging_timeout;
  }
} 
