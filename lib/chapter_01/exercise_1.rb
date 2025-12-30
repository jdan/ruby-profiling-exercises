# frozen_string_literal: true

# Exercise 1: String Building
#
# This method builds a string containing numbers from 0 to n-1, separated by commas.
# Example: build_string(5) => "0,1,2,3,4"
#
# The current implementation is SLOW. Your task:
# 1. Use Benchmark to measure how slow it is
# 2. Identify WHY it's slow
# 3. Optimize it to pass the performance test
#
# Hint: Research how Ruby handles string concatenation with +=

def build_string(n)
  result = ''
  n.times do |i|
    result += i.to_s
    result += ',' unless i == n - 1
  end
  result
end
