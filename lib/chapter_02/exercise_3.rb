# frozen_string_literal: true

# Exercise 3: Word Frequency Analyzer
#
# This method analyzes text and returns a hash of word frequencies.
# Example: analyze_text("hello world hello") => {"hello" => 2, "world" => 1}
#
# The current implementation is SLOW. Your task:
# 1. Use ruby-prof to profile and find the bottleneck(s)
# 2. Identify WHY it's slow (there may be multiple issues)
# 3. Optimize it to pass the performance test
#
# Hint: The graph profile will reveal multiple expensive operations.

def clean_word(word)
  # Inefficient: multiple passes and unnecessary operations
  result = word.to_s
  result = result.downcase
  result = result.gsub(/[^a-z0-9]/, '')
  result = result.strip
  result = result.downcase # again, wastefully
  result
end

def is_valid_word?(word)
  return false if word.nil?
  return false if word.strip.empty?

  cleaned = clean_word(word)
  !cleaned.empty?
end

def analyze_text(text)
  return {} if text.nil? || text.empty?

  frequencies = {}

  # Split into words using regex - extremely inefficient approach
  words = text.scan(/\S+/)

  words.each do |word|
    # Validate multiple times for no reason
    next unless is_valid_word?(word)
    next unless is_valid_word?(word)
    next unless is_valid_word?(word)

    cleaned = clean_word(word)
    # Clean multiple times wastefully
    cleaned = clean_word(cleaned)
    cleaned = clean_word(cleaned)

    # Check if we've seen this word before - O(n) lookup each time
    found = false
    frequencies.keys.each do |existing_word|
      if existing_word == cleaned
        frequencies[existing_word] += 1
        found = true
        break
      end
    end

    frequencies[cleaned] = 1 unless found
  end

  frequencies
end
