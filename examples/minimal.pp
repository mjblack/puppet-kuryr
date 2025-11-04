# Minimal Kuryr configuration example
# This example shows how to install Kuryr with minimal configuration

class { 'kuryr':
  manage_service => false,  # Don't start the service automatically
  manage_cni => false,      # Don't configure CNI automatically
  kuryr_config => {
    'DEFAULT' => {
      'debug' => false,
    },
    'neutron' => {
      'auth_url' => 'http://controller:5000/v3',
      'username' => 'kuryr',
      'password' => 'password',
      'project_name' => 'service',
    },
  },
} 
