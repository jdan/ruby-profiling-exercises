# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 2: Matrix Operations' do
  describe '#multiply_matrices' do
    context 'with correctness' do
      it 'returns empty array for empty matrices' do
        expect(multiply_matrices([], [])).to eq([])
      end

      it 'multiplies 1x1 matrices' do
        expect(multiply_matrices([[2]], [[3]])).to eq([[6]])
      end

      it 'multiplies 2x2 matrices' do
        a = [[1, 2], [3, 4]]
        b = [[5, 6], [7, 8]]
        expected = [[19, 22], [43, 50]]
        expect(multiply_matrices(a, b)).to eq(expected)
      end

      it 'multiplies 3x3 matrices' do
        a = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]
        b = [[9, 8, 7], [6, 5, 4], [3, 2, 1]]
        expected = [[30, 24, 18], [84, 69, 54], [138, 114, 90]]
        expect(multiply_matrices(a, b)).to eq(expected)
      end

      it 'handles identity matrix' do
        a = [[1, 2], [3, 4]]
        identity = [[1, 0], [0, 1]]
        expect(multiply_matrices(a, identity)).to eq(a)
      end
    end

    context 'with performance' do
      it 'multiplies 100x100 matrices in under 0.1 seconds' do
        size = 100
        matrix_a = Array.new(size) { Array.new(size) { rand(10) } }
        matrix_b = Array.new(size) { Array.new(size) { rand(10) } }

        expect { multiply_matrices(matrix_a, matrix_b) }.to complete_within(0.1)
      end
    end
  end
end
