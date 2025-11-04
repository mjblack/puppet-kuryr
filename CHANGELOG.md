# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2024-01-XX

### Added
- Initial release of the Kuryr Puppet module
- Main `kuryr` class with comprehensive parameter support
- `kuryr::install` class for package management
- `kuryr::config` class for configuration management
- `kuryr::service` class for service management
- `kuryr::cni` class for CNI plugin configuration
- `kuryr::keystone::auth` class for Keystone user and role management
- `kuryr_config` type for managing individual configuration settings
- Comprehensive configuration template with default values
- CNI configuration template
- Systemd service template
- Basic RSpec tests for the main class
- Example manifests for different use cases
- Hiera data with default configuration
- Basic Puppet tasks for service management
- Comprehensive documentation in README.md
- Support for multiple operating systems (RedHat/CentOS, Debian/Ubuntu)

### Features
- Flexible configuration management through Hiera or class parameters
- Selective management of packages, services, configuration, and CNI
- Support for both installation and removal of Kuryr
- Comprehensive logging and debugging options
- OpenStack Neutron integration configuration
- Kubernetes API configuration
- OVS bridge configuration
- CNI daemon configuration

### Supported Operating Systems
- CentOS 7, 8, 9
- RedHat 7, 8, 9
- Oracle Linux 7
- Scientific Linux 7
- Rocky Linux 8
- AlmaLinux 8
- Debian 10, 11, 12
- Ubuntu 18.04, 20.04, 22.04 