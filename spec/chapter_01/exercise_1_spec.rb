# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 1: String Building' do
  describe '#build_string' do
    context 'with correctness' do
      it 'returns empty string for n=0' do
        expect(build_string(0)).to eq('')
      end

      it "returns '0' for n=1" do
        expect(build_string(1)).to eq('0')
      end

      it 'returns comma-separated numbers for n=5' do
        expect(build_string(5)).to eq('0,1,2,3,4')
      end

      it 'returns correct string for n=10' do
        expect(build_string(10)).to eq('0,1,2,3,4,5,6,7,8,9')
      end
    end

    context 'with performance' do
      it 'completes 50,000 iterations in under 0.1 seconds' do
        expect { build_string(50_000) }.to complete_within(0.1)
      end
    end
  end
end
