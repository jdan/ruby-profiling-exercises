# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 1: Data Pipeline' do
  describe '#process_records' do
    context 'with correctness' do
      it 'returns empty array for nil' do
        expect(process_records(nil)).to eq([])
      end

      it 'returns empty array for empty input' do
        expect(process_records([])).to eq([])
      end

      it 'processes a single valid record' do
        records = [{ id: 1, value: 10 }]
        result = process_records(records)

        expect(result.length).to eq(1)
        expect(result[0][:id]).to eq(1)
        expect(result[0][:value]).to eq(10)
        expect(result[0][:processed]).to be true
        expect(result[0][:score]).to be_a(Integer)
      end

      it 'filters out invalid records' do
        records = [
          { id: 1, value: 10 },
          { id: 2 }, # missing value
          { value: 30 }, # missing id
          'not a hash',
          { id: 4, value: 40 }
        ]
        result = process_records(records)

        expect(result.length).to eq(2)
        expect(result.map { |r| r[:id] }).to eq([1, 4])
      end

      it 'includes batch_size in results' do
        records = [
          { id: 1, value: 10 },
          { id: 2, value: 20 },
          { id: 3, value: 30 }
        ]
        result = process_records(records)

        expect(result.all? { |r| r[:batch_size] == 3 }).to be true
      end
    end

    context 'with performance' do
      it 'processes 10,000 records in under 0.1 seconds' do
        records = Array.new(10_000) { |i| { id: i, value: rand(100) } }

        expect { process_records(records) }.to complete_within(0.1)
      end
    end
  end
end
