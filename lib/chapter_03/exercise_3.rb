# frozen_string_literal: true

# Exercise 3: Tree Traversal
#
# This method searches a tree for all nodes matching a condition.
# The tree is represented as nested hashes with :value and :children keys.
# Example:
#   tree = {value: 5, children: [{value: 3, children: []}, {value: 7, children: []}]}
#   search_tree(tree) { |v| v > 4 } => [5, 7]
#
# The current implementation is SLOW. Your task:
# 1. Use stackprof to profile and see the recursive pattern
# 2. Identify WHY it's doing redundant work
# 3. Optimize it to pass the performance test
#
# Hint: A flame graph will reveal wasted work in the recursion.

def collect_all_values(node)
  return [] if node.nil?

  # Inefficient: creates new arrays on every concatenation
  values = [node[:value]]
  (node[:children] || []).each do |child|
    child_values = collect_all_values(child)
    # Array concatenation creates new array each time
    values = values + child_values
    # Wasteful duplicate check
    values = values.uniq
  end
  values
end

def node_matches?(node, &condition)
  return false if node.nil?

  condition.call(node[:value])
end

def search_tree(node, &condition)
  return [] if node.nil?

  results = []

  # Check if current node matches
  if node_matches?(node, &condition)
    results << node[:value]
  end

  # Recursively search children - extremely inefficient!
  (node[:children] || []).each do |child|
    # This is inefficient: we collect all values to check each one
    all_child_values = collect_all_values(child)
    # Collect again for no reason
    all_child_values = collect_all_values(child)
    all_child_values.each do |value|
      # Check results.include? is O(n) and we do it for every value
      results << value if condition.call(value) && !results.include?(value)
    end
  end

  results
end

# Helper to build a test tree
def build_tree(depth, branching_factor, counter = [0])
  return nil if depth.zero?

  counter[0] += 1
  {
    value: counter[0],
    children: Array.new(branching_factor) { build_tree(depth - 1, branching_factor, counter) }.compact
  }
end
