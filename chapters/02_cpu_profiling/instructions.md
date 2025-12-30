# Chapter 2: CPU Profiling with ruby-prof

## Learning Objectives

- Use the `ruby-prof` gem to perform detailed CPU profiling
- Understand different report types: flat, graph, and call tree
- Read and interpret profiling output to identify bottlenecks
- Distinguish between self time and total time

## Introduction to ruby-prof

While `Benchmark` tells you *how long* code takes, `ruby-prof` tells you *where* the time is spent. It's a tracing profiler that records every method call.

### When to Use ruby-prof

- When you need to understand which methods are slow
- When you need call graphs showing method relationships
- When Benchmark shows code is slow but not why
- During development (higher overhead than sampling profilers)

## Basic Usage

```ruby
require 'ruby-prof'

# Profile a block of code
result = RubyProf.profile do
  # code to profile
  slow_method
end

# Print a flat profile
printer = RubyProf::FlatPrinter.new(result)
printer.print(STDOUT)
```

## Report Types

### Flat Profile

Shows methods sorted by time spent. Best for finding the slowest methods.

```ruby
printer = RubyProf::FlatPrinter.new(result)
printer.print(STDOUT)
```

Output:
```
 %self      total      self      wait     child     calls  name
 45.23      0.452     0.452     0.000     0.000     1000   slow_method
 30.12      0.301     0.301     0.000     0.000     1000   another_method
```

Key columns:
- **%self**: Percentage of total time in this method (not children)
- **self**: Time spent in the method itself
- **total**: Time including called methods
- **calls**: Number of times the method was called

### Graph Profile

Shows caller/callee relationships. Best for understanding call chains.

```ruby
printer = RubyProf::GraphPrinter.new(result)
printer.print(STDOUT)
```

This shows which methods call which, helping you trace the path to slow code.

### Call Tree Profile

Generates output for visualization tools like KCachegrind.

```ruby
printer = RubyProf::CallTreePrinter.new(result)
printer.print(path: '.', profile: 'profile')
```

## Understanding Self Time vs Total Time

- **Self time**: Time spent in the method's own code
- **Total time**: Self time + time in all called methods

Example:
```ruby
def outer
  inner  # takes 1 second
  sleep(0.1)  # 0.1 seconds of self time
end

def inner
  sleep(1)  # 1 second of self time
end
```

- `inner`: self=1s, total=1s
- `outer`: self=0.1s, total=1.1s

If `outer` has high total time but low self time, the problem is in a method it calls.

## Profiling Strategy with ruby-prof

1. **Start with flat profile**: Find methods with high %self
2. **Use graph profile**: Understand why those methods are called
3. **Look for patterns**: Many calls? Slow algorithm? Bad data structure?
4. **Optimize the hotspot**: Fix the identified bottleneck
5. **Profile again**: Verify improvement, find next bottleneck

## Exercises

Each exercise contains intentionally slow code. Your task:

1. Run the tests to see them fail (too slow)
2. Use `ruby-prof` to generate a flat profile
3. Identify which method(s) are consuming the most time
4. Optimize the code based on what the profile reveals
5. Run the tests again to verify they pass

### Exercise 1: Prime Checker

The `count_primes` method in `lib/chapter_02/exercise_1.rb` counts prime numbers up to n. It's very slow for large values.

**Hint**: Profile it to see which operation dominates. Is there repeated work?

### Exercise 2: Matrix Operations

The `multiply_matrices` method in `lib/chapter_02/exercise_2.rb` multiplies two matrices. It's slow for larger matrices.

**Hint**: Look at the profile's call counts. Are there unnecessary operations in the inner loop?

### Exercise 3: Word Frequency Analyzer

The `analyze_text` method in `lib/chapter_02/exercise_3.rb` counts word frequencies in text. It's slow for longer texts.

**Hint**: The graph profile will reveal multiple expensive operations. There may be more than one thing to fix.

## Running the Exercises

```bash
# Run all chapter 2 tests
bundle exec rspec spec/chapter_02/

# Run a specific exercise test
bundle exec rspec spec/chapter_02/exercise_1_spec.rb

# Use Guard for continuous testing
bundle exec guard
```

## Profiling Template

Create a file like `profile_chapter2_ex1.rb` in the project root:

```ruby
require 'ruby-prof'
require_relative 'lib/chapter_02/exercise_1'

n = 1000

puts "Profiling count_primes with n=#{n}"
puts

result = RubyProf.profile do
  count_primes(n)
end

# Flat profile - find the hotspots
puts "=== Flat Profile ==="
printer = RubyProf::FlatPrinter.new(result)
printer.print(STDOUT, min_percent: 2)

puts "\n=== Graph Profile ==="
printer = RubyProf::GraphPrinter.new(result)
printer.print(STDOUT, min_percent: 2)
```

Run with: `ruby profile_chapter2_ex1.rb`
