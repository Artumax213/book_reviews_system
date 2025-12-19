# lib/review.rb
class Review
  attr_reader :rating, :content

  def initialize(rating:, content: '', user: nil)
    raise ArgumentError, 'Rating debe estar entre 1 y 5' unless (1..5).include?(rating)

    @rating = rating
    @content = content
    @user = user
  end
end
