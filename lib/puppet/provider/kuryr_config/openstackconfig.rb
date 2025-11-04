Puppet::Type.type(:kuryr_config).provide(
  :openstackconfig,
  parent: Puppet::Type.type(:openstack_config).provider(:ruby),
) do
  def self.file_path
    '/etc/kuryr/kuryr.conf'
  end
end
