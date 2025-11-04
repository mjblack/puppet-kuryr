# Example: Configure Kuryr neutron settings
#
# This example shows how to configure the [neutron] section of kuryr.conf
# with authentication and networking settings.

# Basic neutron configuration with authentication
class { 'kuryr::neutron':
  auth_url              => 'http://controller:5000/v3',
  username              => 'kuryr',
  password              => 'secret',
  project_name          => 'service',
  project_domain_name   => 'Default',
  user_domain_name      => 'Default',
  region_name           => 'RegionOne',
  endpoint_type         => 'public',
}

# Advanced neutron configuration with SSL and custom settings
class { 'kuryr::neutron':
  auth_url                => 'https://controller:5000/v3',
  username                => 'kuryr',
  password                => 'secret',
  project_name            => 'service',
  project_domain_name     => 'Default',
  user_domain_name        => 'Default',
  region_name             => 'RegionOne',
  endpoint_type           => 'admin',
  cafile                  => '/etc/ssl/certs/ca-certificates.crt',
  certfile                => '/etc/kuryr/cert.pem',
  keyfile                 => '/etc/kuryr/key.pem',
  insecure                => false,
  timeout                 => 30,
  default_subnetpool_v4   => 'kuryr-pool-v4',
  default_subnetpool_v6   => 'kuryr-pool-v6',
  enable_dhcp             => 'True',
  vif_plugging_is_fatal   => false,
  vif_plugging_timeout    => 60,
  collect_timing          => true,
  split_loggers           => false,
}

# Minimal neutron configuration (uses defaults)
class { 'kuryr::neutron': }

# Disable neutron configuration in main kuryr class
class { 'kuryr':
  manage_neutron => false,
} 
