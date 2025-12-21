# lib/review.rb
class Review
  MIN_RATING = 1
  MAX_RATING = 5
  VALID_RATINGS = (MIN_RATING..MAX_RATING).freeze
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
    return if valid_rating?(rating)

    raise ArgumentError, rating_error_message
  end

  def validate_content!(content)
    return if valid_content?(content)

    raise ArgumentError, content_error_message
  end

  def valid_rating?(rating)
    rating.is_a?(Integer) && VALID_RATINGS.include?(rating)
  end

  def valid_content?(content)
    content.length <= MAX_CONTENT_LENGTH
  end

  def rating_error_message
    "Rating debe estar entre #{MIN_RATING} y #{MAX_RATING}"
  end

  def content_error_message
    "El contenido no puede exceder #{MAX_CONTENT_LENGTH} caracteres"
  end
end
