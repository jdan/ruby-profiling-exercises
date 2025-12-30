# Chapter 1: Introduction to Benchmarking

## Learning Objectives

- Use Ruby's built-in `Benchmark` module to measure code execution time
- Understand the difference between user time, system time, and real time
- Identify slow code by comparing timing measurements

## The Benchmark Module

Ruby includes a `Benchmark` module in its standard library. No gems required!

### Basic Usage

```ruby
require 'benchmark'

# Measure a single block
result = Benchmark.measure do
  # code to measure
  sleep(0.1)
end

puts result
# =>   0.000012   0.000004   0.000016 (  0.100332)
#      user       system     total      real
```

### Understanding the Output

- **user**: CPU time spent in user mode (your Ruby code)
- **system**: CPU time spent in system calls (OS operations)
- **total**: user + system
- **real**: Wall-clock time (actual elapsed time)

For most profiling, focus on **real** time.

### Comparing Multiple Approaches

Use `Benchmark.bm` to compare different implementations:

```ruby
require 'benchmark'

n = 100_000

Benchmark.bm(15) do |x|
  x.report("approach_1:") { n.times { approach_1 } }
  x.report("approach_2:") { n.times { approach_2 } }
end
```

### Quick Timing with realtime

For simple timing, use `Benchmark.realtime`:

```ruby
require 'benchmark'

seconds = Benchmark.realtime do
  # code to measure
end

puts "Took #{seconds} seconds"
```

## Profiling Strategy

1. **Measure first**: Before optimizing, measure the current performance
2. **Isolate the problem**: Time individual parts to find the bottleneck
3. **Make one change**: Change one thing at a time
4. **Measure again**: Verify the improvement

## Exercises

Each exercise contains intentionally slow code. Your task:

1. Run the tests to see them fail (too slow)
2. Use `Benchmark.bm` to identify which part is slow
3. Optimize the slow code
4. Run the tests again to verify they pass

### Exercise 1: String Building

The `build_string` method in `lib/chapter_01/exercise_1.rb` builds a large string very slowly. Profile it to find why.

**Hint**: How does Ruby handle string concatenation with `+=`?

### Exercise 2: Finding Duplicates

The `find_duplicates` method in `lib/chapter_01/exercise_2.rb` finds duplicate elements between two arrays. It's slow with large arrays.

**Hint**: What's the time complexity of `Array#include?`?

### Exercise 3: Fibonacci

The `fibonacci` method in `lib/chapter_01/exercise_3.rb` calculates Fibonacci numbers but gets very slow for larger values.

**Hint**: How many times does the recursive approach calculate the same values?

## Running the Exercises

```bash
# Run all chapter 1 tests
bundle exec rspec spec/chapter_01/

# Run a specific exercise test
bundle exec rspec spec/chapter_01/exercise_1_spec.rb

# Use Guard for continuous testing
bundle exec guard
```

## Profiling Template

Create a file like `profile_exercise_1.rb` in the project root:

```ruby
require 'benchmark'
require_relative 'lib/chapter_01/exercise_1'

n = 10_000

puts "Profiling build_string with n=#{n}"
puts

Benchmark.bm(20) do |x|
  x.report("current:") { build_string(n) }
end
```

Run with: `ruby profile_exercise_1.rb`
