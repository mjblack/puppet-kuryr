# kuryr

A Puppet module to install and configure Kuryr, a CNI plugin that allows Kubernetes to use OpenStack networking.

## Table of Contents

1. [Description](#description)
1. [Setup - The basics of getting started with kuryr](#setup)
    * [What kuryr affects](#what-kuryr-affects)
    * [Setup requirements](#setup-requirements)
    * [Beginning with kuryr](#beginning-with-kuryr)
1. [Usage - Configuration options and additional functionality](#usage)
1. [Reference - An under-the-hood peek at what the module is doing](#reference)
1. [Limitations - OS compatibility, etc.](#limitations)
1. [Development - Guide for contributing to the module](#development)

## Description

This Puppet module installs and configures Kuryr, which is a Container Network Interface (CNI) plugin that enables Kubernetes to use OpenStack Neutron networking. Kuryr allows Kubernetes pods to be connected to OpenStack networks, providing seamless integration between Kubernetes and OpenStack environments.

The module provides:
- Installation of Kuryr packages and dependencies
- Configuration of Kuryr services
- Management of CNI configuration files
- Service management for Kuryr daemons

## Setup

### What kuryr affects

This module will:
- Install Kuryr packages (`kuryr-kubernetes`, `python3-kuryr-kubernetes`, `kuryr-cni`)
- Create configuration directories (`/etc/kuryr`, `/var/log/kuryr`)
- Manage the Kuryr configuration file (`/etc/kuryr/kuryr.conf`)
- Configure CNI plugin files (`/etc/cni/net.d/10-kuryr.conf`)
- Manage the Kuryr service (`kuryr-kubernetes`)

### Setup Requirements

- Puppet 7.24 or higher
- Access to package repositories containing Kuryr packages
- OpenStack environment with Neutron networking
- Kubernetes cluster

### Beginning with kuryr

The simplest way to get started is to include the module with default settings:

```puppet
include kuryr
```

This will install Kuryr with default configuration suitable for basic OpenStack integration.

## Usage

### Basic Installation

```puppet
include kuryr
```

### Custom Configuration

```puppet
class { 'kuryr':
  kuryr_config => {
    'DEFAULT' => {
      'debug' => true,
    },
    'neutron' => {
      'auth_url' => 'http://controller:5000/v3',
      'username' => 'kuryr',
      'password' => 'your-secure-password',
      'project_name' => 'service',
      'project_domain_name' => 'Default',
      'user_domain_name' => 'Default',
    },
  },
}
```

### Advanced Configuration

```puppet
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
}
```

### Selective Management

```puppet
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
```

## Reference

### Classes

#### `kuryr`

The main class that manages the Kuryr installation and configuration.

**Parameters:**

- `ensure` (Enum['present', 'absent']): Whether to install or remove Kuryr. Default: 'present'
- `package_name` (String): The name of the Kuryr package to install. Default: 'kuryr-kubernetes'
- `package_ensure` (String): The version of the Kuryr package to install. Default: 'present'
- `service_name` (String): The name of the Kuryr service. Default: 'kuryr-kubernetes'
- `service_ensure` (Enum['running', 'stopped']): Whether the Kuryr service should be running. Default: 'running'
- `service_enable` (Boolean): Whether the Kuryr service should be enabled at boot. Default: true
- `config_file` (Stdlib::Absolutepath): Path to the Kuryr configuration file. Default: '/etc/kuryr/kuryr.conf'
- `kuryr_config` (Hash): Hash of configuration options for Kuryr. Default: {}
- `manage_package` (Boolean): Whether to manage the Kuryr package. Default: true
- `manage_service` (Boolean): Whether to manage the Kuryr service. Default: true
- `manage_config` (Boolean): Whether to manage the Kuryr configuration file. Default: true
- `manage_cni` (Boolean): Whether to manage CNI configuration. Default: true
- `config_owner` (String): Owner of the configuration file. Default: 'root'
- `config_group` (String): Group of the configuration file. Default: 'root'
- `config_mode` (String): Mode of the configuration file. Default: '0644'
- `install_dependencies` (Boolean): Whether to install additional dependencies. Default: true
- `dependencies` (Array[String]): Array of additional packages to install. Default: ['python3-kuryr-kubernetes', 'kuryr-cni']

#### `kuryr::install`

Manages the installation of Kuryr packages and dependencies.

**Parameters:**

- `package_name` (String): The name of the Kuryr package to install. Default: 'kuryr-kubernetes'
- `package_ensure` (String): The version of the Kuryr package to install. Default: 'present'
- `install_dependencies` (Boolean): Whether to install additional dependencies. Default: true
- `dependencies` (Array[String]): Array of additional packages to install. Default: ['python3-kuryr-kubernetes', 'kuryr-cni']

#### `kuryr::config`

Manages the configuration of Kuryr.

**Parameters:**

- `config_file` (Stdlib::Absolutepath): Path to the Kuryr configuration file. Default: '/etc/kuryr/kuryr.conf'
- `kuryr_config` (Hash): Hash of configuration options for Kuryr. Default: {}
- `config_owner` (String): Owner of the configuration file. Default: 'root'
- `config_group` (String): Group of the configuration file. Default: 'root'
- `config_mode` (String): Mode of the configuration file. Default: '0644'

#### `kuryr::service`

Manages the Kuryr service.

**Parameters:**

- `service_name` (String): The name of the Kuryr service. Default: 'kuryr-kubernetes'
- `service_ensure` (Enum['running', 'stopped']): Whether the Kuryr service should be running. Default: 'running'
- `service_enable` (Boolean): Whether the Kuryr service should be enabled at boot. Default: true
- `service_provider` (Optional[String]): The service provider to use. Default: undef

#### `kuryr::cni`

Manages CNI configuration for Kuryr.

**Parameters:**

- `cni_conf_dir` (Stdlib::Absolutepath): Directory for CNI configuration files. Default: '/etc/cni/net.d'
- `cni_bin_dir` (Stdlib::Absolutepath): Directory for CNI binary files. Default: '/opt/cni/bin'
- `cni_conf_file` (String): Name of the CNI configuration file. Default: '10-kuryr.conf'
- `manage_cni_conf` (Boolean): Whether to manage CNI configuration. Default: true
- `manage_cni_bin` (Boolean): Whether to manage CNI binaries. Default: true

### Types

#### `kuryr_config`

The `kuryr_config` provider is a child of the `ini_setting` provider. It allows you to write an entry in the `/etc/kuryr/kuryr.conf` file.

```puppet
kuryr_config { 'DEFAULT/debug':
  value => true,
}
```

This will write `debug=true` in the `[DEFAULT]` section.

**Parameters:**

- `name` (String): Section/setting name to manage from `kuryr.conf` (required)
- `value` (String): The value of the setting to be defined (required)
- `path` (String): The path to the kuryr.conf file. Default: '/etc/kuryr/kuryr.conf'
- `secret` (Boolean): Whether to hide the value from Puppet logs. Default: false
- `ensure_absent_val` (String): A value that will behave as if `ensure => absent` was specified. Default: '<SERVICE DEFAULT>'
- `replace` (Boolean): Whether to replace a value that is present but differs. Default: true

**Examples:**

```puppet
# Enable debug logging
kuryr_config { 'DEFAULT/debug':
  value => true,
}

# Set Neutron authentication URL
kuryr_config { 'neutron/auth_url':
  value => 'http://openstack-controller:5000/v3',
}

# Set password (hidden from logs)
kuryr_config { 'neutron/password':
  value => 'your-secure-password',
  secret => true,
}
```

## Limitations

- This module is designed for Linux systems (RedHat/CentOS, Debian/Ubuntu)
- Requires access to package repositories containing Kuryr packages
- Requires an existing OpenStack environment with Neutron networking
- Requires an existing Kubernetes cluster
- The module assumes standard file paths and service names

## Development

### Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

### Testing

This module includes RSpec tests. To run the tests:

```bash
bundle install
bundle exec rake spec
```

### Building

To build the module:

```bash
pdk build
```

## Release Notes

### Version 0.1.0

- Initial release
- Basic installation and configuration support
- CNI plugin configuration
- Service management
- Comprehensive documentation
