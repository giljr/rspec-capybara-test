#!/usr/bin/env ruby
# frozen_string_literal: true

# rubocop_offense_reporter_colored_numbered.rb

require 'open3'

# ANSI color codes
COLORS = {
  'F' => "\e[31m",  # Fatal → Red
  'E' => "\e[35m",  # Error → Magenta
  'W' => "\e[32m",  # Warning → Green
  'C' => "\e[33m"   # Convention → Yellow/Orange
}.freeze

RESET = "\e[0m"

# Run RuboCop and capture output
stdout, = Open3.capture3('rubocop --format simple')

offense_groups = Hash.new { |h, k| h[k] = { count: 0, severities: [] } }

stdout.each_line do |line|
  line.strip!
  next if line.empty?

  # Match offense lines
  next unless line =~ %r{^([CWFE]):\s*\d+:\s*\d+:\s*(?:\[.*\]\s*)?([A-Za-z0-9/]+):}

  severity = Regexp.last_match(1)
  cop_name = Regexp.last_match(2)
  offense_groups[cop_name][:count] += 1
  offense_groups[cop_name][:severities] << severity unless offense_groups[cop_name][:severities].include?(severity)
end

# Sort descending by offense count
sorted_groups = offense_groups.sort_by { |_, v| -v[:count] }

# Header
puts "\n\e[36mRuboCop Offense Report by Cop Name → Summary\e[0m"
puts '-' * 60

# Print numbered offenses
sorted_groups.each_with_index do |(cop_name, info), index|
  sev = info[:severities].first || 'C'
  color = COLORS[sev] || RESET

  # Determine severity label
  sev_label = case sev
              when 'C' then 'Convention'
              when 'W' then 'Warning'
              when 'E' then 'Error'
              when 'F' then 'Fatal'
              else 'Unknown'
              end

  puts "#{color}Cop #{index + 1}: #{cop_name}: #{info[:count]} offense(s) → #{sev_label}#{RESET}"
  puts '-' * 60
end

# Total offenses
total = offense_groups.values.sum { |v| v[:count] }
puts "\e[36mTotal offenses: #{total}\e[0m\n\n"
