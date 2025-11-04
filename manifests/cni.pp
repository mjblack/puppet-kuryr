# @summary Configure Kuryr CNI plugin
#
# @param daemon_host
#   The host of the Kuryr daemon
# @param daemon_port
#   The port of the Kuryr daemon

class kuryr::cni (
  String $daemon_host      = '127.0.0.1',
  String $daemon_port      = '5036',
) {

  include kuryr::deps
  
  file { "/etc/kuryr/kuryr-cni.conf":
    ensure  => 'file',
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('kuryr/kuryr-cni.conf.erb'),
    tag     => 'kuryr-config-file',
  }

  file { '/etc/cni/net.d/10-kuryr.conf':
    ensure  => 'file',
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('kuryr/10-kuryr.conf.erb'),
    tag     => 'kuryr-config-file',
  }
} 
