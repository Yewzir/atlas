puts "#!/usr/bin/env ruby"
puts "#coding: ASCII-8BIT"

def read(file,red={})
  return if red[file]
  red[file] = true
  f = File.read(file).gsub(/require_relative "\.\/(.*)"\n/){
    read($1,red)
    ""
  }
  puts "\n# #{file} " + "#" * (77 - file.length)
  puts f
end

puts File.read("LICENSE").gsub(/^/,"# ")
read($*[0] || "main.rb")
