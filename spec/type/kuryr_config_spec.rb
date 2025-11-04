require 'spec_helper'

describe 'kuryr_config type' do
  let(:type_class) { Puppet::Type.type(:kuryr_config) }

  context 'with a string value' do
    let(:resource) { type_class.new(name: 'DEFAULT/foo', value: 'bar') }

    it 'accepts a string value' do
      expect(resource[:value]).to eq(['bar'])
    end
  end

  context 'with an array value' do
    let(:resource) { type_class.new(name: 'DEFAULT/foo', value: ['bar', 'baz']) }

    it 'accepts an array value' do
      expect(resource[:value]).to eq(['bar', 'baz'])
    end
  end

  context 'insync? method' do
    let(:property) { type_class.new(name: 'DEFAULT/foo', value: ['a', 'b']).property(:value) }

    it 'returns true if arrays match' do
      expect(property.insync?(['a', 'b'])).to be true
    end

    it 'returns false if arrays do not match' do
      expect(property.insync?(['a', 'c'])).to be false
    end
  end
end
