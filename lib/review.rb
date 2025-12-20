# lib/review.rb
class Review
  VALID_RATINGS = (1..5).freeze
  MAX_CONTENT_LENGTH = 1000

  attr_reader :rating, :content, :user

  def initialize(rating:, content: '', user: nil)
    validate_rating!(rating)
    validate_content!(content)

    @rating = rating
    @content = content
    @user = user
  end

  def from_banned_user?
    return false if user.nil?
    user.banned?
  end

  private

  def validate_rating!(rating)
    unless rating.is_a?(Integer) && VALID_RATINGS.include?(rating)
      raise ArgumentError, 'Rating debe estar entre 1 y 5'
    end
  end

  def validate_content!(content)
    if content.length > MAX_CONTENT_LENGTH
      raise ArgumentError, "El contenido no puede exceder #{MAX_CONTENT_LENGTH} caracteres"
    end
  end
end
