# Ruby Profiling Exercises

A hands-on curriculum for learning how to profile and optimize Ruby programs.

## Getting Started

```bash
bundle install
bundle exec guard
```

Guard will watch for file changes and automatically run the relevant tests. Your goal is to make the tests pass by optimizing the slow code in each exercise.

## Table of Contents

### Chapter 1: Introduction to Benchmarking
Using Ruby's built-in `Benchmark` module to measure execution time. Learn to identify slow code through timing measurements.

### Chapter 2: CPU Profiling with ruby-prof
Generate call graphs and flat profiles to identify hot paths in your code.

### Chapter 3: Sampling Profilers with stackprof
Low-overhead profiling suitable for production. Learn to read flame graphs.

### Chapter 4: Memory Profiling
Find memory bloat and excessive object allocations using the `memory_profiler` gem.

### Chapter 5: I/O Performance
Optimize file operations, network calls, and database queries.

### Chapter 6: Common Performance Patterns
Recognize and fix common performance anti-patterns: N+1 queries, string concatenation in loops, missing memoization.

### Chapter 7: Production Profiling
Safely profile applications in production using rack-mini-profiler and similar tools.

### Chapter 8: Optimization Strategies
When to optimize, benchmarking best practices, and avoiding premature optimization.

## Project Structure

```
ruby-profiling-exercises/
├── lib/                    # Exercise code to optimize
│   └── chapter_01/
│       ├── exercise_1.rb
│       ├── exercise_2.rb
│       └── exercise_3.rb
├── spec/                   # Tests (correctness + performance)
│   └── chapter_01/
│       ├── exercise_1_spec.rb
│       ├── exercise_2_spec.rb
│       └── exercise_3_spec.rb
└── chapters/               # Instructions and learning materials
    └── 01_benchmarking/
        └── instructions.md
```

## How to Use This Course

Your workflow:
1. Read the chapter instructions in `chapters/`
2. Run the tests (they will fail due to slow code)
3. Use the profiling techniques from the instructions to identify bottlenecks
4. Optimize the code in `lib/` until all tests pass

## Running Tests

```bash
# Run all tests
bundle exec rspec

# Run tests for a specific chapter
bundle exec rspec spec/chapter_01/

# Run tests continuously with Guard
bundle exec guard
```

## Linting

```bash
bundle exec rubocop
```
