require 'optparse'

require_relative 'day1/day1'

def get_data(file_path)
  return File.readlines(file_path, chomp:true)
end

def main
  options = {}
  OptionParser.new do |opts|
    opts.banner = "Usage main.rb [options]"

    opts.on("-d DAY", "--day DAY", Integer, "Select the day") do |day|
      options[:day] = day
    end

    opts.on("-f FILE", "--file FILE", "Select the file with the data") do |file|
      options[:file] = file
    end
  end.parse!

  data = get_data(options[:file])

  result = 0

  if options[:day] == 1
    result = day1(data)
  else
    p "#{options[:day]} is not a valid day"
    return
  end

  p result
end

if __FILE__ == $0
  main
end
