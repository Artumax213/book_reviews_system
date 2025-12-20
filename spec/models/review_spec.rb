# spec/models/review_spec.rb
require 'spec_helper'

RSpec.describe Review do
  let(:user) { User.new('Juan') }
  let(:banned_user) { User.new('Pedro', banned: true) }

  describe '#initialize' do
    it 'crea una reseña con calificación válida' do
      review = Review.new(rating: 4, content: 'Buen libro', user: user)
      expect(review.rating).to eq(4)
    end

    it 'crea una reseña con contenido de texto' do
      review = Review.new(rating: 5, content: 'Excelente lectura', user: user)
      expect(review.content).to eq('Excelente lectura')
    end

    it 'puede crear una reseña sin contenido' do
      review = Review.new(rating: 3, user: user)
      expect(review.content).to eq('')
    end

    it 'asocia la reseña con un usuario' do
      review = Review.new(rating: 4, content: 'Bueno', user: user)
      expect(review.user).to eq(user)
    end

    it 'puede crear una reseña sin usuario' do
      review = Review.new(rating: 4, content: 'Bueno')
      expect(review.user).to be_nil
    end
  end

  describe 'validaciones de rating' do
    it 'acepta rating de 1 estrella' do
      review = Review.new(rating: 1, user: user)
      expect(review.rating).to eq(1)
    end

    it 'acepta rating de 5 estrellas' do
      review = Review.new(rating: 5, user: user)
      expect(review.rating).to eq(5)
    end

    it 'rechaza rating menor a 1' do
      expect {
        Review.new(rating: 0, user: user)
      }.to raise_error(ArgumentError, 'Rating debe estar entre 1 y 5')
    end

    it 'rechaza rating mayor a 5' do
      expect {
        Review.new(rating: 6, user: user)
      }.to raise_error(ArgumentError, 'Rating debe estar entre 1 y 5')
    end

    it 'rechaza rating no numérico' do
      expect {
        Review.new(rating: 'excelente', user: user)
      }.to raise_error(ArgumentError, 'Rating debe estar entre 1 y 5')
    end

    it 'rechaza rating decimal' do
      expect {
        Review.new(rating: 4.5, user: user)
      }.to raise_error(ArgumentError, 'Rating debe estar entre 1 y 5')
    end
  end

  describe 'validaciones de contenido' do
    it 'acepta contenido vacío' do
      review = Review.new(rating: 3, content: '', user: user)
      expect(review.content).to eq('')
    end

    it 'acepta contenido de exactamente 1000 caracteres' do
      content = 'a' * 1000
      review = Review.new(rating: 4, content: content, user: user)
      expect(review.content.length).to eq(1000)
    end

    it 'rechaza contenido mayor a 1000 caracteres' do
      content = 'a' * 1001
      expect {
        Review.new(rating: 4, content: content, user: user)
      }.to raise_error(ArgumentError, 'El contenido no puede exceder 1000 caracteres')
    end
  end

  describe '#from_banned_user?' do
    it 'retorna false si el usuario no está baneado' do
      review = Review.new(rating: 4, user: user)
      expect(review.from_banned_user?).to be false
    end

    it 'retorna true si el usuario está baneado' do
      review = Review.new(rating: 4, user: banned_user)
      expect(review.from_banned_user?).to be true
    end

    it 'retorna false si no hay usuario asociado' do
      review = Review.new(rating: 4)
      expect(review.from_banned_user?).to be false
    end
  end
end
#rspec spec/models/review_spec.rb
