# frozen_string_literal: true

# Exercise 2: Matrix Operations
#
# This method multiplies two matrices and returns the result.
# Example: multiply_matrices([[1,2],[3,4]], [[5,6],[7,8]]) => [[19,22],[43,50]]
#
# The current implementation is SLOW. Your task:
# 1. Use ruby-prof to profile and find the bottleneck
# 2. Identify WHY it's slow
# 3. Optimize it to pass the performance test
#
# Hint: Look at the profile's call counts. Are there unnecessary operations in the inner loop?

def get_column(matrix, col_index)
  column = []
  matrix.each do |row|
    column << row[col_index]
  end
  column
end

def validate_column(column)
  # Unnecessary validation that adds overhead
  column.each { |val| val.is_a?(Numeric) }
  column
end

def dot_product(arr1, arr2)
  sum = 0
  arr1.each_with_index do |val, i|
    sum += val * arr2[i]
  end
  sum
end

def multiply_matrices(matrix_a, matrix_b)
  return [] if matrix_a.empty? || matrix_b.empty?

  rows_a = matrix_a.length
  cols_b = matrix_b[0].length

  result = []
  rows_a.times do |i|
    row = []
    cols_b.times do |j|
      # Inefficiently extract column every single time
      column = get_column(matrix_b, j)
      column = validate_column(column)
      # Extract again just to be sure (wasteful!)
      column = get_column(matrix_b, j)
      row << dot_product(matrix_a[i], column)
    end
    result << row
  end
  result
end
