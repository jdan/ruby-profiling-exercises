# frozen_string_literal: true

# Exercise 2: Finding Duplicates
#
# This method finds all elements that appear in BOTH arrays.
# Example: find_duplicates([1, 2, 3], [2, 3, 4]) => [2, 3]
#
# The current implementation is SLOW for large arrays. Your task:
# 1. Use Benchmark to measure how slow it is
# 2. Identify WHY it's slow (think about time complexity)
# 3. Optimize it to pass the performance test
#
# Hint: What data structure provides O(1) lookup?

def find_duplicates(array1, array2)
  duplicates = []
  array1.each do |element|
    duplicates << element if array2.include?(element)
  end
  duplicates.uniq
end
