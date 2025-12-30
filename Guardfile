# frozen_string_literal: true

guard :rspec, cmd: 'bundle exec rspec' do
  # Watch spec files
  watch(%r{^spec/.+_spec\.rb$})

  # Watch lib files and run corresponding spec
  watch(%r{^lib/(chapter_\d+)/(.+)\.rb$}) do |m|
    "spec/#{m[1]}/#{m[2]}_spec.rb"
  end

  # Watch spec helper
  watch('spec/spec_helper.rb') { 'spec' }
end
