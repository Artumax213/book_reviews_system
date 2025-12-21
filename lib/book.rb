# lib/book.rb - OPTIMIZADO
class Book
  MINIMUM_REVIEWS = 3
  INSUFFICIENT_REVIEWS_MESSAGE = 'Reseñas Insuficientes'.freeze
  DECIMAL_PLACES = 1

  attr_reader :title, :reviews

  def initialize(title)
    @title = title
    @reviews = []
  end

  def add_review(review)
    @reviews << review
  end

  def average_rating
    return nil unless has_sufficient_reviews?

    # Calcular suma y cantidad en una sola pasada
    sum = 0
    count = 0

    @reviews.each do |review|
      unless review.from_banned_user?
        sum += review.rating
        count += 1
      end
    end

    average = sum.to_f / count
    round_to_decimal(average, DECIMAL_PLACES)
  end

  def rating_display
    average_rating&.to_s || INSUFFICIENT_REVIEWS_MESSAGE
  end

  def valid_reviews_count
    @reviews.count { |review| !review.from_banned_user? }
  end

  private

  def has_sufficient_reviews?
    valid_reviews_count >= MINIMUM_REVIEWS
  end

  def round_to_decimal(number, places)
    multiplier = 10 ** places
    (number * multiplier).round / multiplier.to_f
  end
end
