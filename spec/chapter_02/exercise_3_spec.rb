# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Exercise 3: Word Frequency Analyzer' do
  describe '#analyze_text' do
    context 'with correctness' do
      it 'returns empty hash for nil' do
        expect(analyze_text(nil)).to eq({})
      end

      it 'returns empty hash for empty string' do
        expect(analyze_text('')).to eq({})
      end

      it 'counts single word' do
        expect(analyze_text('hello')).to eq({ 'hello' => 1 })
      end

      it 'counts multiple occurrences' do
        expect(analyze_text('hello hello hello')).to eq({ 'hello' => 3 })
      end

      it 'counts different words' do
        result = analyze_text('hello world hello')
        expect(result).to eq({ 'hello' => 2, 'world' => 1 })
      end

      it 'handles case insensitivity' do
        result = analyze_text('Hello HELLO hello')
        expect(result).to eq({ 'hello' => 3 })
      end

      it 'strips punctuation' do
        result = analyze_text('hello, world! hello.')
        expect(result).to eq({ 'hello' => 2, 'world' => 1 })
      end

      it 'handles mixed content' do
        result = analyze_text("The quick brown fox. The lazy dog! Quick fox?")
        expect(result).to include('the' => 2, 'quick' => 2, 'fox' => 2)
      end
    end

    context 'with performance' do
      it 'analyzes 50KB of text in under 0.05 seconds' do
        # Generate ~50KB of text with many unique words to trigger O(n) lookups
        words = (1..100).map { |i| "word#{i}" }
        text = Array.new(10_000) { words.sample }.join(' ')

        expect { analyze_text(text) }.to complete_within(0.05)
      end
    end
  end
end
