# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 3: Tree Traversal' do
  describe '#search_tree' do
    context 'with correctness' do
      it 'returns empty array for nil tree' do
        expect(search_tree(nil) { |v| v > 0 }).to eq([])
      end

      it 'finds matching value in single node' do
        tree = { value: 5, children: [] }
        expect(search_tree(tree) { |v| v > 3 }).to eq([5])
      end

      it 'returns empty when no matches' do
        tree = { value: 5, children: [] }
        expect(search_tree(tree) { |v| v > 10 }).to eq([])
      end

      it 'finds values in children' do
        tree = {
          value: 5,
          children: [
            { value: 3, children: [] },
            { value: 7, children: [] }
          ]
        }
        result = search_tree(tree) { |v| v > 4 }
        expect(result).to contain_exactly(5, 7)
      end

      it 'finds values in deeply nested tree' do
        tree = {
          value: 1,
          children: [
            {
              value: 2,
              children: [
                { value: 4, children: [] },
                { value: 5, children: [] }
              ]
            },
            {
              value: 3,
              children: [
                { value: 6, children: [] }
              ]
            }
          ]
        }
        result = search_tree(tree) { |v| v.even? }
        expect(result).to contain_exactly(2, 4, 6)
      end

      it 'handles tree with no children key' do
        tree = { value: 5 }
        expect(search_tree(tree) { |v| v == 5 }).to eq([5])
      end
    end

    context 'with performance' do
      it 'searches a tree with 10,000 nodes in under 0.02 seconds' do
        # Build a tree: depth 9, branching 3 = ~9800 nodes
        tree = build_tree(9, 3)

        expect { search_tree(tree) { |v| v > 5000 } }.to complete_within(0.02)
      end
    end
  end

  describe '#build_tree' do
    it 'creates correct structure' do
      tree = build_tree(2, 2)
      expect(tree[:value]).to be_a(Integer)
      expect(tree[:children].length).to eq(2)
      expect(tree[:children][0][:children]).to eq([])
    end
  end
end
