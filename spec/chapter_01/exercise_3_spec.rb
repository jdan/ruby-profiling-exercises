# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 3: Fibonacci' do
  describe '#fibonacci' do
    context 'with correctness' do
      it 'returns 0 for n=0' do
        expect(fibonacci(0)).to eq(0)
      end

      it 'returns 1 for n=1' do
        expect(fibonacci(1)).to eq(1)
      end

      it 'returns 1 for n=2' do
        expect(fibonacci(2)).to eq(1)
      end

      it 'returns 55 for n=10' do
        expect(fibonacci(10)).to eq(55)
      end

      it 'returns 6765 for n=20' do
        expect(fibonacci(20)).to eq(6765)
      end

      it 'returns correct value for n=30' do
        expect(fibonacci(30)).to eq(832_040)
      end
    end

    context 'with performance' do
      it 'calculates fibonacci(40) in under 0.1 seconds' do
        expect { fibonacci(40) }.to complete_within(0.1)
      end
    end
  end
end
