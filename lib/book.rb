# lib/book.rb
class Book
  MINIMUM_REVIEWS = 3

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
    return nil if valid_reviews_count < MINIMUM_REVIEWS

    valid_reviews = @reviews.reject(&:from_banned_user?)
    sum = valid_reviews.sum(&:rating)
    average = sum.to_f / valid_reviews.size

    # Redondear a una décima
    (average * 10).round / 10.0
  end

  # Retorna el string a mostrar: promedio o "Reseñas Insuficientes"
  def rating_display
    avg = average_rating
    avg.nil? ? 'Reseñas Insuficientes' : avg.to_s
  end

  # Contar reseñas válidas (excluyendo usuarios baneados)
  def valid_reviews_count
    @reviews.count { |review| !review.from_banned_user? }
  end
end
