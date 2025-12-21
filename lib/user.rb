# lib/user.rb
class User
  attr_reader :name

  def initialize(name, banned: false)
    raise ArgumentError, 'El nombre no puede ser nil' if name.nil?
    raise ArgumentError, 'El nombre no puede estar vacío' if name.empty?
    @name = name
    @banned = banned
  end

  def banned?
    @banned
  end
end
