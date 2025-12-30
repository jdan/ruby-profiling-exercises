# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 2: Finding Duplicates' do
  describe '#find_duplicates' do
    context 'with correctness' do
      it 'returns empty array when no duplicates' do
        expect(find_duplicates([1, 2, 3], [4, 5, 6])).to eq([])
      end

      it 'returns duplicates from both arrays' do
        expect(find_duplicates([1, 2, 3], [2, 3, 4])).to contain_exactly(2, 3)
      end

      it 'handles duplicates within same array' do
        expect(find_duplicates([1, 1, 2], [1, 3])).to contain_exactly(1)
      end

      it 'returns empty array for empty inputs' do
        expect(find_duplicates([], [])).to eq([])
        expect(find_duplicates([1, 2], [])).to eq([])
        expect(find_duplicates([], [1, 2])).to eq([])
      end

      it 'works with strings' do
        expect(find_duplicates(%w[a b c], %w[b c d])).to contain_exactly('b', 'c')
      end
    end

    context 'with performance' do
      it 'completes with 10,000 element arrays in under 0.1 seconds' do
        array1 = (1..10_000).to_a
        array2 = (5_000..15_000).to_a

        expect { find_duplicates(array1, array2) }.to complete_within(0.1)
      end
    end
  end
end
