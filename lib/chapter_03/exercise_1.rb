# frozen_string_literal: true

# Exercise 1: Data Pipeline
#
# This method processes records through a pipeline of transformations.
# Example: process_records([{id: 1, value: 10}, {id: 2, value: 20}])
#         => [{id: 1, value: 10, processed: true, score: 100}, ...]
#
# The current implementation is SLOW. Your task:
# 1. Use stackprof to profile and find which step is slow
# 2. Identify WHY that step is slow
# 3. Optimize it to pass the performance test
#
# Hint: Use :cpu mode to find which pipeline step consumes the most samples.

def validate_record(record)
  return false unless record.is_a?(Hash)
  return false unless record.key?(:id)
  return false unless record.key?(:value)

  true
end

def transform_record(record)
  {
    id: record[:id],
    value: record[:value],
    processed: true
  }
end

def calculate_score(record)
  # Simulate complex calculation with intentional slowness
  score = 0
  500.times do
    score += record[:value]
    score = Math.sqrt(score * score)
    Math.sin(score) # Extra unnecessary work
  end
  record.merge(score: score.to_i)
end

def aggregate_results(records)
  records.map do |record|
    record.merge(batch_size: records.length)
  end
end

def process_records(records)
  return [] if records.nil? || records.empty?

  # Step 1: Validate
  valid_records = records.select { |r| validate_record(r) }

  # Step 2: Transform
  transformed = valid_records.map { |r| transform_record(r) }

  # Step 3: Calculate scores (this is the slow one!)
  scored = transformed.map { |r| calculate_score(r) }

  # Step 4: Aggregate
  aggregate_results(scored)
end
