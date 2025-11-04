require 'puppet/type/openstack_config'

Puppet::Type.newtype(:kuryr_config) do
  ensurable

  newparam(:name, namevar: true) do
    desc 'Section/setting name to manage from kuryr.conf'
    newvalues(%r{\S+/\S+})
  end

  newparam(:ensure_absent_val) do
    desc 'A value that is specified as the value property will behave as if ensure => absent was specified'
    defaultto('<SERVICE DEFAULT>')
  end

  # Removed autorequire for kuryr::install::end as install class no longer exists

  newproperty(:value, array_matching: :all) do
    desc 'The value of the setting to be defined.'
    def insync?(is)
      return true if @should.empty?
      return false unless is.is_a?(Array)
      return false unless is.length == @should.length

      (
        is & @should == is or
        is & @should.map(&:to_s) == is
      )
    end
    munge do |value|
      value = value.to_s.strip
      value.capitalize! if %r{^(true|false)$}i.match?(value)
      value
    end
    newvalue(%r{^[\S ]*$})

    def is_to_s(currentvalue)
      return '[old secret redacted]' if resource.secret?

      currentvalue
    end

    def should_to_s(newvalue)
      return '[new secret redacted]' if resource.secret?

      newvalue
    end
  end

  newparam(:secret, boolean: true) do
    desc 'Whether to hide the value from Puppet logs. Defaults to `false`.'

    newvalues(:true, :false)

    defaultto false
  end
end
