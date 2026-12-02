#!/usr/bin/env ruby
# -*- compile-command: "chmod +x src.rb ; ../../test-solution ./src.rb"; -*-
field = "roygbv"
FILE = File.new(ARGV[0])
program = FILE.read().strip().split("").to_a()
running = last = field.index("r")
program.each do |c|
  dist = field.index(c)
  if dist <= last
    running += field.length() - (dist - last).abs()
  else
    running += dist - last
  end
  last = dist
end
puts running
