require 'spec_helper'

describe 'kuryr::keystone::auth' do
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

        it { is_expected.to contain_class('kuryr::keystone::auth') }

        it 'creates the kuryr user' do
          is_expected.to contain_keystone_user('kuryr::Default').with(
            'ensure'   => 'present',
            'enabled'  => true,
            'password' => 'test_password',
            'email'    => 'kuryr@localhost',
          )
        end

        it 'ensures the admin role exists' do
          is_expected.to contain_keystone_role('admin').with_ensure('present')
        end

        it 'assigns admin role to kuryr user in services project' do
          is_expected.to contain_keystone_user_role('kuryr::Default@services::Default').with(
            'ensure' => 'present',
            'roles'  => ['admin'],
          )
        end

        it 'does not create system scope user role with empty system_roles' do
          is_expected.not_to contain_keystone_user_role('kuryr@::::all')
        end
      end

      context 'with custom username' do
        let :params do
          {
            username: 'custom_kuryr',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_keystone_user('custom_kuryr::Default') }
        it { is_expected.to contain_keystone_user_role('custom_kuryr::Default@services::Default') }
        it { is_expected.to contain_keystone_user('custom_kuryr::Default').with_email('custom_kuryr@localhost') }
      end

      context 'with custom project name' do
        let :params do
          {
            project_name: 'custom_project',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_keystone_user_role('kuryr::Default@custom_project::Default') }
      end

      context 'with custom domains' do
        let :params do
          {
            user_domain: 'CustomDomain',
            project_domain: 'CustomDomain',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_keystone_user('kuryr::CustomDomain') }
        it { is_expected.to contain_keystone_user_role('kuryr::CustomDomain@services::CustomDomain') }
      end

      context 'with custom email' do
        let :params do
          {
            email: 'kuryr@example.com',
            password: 'test_password'
          }
        end

        it { is_expected.to contain_keystone_user('kuryr::Default').with_email('kuryr@example.com') }
      end

      context 'with custom system scope and roles' do
        let :params do
          {
            system_scope: 'system_scope_value',
            system_roles: ['admin', 'member'],
            password: 'test_password'
          }
        end

        it 'creates system scope user role with custom roles' do
          is_expected.to contain_keystone_user_role('kuryr@::::system_scope_value').with(
            'ensure' => 'present',
            'roles'  => ['admin', 'member'],
          )
        end
      end

      context 'with custom system scope' do
        let :params do
          {
            system_scope: 'custom_scope',
            system_roles: ['admin', 'member'],
            password: 'test_password'
          }
        end

        it 'creates system scope user role with default roles' do
          is_expected.to contain_keystone_user_role('kuryr@::::custom_scope').with(
            'ensure' => 'present',
            'roles'  => ['admin', 'member'],
          )
        end
      end
    end
  end
end
