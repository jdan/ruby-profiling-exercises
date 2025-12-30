# frozen_string_literal: true

# Exercise 1: Prime Checker
#
# This method counts how many prime numbers exist from 2 to n (inclusive).
# Example: count_primes(10) => 4 (primes: 2, 3, 5, 7)
#
# The current implementation is SLOW. Your task:
# 1. Use ruby-prof to profile and find the bottleneck
# 2. Identify WHY it's slow
# 3. Optimize it to pass the performance test
#
# Hint: Profile it to see which operation dominates. Is there repeated work?

def prime?(n)
  return false if n < 2

  (2...n).each do |i|
    return false if (n % i).zero?
  end
  true
end

def count_primes(n)
  count = 0
  (2..n).each do |num|
    count += 1 if prime?(num)
  end
  count
end
