# Example usage of kuryr_config type
# This example shows how to use the kuryr_config type to manage individual
# configuration settings in the kuryr.conf file

# Enable debug logging
kuryr_config { 'DEFAULT/debug':
  value => true,
}

# Set log directory
kuryr_config { 'DEFAULT/log_dir':
  value => '/var/log/kuryr',
}

# Configure Kubernetes API endpoint
kuryr_config { 'kubernetes/api_root':
  value => 'http://kubernetes-master:8080',
}

# Configure Neutron authentication
kuryr_config { 'neutron/auth_url':
  value => 'http://openstack-controller:5000/v3',
}

kuryr_config { 'neutron/username':
  value => 'kuryr',
}

kuryr_config { 'neutron/password':
  value => 'your-secure-password',
  secret => true,
}

kuryr_config { 'neutron/project_name':
  value => 'service',
}

# Configure OVS bridge
kuryr_config { 'ovs/bridge_name':
  value => 'br-int',
}

# Configure CNI daemon settings
kuryr_config { 'cni_daemon/periodic_worker_interval':
  value => '30',
} 
