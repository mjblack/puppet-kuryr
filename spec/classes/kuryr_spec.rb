require 'spec_helper'

describe 'kuryr' do
  on_supported_os({
                    supported_os: [
                      {
                        'operatingsystem' => 'CentOS',
                        'operatingsystemrelease' => ['9'],
                      },
                      {
                        'operatingsystem' => 'Ubuntu',
                        'operatingsystemrelease' => ['22.04'],
                      },
                    ]
                  }).each do |os, facts|
    context "on #{os}" do
      let(:facts) do
        facts.merge!(OSDefaults.get_facts)
      end

      context 'with default parameters' do
        it { is_expected.to contain_class('kuryr') }
        it { is_expected.to contain_package('python3-kuryr-libnetwork').with_ensure('present') }
        it { is_expected.to contain_service('kuryr-libnetwork').with_ensure('running').with_enable(true) }

        # Test default kuryr_config values
        it { is_expected.to contain_kuryr_config('DEFAULT/bindir').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('DEFAULT/deployment_type').with_value('baremetal') }
        it { is_expected.to contain_kuryr_config('DEFAULT/debug').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('DEFAULT/log_file').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('binding/default_driver').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('binding/enabled_drivers').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('binding/link_iface').with_value('<SERVICE DEFAULT>') }
      end

      context 'with custom package name' do
        let :params do
          {
            package_name: 'custom-kuryr-package'
          }
        end

        it { is_expected.to contain_package('custom-kuryr-package').with_ensure('present') }
      end

      context 'with custom package ensure' do
        let :params do
          {
            package_ensure: '1.2.3'
          }
        end

        it { is_expected.to contain_package('python3-kuryr-libnetwork').with_ensure('1.2.3') }
      end

      context 'with custom service name' do
        let :params do
          {
            service_name: 'custom-kuryr-service'
          }
        end

        it { is_expected.to contain_service('custom-kuryr-service').with_ensure('running').with_enable(true) }
      end

      context 'with custom service ensure' do
        let :params do
          {
            service_ensure: 'stopped'
          }
        end

        it { is_expected.to contain_service('kuryr-libnetwork').with_ensure('stopped').with_enable(true) }
      end

      context 'with service disabled' do
        let :params do
          {
            service_enable: false
          }
        end

        it { is_expected.to contain_service('kuryr-libnetwork').with_ensure('running').with_enable(false) }
      end

      context 'with custom bindir' do
        let :params do
          {
            bindir: '/usr/local/bin'
          }
        end

        it { is_expected.to contain_kuryr_config('DEFAULT/bindir').with_value('/usr/local/bin') }
      end

      context 'with custom deployment_type' do
        let :params do
          {
            deployment_type: 'nested-containers'
          }
        end

        it { is_expected.to contain_kuryr_config('DEFAULT/deployment_type').with_value('nested-containers') }
      end

      context 'with debug enabled' do
        let :params do
          {
            debug: true
          }
        end

        it { is_expected.to contain_kuryr_config('DEFAULT/debug').with_value(true) }
      end

      context 'with custom log_file' do
        let :params do
          {
            log_file: '/var/log/kuryr/kuryr.log'
          }
        end

        it { is_expected.to contain_kuryr_config('DEFAULT/log_file').with_value('/var/log/kuryr/kuryr.log') }
      end

      context 'with custom default_driver' do
        let :params do
          {
            default_driver: 'veth'
          }
        end

        it { is_expected.to contain_kuryr_config('binding/default_driver').with_value('veth') }
      end

      context 'with enabled_drivers' do
        let :params do
          {
            enabled_drivers: ['veth', 'macvlan']
          }
        end

        it { is_expected.to contain_kuryr_config('binding/enabled_drivers').with_value(['veth', 'macvlan']) }
      end

      context 'with custom link_iface' do
        let :params do
          {
            link_iface: 'eth0'
          }
        end

        it { is_expected.to contain_kuryr_config('binding/link_iface').with_value('eth0') }
      end

      context 'with ensure => absent' do
        let :params do
          {
            package_ensure: 'absent',
            service_ensure: 'stopped',
            service_enable: false,
          }
        end

        it { is_expected.to contain_service('kuryr-libnetwork').with_ensure('stopped').with_enable(false) }
        it { is_expected.to contain_package('python3-kuryr-libnetwork').with_ensure('absent') }
      end
    end
  end
end
