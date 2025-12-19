# spec/models/user_spec.rb
require 'spec_helper'

RSpec.describe User do
  describe '#initialize' do
    it 'crea un usuario con nombre' do
      user = User.new('Juan')
      expect(user.name).to eq('Juan')
    end

    it 'por defecto el usuario no está baneado' do
      user = User.new('Juan')
      expect(user.banned?).to be false
    end
  end
end
