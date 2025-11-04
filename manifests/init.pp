# @summary A Puppet module to install and configure Kuryr CNI plugin
#
# @example Basic usage
#   include kuryr
#
# @example With custom configuration
#   class { 'kuryr':
#     package_name => 'custom-kuryr-package',
#     service_name => 'custom-kuryr-service',
#     deployment_type => 'nested-containers',
#     debug => true,
#     enabled_drivers => ['veth', 'macvlan'],
#   }
#
# @param package_name
#   The name of the Kuryr package to install
# @param package_ensure
#   The version of the Kuryr package to install
# @param service_name
#   The name of the Kuryr service
# @param service_ensure
#   Whether the Kuryr service should be running
# @param service_enable
#   Whether the Kuryr service should be enabled at boot
# @param bindir
#   Directory where Kuryr binaries are installed
# @param deployment_type
#   Type of deployment (baremetal or nested-containers)
# @param debug
#   Enable debug mode
# @param log_file
#   Path to the log file
# @param default_driver
#   Default binding driver to use
# @param enabled_drivers
#   Array of enabled binding drivers
# @param link_iface
#   Interface to use for link binding
class kuryr (
  String $package_name                                 = 'python3-kuryr-libnetwork',
  String $package_ensure                               = 'present',
  String $service_name                                 = 'kuryr-libnetwork',
  Enum['running', 'stopped'] $service_ensure           = 'running',
  Boolean $service_enable                              = true,
  String $bindir                                       = $facts['os_service_default'],
  Enum['baremetal', 'nested-containers'] $deployment_type = 'baremetal',
  $debug                                               = $facts['os_service_default'],
  String $log_file                                     = $facts['os_service_default'],
  String $default_driver                               = $facts['os_service_default'],
  Array[String] $enabled_drivers                       = [],
  String $link_iface                                   = $facts['os_service_default'],
) {

  include kuryr::deps

  # file { '/etc/kuryr':
  #   ensure => 'directory',
  #   owner  => 'root',
  #   group  => 'root',
  #   mode   => '0755',
  #   tag    => 'kuryr-config-dir',
  # }

  package { $package_name:
    ensure => $package_ensure,
    tag    => 'kuryr-package',
  }

  service { $service_name:
    ensure => $service_ensure,
    enable => $service_enable,
    tag    => 'kuryr-service',
  }

  if empty($enabled_drivers) {
    $enabled_drivers_real = $facts['os_service_default']
  } else {
    $enabled_drivers_real = $enabled_drivers
  }

  kuryr_config {
    'DEFAULT/bindir':                    value => $bindir;
    'DEFAULT/deployment_type':           value => $deployment_type;
    'DEFAULT/debug':                     value => $debug;
    'DEFAULT/log_file':                  value => $log_file;
    'binding/default_driver':            value => $default_driver;
    'binding/enabled_drivers':           value => $enabled_drivers_real;
    'binding/link_iface':                value => $link_iface;
  }
} 
