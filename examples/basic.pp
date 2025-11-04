# Example: Basic Kuryr installation
#
# This example shows a basic installation of Kuryr with default settings.

class { 'kuryr':
  # Install the main Kuryr package and dependencies
  package_name => 'python3-kuryr',
  package_ensure => 'present',
  install_dependencies => true,
  dependencies => ['kuryr-libnetwork'],
  
  # Configure basic neutron settings
  kuryr_config => {
    'neutron' => {
      'auth_url' => 'http://controller:5000/v3',
      'username' => 'kuryr',
      'password' => 'password',
      'project_name' => 'service',
      'project_domain_name' => 'Default',
      'user_domain_name' => 'Default',
    },
  },
} 
 