RSpec.describe Review do
  describe 'validaciones' do
    it 'acepta calificación de 1 a 5 estrellas' do
      review = Review.new(rating: 4, content: 'Buen libro')
      expect(review.rating).to eq(4)
    end

    it 'rechaza calificación menor a 1' do
      expect { Review.new(rating: 0) }.to raise_error(ArgumentError)
    end
  end
end

#rspec spec/models/review_spec.rb
