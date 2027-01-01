#!/usr/bin/env ruby
require 'optparse'

options = {}
OptionParser.new do |opts|
  opts.banner = "Usage: verify_screen.rb [options]"
  opts.on("-e", "--expected TEXT", "Expected text to find on screen") { |v| options[:expected] = v }
  opts.on("-s", "--screenshot FILE", "Path to screenshot file") { |v| options[:screenshot] = v }
end.parse!

if options[:expected].nil? || options[:screenshot].nil?
  puts "Missing arguments. Use --help"
  exit 1
end

# Run tesseract
# We use the standard output to capture the recognized text
output = `tesseract #{options[:screenshot]} stdout`
if output.include?(options[:expected])
  puts "Success: Found '#{options[:expected]}' on screen."
  exit 0
else
  puts "Failure: Could not find '#{options[:expected]}' on screen."
  puts "Found text: #{output}"
  exit 1
end
