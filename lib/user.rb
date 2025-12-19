# lib/user.rb
class User
  attr_reader :name

  def initialize(name, banned: false)
    @name = name
    @banned = banned
  end

  def banned?
    @banned
  end
end
