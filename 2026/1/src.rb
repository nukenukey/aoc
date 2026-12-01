#!/usr/bin/env ruby
# -*- compile-command: "chmod +x src.rb ; ../../test-solution ./src.rb"; -*-
FILE = File.new(ARGV[0])
hash = {}
FILE.read.split("\n").each do |line|
  if hash[line.to_s] == nil
    hash[line.to_s] = 0
  else
    hash[line.to_s] += 1
  end
end

sorted = hash.sort_by do |_, val|
  val
end.to_a

puts sorted[-1][0].to_i * sorted[-2][0].to_i * sorted[-3][0].to_i
# puts sorted
