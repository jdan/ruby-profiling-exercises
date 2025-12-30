# frozen_string_literal: true

# Exercise 2: JSON Builder
#
# This method builds a JSON string from nested data structure.
# Example: build_json({name: "test", values: [1, 2, 3]})
#         => '{"name":"test","values":[1,2,3]}'
#
# The current implementation is SLOW and allocates many objects. Your task:
# 1. Use stackprof :object mode to find allocation hotspots
# 2. Identify WHY so many objects are being created
# 3. Optimize it to pass the performance test
#
# Hint: Look for string operations that create intermediate objects.

def escape_string(str)
  result = str.to_s
  # Excessive string operations - each creates new string objects
  result = result.gsub('\\', '\\\\')
  result = result.gsub('"', '\\"')
  result = result.gsub("\n", '\\n')
  result = result.gsub("\t", '\\t')
  result = result.gsub("\r", '\\r')
  # Do it again wastefully
  result = result.gsub('\\\\\\\\', '\\\\')
  result = result + '' # Force new string allocation
  result
end

def value_to_json(value)
  case value
  when nil
    'null'
  when true, false
    value.to_s
  when Integer, Float
    value.to_s
  when String
    '"' + escape_string(value) + '"'
  when Symbol
    '"' + escape_string(value.to_s) + '"'
  when Array
    array_to_json(value)
  when Hash
    hash_to_json(value)
  else
    '"' + escape_string(value.to_s) + '"'
  end
end

def array_to_json(arr)
  result = '['
  arr.each_with_index do |item, index|
    # Multiple string concatenations - each creates a new string!
    result = result + value_to_json(item)
    result = result + ',' if index < arr.length - 1
    # Validate result length (unnecessary work)
    result.length
  end
  result = result + ']'
  result
end

def hash_to_json(hash)
  result = '{'
  keys = hash.keys
  # Sort keys every time (wasteful)
  keys = keys.sort_by(&:to_s)
  keys.each_with_index do |key, index|
    result = result + '"'
    result = result + escape_string(key.to_s)
    result = result + '"'
    result = result + ':'
    result = result + value_to_json(hash[key])
    result = result + ',' if index < keys.length - 1
  end
  result = result + '}'
  result
end

def build_json(data)
  value_to_json(data)
end
