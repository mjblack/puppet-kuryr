# Example: Using kuryr_config type directly
#
# This example shows how to use the kuryr_config type to manage
# individual configuration settings in kuryr.conf, similar to
# how nova_config and zun_config work in other OpenStack modules.

# Ensure the configuration file exists
file { '/etc/kuryr/kuryr.conf':
  ensure => 'file',
  owner  => 'root',
  group  => 'root',
  mode   => '0644',
}

# Configure DEFAULT section settings
kuryr_config { 'DEFAULT/debug':
  value => 'true',
}

kuryr_config { 'DEFAULT/verbose':
  value => 'true',
}

kuryr_config { 'DEFAULT/log_dir':
  value => '/var/log/kuryr',
}

# Configure neutron section settings
kuryr_config { 'neutron/auth_url':
  value => 'http://controller:5000/v3',
}

kuryr_config { 'neutron/username':
  value => 'kuryr',
}

kuryr_config { 'neutron/password':
  value => 'secret_password',
  secret => true,  # Hide from logs
}

kuryr_config { 'neutron/project_name':
  value => 'service',
}

kuryr_config { 'neutron/project_domain_name':
  value => 'Default',
}

kuryr_config { 'neutron/user_domain_name':
  value => 'Default',
}

kuryr_config { 'neutron/auth_type':
  value => 'password',
}

kuryr_config { 'neutron/region_name':
  value => 'RegionOne',
}

# Configure kubernetes section settings
kuryr_config { 'kubernetes/api_root':
  value => 'http://127.0.0.1:8080',
}

kuryr_config { 'kubernetes/service_subnet':
  value => '10.96.0.0/12',
}

kuryr_config { 'kubernetes/pod_subnet':
  value => '10.244.0.0/16',
}

# Configure ovs section settings
kuryr_config { 'ovs/bridge_name':
  value => 'br-int',
}

kuryr_config { 'ovs/port_name':
  value => 'kuryr-pod',
}

# Configure cni_daemon section settings
kuryr_config { 'cni_daemon/periodic_worker_interval':
  value => '30',
}

# Remove a setting (set to absent)
kuryr_config { 'DEFAULT/use_syslog':
  ensure => 'absent',
} 
