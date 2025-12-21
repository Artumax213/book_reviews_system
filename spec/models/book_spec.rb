# spec/models/book_spec.rb - VERSIÓN SIMPLIFICADA
require 'spec_helper'

RSpec.describe Book do
  # Variables reutilizables para todas las pruebas
  let(:user1) { User.new('Juan') }
  let(:user2) { User.new('María') }
  let(:user3) { User.new('Carlos') }
  let(:banned_user) { User.new('Pedro', banned: true) }

  # ============================================
  # PRUEBAS BÁSICAS: Constructor y Agregar Reseñas
  # ============================================

  describe 'creación y gestión básica' do
    it 'crea un libro con título' do
      # Crear el libro
      book = Book.new('Cien años de soledad')

      # Verificar que tiene el título correcto
      expect(book.title).to eq('Cien años de soledad')
    end

    it 'inicia sin reseñas' do
      book = Book.new('El principito')

      # Verificar que el array de reseñas está vacío
      expect(book.reviews).to be_empty
    end

    it 'puede agregar una reseña' do
      book = Book.new('1984')
      review = Review.new(rating: 5, user: user1)

      # Agregar la reseña
      book.add_review(review)

      # Verificar que se agregó
      expect(book.reviews.size).to eq(1)
    end

    it 'puede agregar múltiples reseñas' do
      book = Book.new('El Quijote')

      # Agregar 3 reseñas
      book.add_review(Review.new(rating: 4, user: user1))
      book.add_review(Review.new(rating: 5, user: user2))
      book.add_review(Review.new(rating: 3, user: user3))

      # Verificar que tiene 3 reseñas
      expect(book.reviews.size).to eq(3)
    end
  end

  # ============================================
  # PRUEBAS DE CONTEO: Reseñas Válidas vs Baneadas
  # ============================================

  describe 'conteo de reseñas válidas' do
    it 'cuenta correctamente reseñas de usuarios normales' do
      book = Book.new('Los Miserables')

      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 4, user: user2))

      # Debe contar 2 reseñas válidas
      expect(book.valid_reviews_count).to eq(2)
    end

    it 'NO cuenta reseñas de usuarios baneados' do
      book = Book.new('Crimen y Castigo')

      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 1, user: banned_user))  # ← Esta NO cuenta
      book.add_review(Review.new(rating: 4, user: user2))

      # Solo debe contar 2 (ignora la del baneado)
      expect(book.valid_reviews_count).to eq(2)
    end
  end

  # ============================================
  # PRUEBAS DE PROMEDIO: El Núcleo del Sistema
  # ============================================

  describe 'cálculo de promedio' do
    # --- CASO 1: Reseñas Insuficientes ---

    it 'retorna nil cuando no hay reseñas' do
      book = Book.new('Libro Vacío')

      expect(book.average_rating).to be_nil
    end

    it 'retorna nil con solo 1 reseña' do
      book = Book.new('Libro Nuevo')
      book.add_review(Review.new(rating: 5, user: user1))

      # Necesita mínimo 3 reseñas
      expect(book.average_rating).to be_nil
    end

    it 'retorna nil con solo 2 reseñas' do
      book = Book.new('Libro Nuevo')
      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 4, user: user2))

      # Todavía insuficientes
      expect(book.average_rating).to be_nil
    end

    # --- CASO 2: Con Suficientes Reseñas ---

    it 'calcula el promedio con 3 reseñas' do
      book = Book.new('Rayuela')

      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 3, user: user2))
      book.add_review(Review.new(rating: 4, user: user3))

      # Promedio: (5 + 3 + 4) / 3 = 12 / 3 = 4.0
      expect(book.average_rating).to eq(4.0)
    end

    it 'redondea correctamente a una décima' do
      book = Book.new('La Metamorfosis')

      book.add_review(Review.new(rating: 4, user: user1))
      book.add_review(Review.new(rating: 3, user: user2))
      book.add_review(Review.new(rating: 4, user: user3))

      # Promedio: (4 + 3 + 4) / 3 = 11 / 3 = 3.666...
      # Redondeado: 3.7
      expect(book.average_rating).to eq(3.7)
    end

    # --- CASO 3: Ignorar Usuarios Baneados ---

    it 'ignora reseñas de usuarios baneados al calcular' do
      book = Book.new('Don Quijote')

      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 5, user: user2))
      book.add_review(Review.new(rating: 1, user: banned_user))  # ← NO cuenta
      book.add_review(Review.new(rating: 5, user: user3))

      # Promedio: (5 + 5 + 5) / 3 = 5.0
      # Ignora el 1 del usuario baneado
      expect(book.average_rating).to eq(5.0)
    end
  end

  # ============================================
  # PRUEBAS DE VISUALIZACIÓN: rating_display
  # ============================================

  describe 'mostrar calificación' do
    it 'muestra "Reseñas Insuficientes" sin reseñas' do
      book = Book.new('Libro Nuevo')

      expect(book.rating_display).to eq('Reseñas Insuficientes')
    end

    it 'muestra "Reseñas Insuficientes" con solo 2 reseñas' do
      book = Book.new('Libro Nuevo')
      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 4, user: user2))

      expect(book.rating_display).to eq('Reseñas Insuficientes')
    end

    it 'muestra el promedio como string con 3 reseñas' do
      book = Book.new('El Aleph')

      book.add_review(Review.new(rating: 5, user: user1))
      book.add_review(Review.new(rating: 4, user: user2))
      book.add_review(Review.new(rating: 5, user: user3))

      # Promedio: (5 + 4 + 5) / 3 = 14 / 3 = 4.666... → 4.7
      expect(book.rating_display).to eq('4.7')
    end
  end
end
