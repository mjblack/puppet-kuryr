# @summary Create Kuryr user and assign admin role in a project using puppet-keystone
#
# This manifest creates the Kuryr service user in Keystone and assigns it the admin role
# in the specified project. It is modeled after the keystone/auth.pp manifests in
# puppet-nova and puppet-neutron.
#
# @param username
#   The name of the Kuryr user to create (default: 'kuryr')
# @param password
#   The password for the Kuryr user (required)
# @param project_name
#   The project to which the Kuryr user will be assigned (default: 'services')
# @param user_domain
#   The domain for the Kuryr user (default: 'Default')
# @param project_domain
#   The domain for the project (default: 'Default')
# @param email
#   The email address for the Kuryr user (optional)
# @param system_scope
#   Scope for system operations (default: undef)
# @param system_roles
#   System roles to assign to the user (default: undef)
#
class kuryr::keystone::auth (
  String $username                    = 'kuryr',
  String $password,
  String $project_name                = 'services',
  String $user_domain                 = 'Default',
  String $project_domain              = 'Default',
  Optional[String] $email             = "${username}@localhost",
  Optional[String] $system_scope      = 'all',
  Array[String] $system_roles         = [],
) {

  # Ensure the user exists
  keystone_user { "${username}::${user_domain}":
    ensure   => present,
    enabled  => true,
    password => $password,
    email    => $email,
  }

  # Ensure the admin role exists
  keystone_role { 'admin':
    ensure => present,
  }

  # Assign the admin role to the user in the project
  keystone_user_role { "${username}::${user_domain}@${project_name}::${project_domain}":
    ensure => present,
    roles  => ['admin'],
  }

  unless empty($system_roles) {
    ensure_resource('keystone_user_role', "${username}@::::${system_scope}", {
      ensure => present,
      roles  => $system_roles,
    })
  }
} 
