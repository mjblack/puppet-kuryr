require 'spec_helper'

describe 'kuryr::neutron' do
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
        let :params do
          {
            password: 'test_password'
          }
        end

        it { is_expected.to contain_class('kuryr::neutron') }
        it { is_expected.to contain_class('kuryr::deps') }

        # Test default values
        it { is_expected.to contain_kuryr_config('neutron/auth_url').with_value('http://127.0.0.1:5000') }
        it { is_expected.to contain_kuryr_config('neutron/auth_type').with_value('password') }
        it { is_expected.to contain_kuryr_config('neutron/default_domain_name').with_value('Default') }
        it { is_expected.to contain_kuryr_config('neutron/default_subnetpool_v4').with_value('kuryr') }
        it { is_expected.to contain_kuryr_config('neutron/default_subnetpool_v6').with_value('kuryr6') }
        it { is_expected.to contain_kuryr_config('neutron/enable_dhcp').with_value('True') }
        it { is_expected.to contain_kuryr_config('neutron/endpoint_type').with_value('public') }
        it { is_expected.to contain_kuryr_config('neutron/insecure').with_value(false) }
        it { is_expected.to contain_kuryr_config('neutron/password').with_value('test_password') }
        it { is_expected.to contain_kuryr_config('neutron/project_domain_name').with_value('Default') }
        it { is_expected.to contain_kuryr_config('neutron/project_name').with_value('services') }
        it { is_expected.to contain_kuryr_config('neutron/region_name').with_value('RegionOne') }
        it { is_expected.to contain_kuryr_config('neutron/split_loggers').with_value(false) }
        it { is_expected.to contain_kuryr_config('neutron/system_scope').with_value('all') }
        it { is_expected.to contain_kuryr_config('neutron/user_domain_name').with_value('Default') }
        it { is_expected.to contain_kuryr_config('neutron/username').with_value('kuryr') }
        it { is_expected.to contain_kuryr_config('neutron/vif_plugging_is_fatal').with_value(false) }
        it { is_expected.to contain_kuryr_config('neutron/vif_plugging_timeout').with_value('<SERVICE DEFAULT>') }

        # Test os_service_default values
        it { is_expected.to contain_kuryr_config('neutron/timeout').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('neutron/token').with_value('<SERVICE DEFAULT>') }
        it { is_expected.to contain_kuryr_config('neutron/trust_id').with_value('<SERVICE DEFAULT>') }
      end

      context 'with custom auth_url' do
        let :params do
          {
            auth_url: 'http://controller:5000/v3',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/auth_url').with_value('http://controller:5000/v3') }
      end

      context 'with custom auth_type' do
        let :params do
          {
            auth_type: 'v3password',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/auth_type').with_value('v3password') }
      end

      context 'with custom username and password' do
        let :params do
          {
            username: 'custom_kuryr',
            password: 'secret'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/username').with_value('custom_kuryr') }
        it { is_expected.to contain_kuryr_config('neutron/password').with_value('secret') }
      end

      context 'with custom project settings' do
        let :params do
          {
            project_name: 'service',
            project_domain_name: 'CustomDomain',
            user_domain_name: 'CustomDomain',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/project_name').with_value('service') }
        it { is_expected.to contain_kuryr_config('neutron/project_domain_name').with_value('CustomDomain') }
        it { is_expected.to contain_kuryr_config('neutron/user_domain_name').with_value('CustomDomain') }
      end

      context 'with custom subnetpools' do
        let :params do
          {
            default_subnetpool_v4: 'custom_v4_pool',
            default_subnetpool_v6: 'custom_v6_pool',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/default_subnetpool_v4').with_value('custom_v4_pool') }
        it { is_expected.to contain_kuryr_config('neutron/default_subnetpool_v6').with_value('custom_v6_pool') }
      end

      context 'with custom endpoint settings' do
        let :params do
          {
            endpoint_type: 'admin',
            region_name: 'RegionTwo',
            timeout: 30,
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/endpoint_type').with_value('admin') }
        it { is_expected.to contain_kuryr_config('neutron/region_name').with_value('RegionTwo') }
        it { is_expected.to contain_kuryr_config('neutron/timeout').with_value(30) }
      end

      context 'with SSL settings' do
        let :params do
          {
            insecure: true,
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/insecure').with_value(true) }
      end

      context 'with custom DHCP and VIF settings' do
        let :params do
          {
            enable_dhcp: 'False',
            vif_plugging_is_fatal: true,
            vif_plugging_timeout: 60,
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/enable_dhcp').with_value('False') }
        it { is_expected.to contain_kuryr_config('neutron/vif_plugging_is_fatal').with_value(true) }
        it { is_expected.to contain_kuryr_config('neutron/vif_plugging_timeout').with_value(60) }
      end

      context 'with debugging enabled' do
        let :params do
          {
            split_loggers: true,
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/split_loggers').with_value(true) }
      end

      context 'with custom system scope' do
        let :params do
          {
            system_scope: 'system_scope_value',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/system_scope').with_value('system_scope_value') }
      end

      context 'with trust settings' do
        let :params do
          {
            trust_id: 'trust123',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_kuryr_config('neutron/trust_id').with_value('trust123') }
      end
    end
  end
end
