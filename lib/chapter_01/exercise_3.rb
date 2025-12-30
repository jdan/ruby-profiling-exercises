# frozen_string_literal: true

# Exercise 3: Fibonacci
#
# This method calculates the nth Fibonacci number.
# Fibonacci sequence: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...
# Example: fibonacci(10) => 55
#
# The current implementation is SLOW for larger values. Your task:
# 1. Use Benchmark to measure how slow it is
# 2. Identify WHY it's slow (how many recursive calls are made?)
# 3. Optimize it to pass the performance test
#
# Hint: The naive recursive approach recalculates the same values many times.
#       Consider memoization or an iterative approach.

def fibonacci(n)
  return n if n <= 1

  fibonacci(n - 1) + fibonacci(n - 2)
end
