# Advanced Kuryr configuration example
# This example shows how to configure Kuryr with custom settings

class { 'kuryr':
  kuryr_config => {
    'DEFAULT' => {
      'debug' => true,
      'log_dir' => '/var/log/kuryr',
      'log_file' => 'kuryr.log',
    },
    'kubernetes' => {
      'api_root' => 'http://kubernetes-master:8080',
      'service_subnet' => '10.96.0.0/12',
      'pod_subnet' => '10.244.0.0/16',
      'pod_router' => '10.244.0.1',
      'pod_ip_pool' => '10.244.0.0/16',
    },
    'neutron' => {
      'auth_url' => 'http://openstack-controller:5000/v3',
      'username' => 'kuryr',
      'password' => 'your-secure-password',
      'project_name' => 'service',
      'project_domain_name' => 'Default',
      'user_domain_name' => 'Default',
      'auth_type' => 'password',
      'region_name' => 'RegionOne',
      'endpoint_type' => 'internal',
    },
    'ovs' => {
      'bridge_name' => 'br-int',
      'port_name' => 'kuryr-pod',
      'veth_peer_name' => 'kuryr-pod-peer',
    },
    'cni_daemon' => {
      'periodic_worker_interval' => 30,
    },
  },
  manage_package => true,
  manage_service => true,
  manage_config => true,
  manage_cni => true,
} 
