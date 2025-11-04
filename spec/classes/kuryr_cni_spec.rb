require 'spec_helper'

describe 'kuryr::cni' do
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
      let(:facts) { facts }

      context 'with default parameters' do
        it { is_expected.to contain_class('kuryr::cni') }

        it 'creates Kuryr CNI configuration file' do
          is_expected.to contain_file('/etc/kuryr/kuryr-cni.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end

        it 'creates CNI network configuration file' do
          is_expected.to contain_file('/etc/cni/net.d/10-kuryr.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end
      end

      context 'with custom daemon host' do
        let :params do
          {
            daemon_host: '192.168.1.100'
          }
        end

        it 'creates Kuryr CNI configuration file with custom host' do
          is_expected.to contain_file('/etc/kuryr/kuryr-cni.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end

        it 'creates CNI network configuration file with custom host' do
          is_expected.to contain_file('/etc/cni/net.d/10-kuryr.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end
      end

      context 'with custom daemon port' do
        let :params do
          {
            daemon_port: '8080'
          }
        end

        it 'creates Kuryr CNI configuration file with custom port' do
          is_expected.to contain_file('/etc/kuryr/kuryr-cni.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end

        it 'creates CNI network configuration file with custom port' do
          is_expected.to contain_file('/etc/cni/net.d/10-kuryr.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end
      end

      context 'with custom daemon host and port' do
        let :params do
          {
            daemon_host: '10.0.0.1',
            daemon_port: '9090'
          }
        end

        it 'creates Kuryr CNI configuration file with custom host and port' do
          is_expected.to contain_file('/etc/kuryr/kuryr-cni.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end

        it 'creates CNI network configuration file with custom host and port' do
          is_expected.to contain_file('/etc/cni/net.d/10-kuryr.conf').with(
            'ensure'  => 'file',
            'owner'   => 'root',
            'group'   => 'root',
            'mode'    => '0644',
            'tag'     => 'kuryr-config-file',
          )
        end
      end
    end
  end
end
