# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 2: JSON Builder' do
  describe '#build_json' do
    context 'with correctness' do
      it 'handles null' do
        expect(build_json(nil)).to eq('null')
      end

      it 'handles booleans' do
        expect(build_json(true)).to eq('true')
        expect(build_json(false)).to eq('false')
      end

      it 'handles integers' do
        expect(build_json(42)).to eq('42')
      end

      it 'handles floats' do
        expect(build_json(3.14)).to eq('3.14')
      end

      it 'handles strings' do
        expect(build_json('hello')).to eq('"hello"')
      end

      it 'escapes special characters in strings' do
        expect(build_json('hello "world"')).to eq('"hello \"world\""')
      end

      it 'handles symbols' do
        expect(build_json(:test)).to eq('"test"')
      end

      it 'handles empty array' do
        expect(build_json([])).to eq('[]')
      end

      it 'handles array with elements' do
        expect(build_json([1, 2, 3])).to eq('[1,2,3]')
      end

      it 'handles empty hash' do
        expect(build_json({})).to eq('{}')
      end

      it 'handles hash with elements' do
        result = build_json({ name: 'test', value: 42 })
        expect(result).to include('"name":"test"')
        expect(result).to include('"value":42')
      end

      it 'handles nested structures' do
        data = { items: [1, 2], nested: { a: 1 } }
        result = build_json(data)
        expect(result).to include('"items":[1,2]')
        expect(result).to include('"nested":{"a":1}')
      end
    end

    context 'with performance' do
      it 'builds JSON for 2000 nested items in under 0.05 seconds' do
        data = {
          items: Array.new(2000) { |i|
            { id: i, name: "item_#{i}", values: [i, i * 2, i * 3], extra: "data_#{i}" }
          }
        }

        expect { build_json(data) }.to complete_within(0.05)
      end
    end
  end
end
