# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 1: Prime Checker' do
  describe '#prime?' do
    it 'returns false for 0' do
      expect(prime?(0)).to be false
    end

    it 'returns false for 1' do
      expect(prime?(1)).to be false
    end

    it 'returns true for 2' do
      expect(prime?(2)).to be true
    end

    it 'returns true for 3' do
      expect(prime?(3)).to be true
    end

    it 'returns false for 4' do
      expect(prime?(4)).to be false
    end

    it 'returns true for large prime 97' do
      expect(prime?(97)).to be true
    end

    it 'returns false for large non-prime 100' do
      expect(prime?(100)).to be false
    end
  end

  describe '#count_primes' do
    context 'with correctness' do
      it 'returns 0 for n=1' do
        expect(count_primes(1)).to eq(0)
      end

      it 'returns 1 for n=2' do
        expect(count_primes(2)).to eq(1)
      end

      it 'returns 4 for n=10' do
        expect(count_primes(10)).to eq(4)
      end

      it 'returns 25 for n=100' do
        expect(count_primes(100)).to eq(25)
      end

      it 'returns 168 for n=1000' do
        expect(count_primes(1000)).to eq(168)
      end
    end

    context 'with performance' do
      it 'completes for n=10,000 in under 0.1 seconds' do
        expect { count_primes(10_000) }.to complete_within(0.1)
      end
    end
  end
end
