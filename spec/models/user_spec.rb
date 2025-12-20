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

    it 'puede crear un usuario baneado explícitamente' do
      user = User.new('Pedro', banned: true)
      expect(user.banned?).to be true
    end

    it 'acepta nombres largos' do
      long_name = 'a' * 100
      user = User.new(long_name)
      expect(user.name).to eq(long_name)
    end

    it 'acepta nombres con espacios' do
      user = User.new('Juan Carlos')
      expect(user.name).to eq('Juan Carlos')
    end
  end

  describe '#banned?' do
    it 'retorna false para usuario normal' do
      user = User.new('Juan')
      expect(user.banned?).to eq(false)
    end

    it 'retorna true para usuario baneado' do
      user = User.new('Pedro', banned: true)
      expect(user.banned?).to eq(true)
    end
  end
end
