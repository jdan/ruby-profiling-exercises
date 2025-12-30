# Chapter 3: Sampling Profilers with stackprof

## Learning Objectives

- Understand the difference between tracing and sampling profilers
- Use `stackprof` for low-overhead CPU profiling
- Profile object allocations with stackprof's object mode
- Generate and interpret flame graphs
- Choose the right profiling tool for your situation

## Tracing vs Sampling Profilers

### Tracing Profilers (like ruby-prof)

- Record **every** method call
- High accuracy but significant overhead (10-100x slowdown)
- Best for: short benchmarks, detailed call graphs

### Sampling Profilers (like stackprof)

- Periodically sample the call stack (e.g., 1000x/second)
- Low overhead (typically 5-10%)
- Best for: production profiling, longer-running code, finding hotspots

## Introduction to stackprof

`stackprof` is a sampling profiler for Ruby. It periodically captures stack traces and aggregates them to show where time is spent.

### Basic Usage

```ruby
require 'stackprof'

# Profile CPU usage
result = StackProf.run(mode: :cpu, out: 'tmp/stackprof.dump') do
  # code to profile
  slow_method
end

# Print results
StackProf::Report.new(result).print_text
```

## Profiling Modes

### CPU Mode (`:cpu`)

Samples when the process is using CPU. Best for finding computational bottlenecks.

```ruby
StackProf.run(mode: :cpu, interval: 1000) do
  # CPU-intensive work
end
```

### Wall Mode (`:wall`)

Samples based on wall-clock time. Includes time spent waiting (I/O, sleep, etc.).

```ruby
StackProf.run(mode: :wall, interval: 1000) do
  # Code with I/O
end
```

### Object Mode (`:object`)

Samples object allocations instead of time. Perfect for finding memory-heavy code.

```ruby
StackProf.run(mode: :object, interval: 1) do
  # Code that allocates objects
end
```

## Reading stackprof Output

### Text Report

```ruby
result = StackProf.run(mode: :cpu) { slow_method }
report = StackProf::Report.new(result)
report.print_text

# Output:
# ==================================
#   Mode: cpu(1000)
#   Samples: 1234 (0.00% miss rate)
#   GC: 45 (3.65%)
# ==================================
#      TOTAL    (pct)     SAMPLES    (pct)     FRAME
#        789  (63.9%)         456  (36.9%)     SlowClass#slow_method
#        333  (27.0%)         333  (27.0%)     Array#each
```

Key columns:
- **TOTAL**: Samples where this method was anywhere in the stack
- **SAMPLES**: Samples where this method was at the top (actually running)
- **pct**: Percentage of total samples

### Method Details

```ruby
report.print_method(/slow_method/)
```

Shows callers and callees for a specific method.

## Flame Graphs

Flame graphs visualize where time is spent. Each horizontal bar is a method, width represents time, and stacking shows call depth.

### Generating Flame Graphs

```bash
# Run your profiling and save to a file
ruby -r stackprof profile_script.rb

# Generate flamegraph
stackprof --flamegraph tmp/stackprof.dump > tmp/flamegraph.json
stackprof --flamegraph-viewer=tmp/flamegraph.json
```

Or use the `flamegraph` gem for HTML output:

```ruby
require 'stackprof'

StackProf.run(mode: :cpu, out: 'tmp/stackprof.dump', raw: true) do
  slow_method
end
```

```bash
stackprof --flamegraph tmp/stackprof.dump > flamegraph.html
```

### Reading Flame Graphs

- **Width**: Time spent (wider = more time)
- **Height**: Call stack depth
- **Color**: Usually random, just for distinction
- **Plateaus**: Wide flat areas indicate hotspots

Look for wide bars at the top of the flame—those are your bottlenecks.

## When to Use Which Profiler

| Scenario | Tool | Why |
|----------|------|-----|
| Quick benchmark | Benchmark | Simplest, just timing |
| Finding slow methods | ruby-prof | Detailed call counts |
| Production profiling | stackprof | Low overhead |
| Memory issues | stackprof :object | Tracks allocations |
| Long-running processes | stackprof | Sampling handles scale |
| Visual analysis | stackprof + flamegraph | Easy to interpret |

## Exercises

Each exercise contains intentionally slow code. Your task:

1. Run the tests to see them fail (too slow)
2. Use `stackprof` to profile the code
3. Identify the bottleneck from the samples
4. Optimize the code
5. Run the tests again to verify they pass

### Exercise 1: Data Pipeline

The `process_records` method in `lib/chapter_03/exercise_1.rb` processes an array of records through a pipeline. One step is much slower than the others.

**Hint**: Use `:cpu` mode to find which pipeline step is consuming the most samples.

### Exercise 2: JSON Builder

The `build_json` method in `lib/chapter_03/exercise_2.rb` builds a JSON string from nested data. It's slow and creates many objects.

**Hint**: Use `:object` mode to find where allocations are happening.

### Exercise 3: Tree Traversal

The `search_tree` method in `lib/chapter_03/exercise_3.rb` searches a tree structure. It's slow for deeper trees.

**Hint**: A flame graph will reveal the recursive pattern and wasted work.

## Running the Exercises

```bash
# Run all chapter 3 tests
bundle exec rspec spec/chapter_03/

# Run a specific exercise test
bundle exec rspec spec/chapter_03/exercise_1_spec.rb

# Use Guard for continuous testing
bundle exec guard
```

## Profiling Template

Create a file like `profile_chapter3_ex1.rb` in the project root:

```ruby
require 'stackprof'
require_relative 'lib/chapter_03/exercise_1'

records = Array.new(5000) { |i| { id: i, value: rand(100) } }

puts "Profiling process_records with #{records.length} records"
puts

# CPU profiling
result = StackProf.run(mode: :cpu, raw: true) do
  process_records(records)
end

puts "=== CPU Profile ==="
StackProf::Report.new(result).print_text

# For object allocation profiling:
# result = StackProf.run(mode: :object, interval: 1) do
#   process_records(records)
# end
```

Run with: `ruby profile_chapter3_ex1.rb`
