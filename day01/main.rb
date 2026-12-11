#!/usr/bin/env ruby

ids = ARGF.readlines.map(&:strip).reject(&:empty?).map(&:to_i)
counts = ids.tally

def part(counts, order: :desc)
  counts
    .sort_by { |_k, v| order == :desc ? -v : v }
    .take(3)
    .map(&:first)
    .reduce(1) { |a, e| a * e }
end

puts part(counts, order: :desc)
puts part(counts, order: :asc)
