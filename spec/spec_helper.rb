# frozen_string_literal: true

require 'benchmark'

# Load all lib files
Dir[File.join(__dir__, '..', 'lib', '**', '*.rb')].each { |file| require file }

# Custom matcher for performance tests
RSpec::Matchers.define :complete_within do |max_seconds|
  match do |block|
    @elapsed = Benchmark.realtime(&block)
    @elapsed < max_seconds
  end

  failure_message do
    "expected block to complete within #{max_seconds}s, but took #{@elapsed.round(3)}s. " \
      'Try profiling with Benchmark.bm to find the bottleneck!'
  end

  supports_block_expectations
end

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.filter_run_when_matching :focus
  config.example_status_persistence_file_path = '.rspec_status'
  config.disable_monkey_patching!
  config.warnings = true

  config.default_formatter = 'doc' if config.files_to_run.one?

  config.order = :random
  Kernel.srand config.seed
end
