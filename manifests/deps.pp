# == Class: kuryr::deps
#
# Dependencies for the kuryr module
#
class kuryr::deps {
  # This class is a placeholder for dependency management.
  # The anchor resource is not available in all test environments, so we omit it here.

  anchor { 'kuryr::install::begin': }
  -> Package<| tag == 'kuryr-package' |>
  ~> anchor { 'kuryr::install::end': }
  -> anchor { 'kuryr::config::begin': }
  -> File<| tag == 'kuryr-config-dir' |>
  -> File<| tag == 'kuryr-config-file' |>
  -> Kuryr_config<||>
  ~> anchor { 'kuryr::config::end': }
  -> anchor { 'kuryr::service::begin': }
  -> Service<| tag == 'kuryr-service' |>
  ~> anchor { 'kuryr::service::end': }

  Kuryr_config<||> ~> Service<| tag == 'kuryr-service' |>
  Anchor['kuryr::install::end'] -> Anchor['kuryr::config::begin']
  Anchor['kuryr::config::begin'] -> Kuryr_config<||> ~> Anchor['kuryr::config::end']
  Anchor['kuryr::install::end'] ~> Anchor['kuryr::service::begin']
  Anchor['kuryr::config::end'] ~> Anchor['kuryr::service::begin']
} 
