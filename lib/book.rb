# lib/book.rb
class Book
  MINIMUM_REVIEWS = 3
  INSUFFICIENT_REVIEWS_MESSAGE = 'Reseñas Insuficientes'.freeze
  DECIMAL_PLACES = 1

  attr_reader :title, :reviews

  def initialize(title)
    @title = title
    @reviews = []
  end

  # Agregar una reseña al libro
  def add_review(review)
    @reviews << review
  end

  # Calcular el promedio de calificaciones
  # Retorna nil si no hay suficientes reseñas válidas
  def average_rating
    return nil unless has_sufficient_reviews?

    calculate_and_round_average
  end

  # Retorna el string a mostrar: promedio o "Reseñas Insuficientes"
  def rating_display
    average_rating&.to_s || INSUFFICIENT_REVIEWS_MESSAGE
  end

  # Contar reseñas válidas (excluyendo usuarios baneados)
  def valid_reviews_count
    valid_reviews.size
  end

  # Métodos privados bien organizados
  private

  def has_sufficient_reviews?
    valid_reviews_count >= MINIMUM_REVIEWS
  end

  def valid_reviews
    @reviews.reject(&:from_banned_user?)
  end

  def calculate_and_round_average
    average = calculate_raw_average
    round_to_decimal(average, DECIMAL_PLACES)
  end

  def calculate_raw_average
    reviews = valid_reviews
    sum = reviews.sum(&:rating)
    sum.to_f / reviews.size
  end

  def round_to_decimal(number, places)
    multiplier = 10 ** places
    (number * multiplier).round / multiplier.to_f
  end
end
