require 'optparse'

require_relative 'day1/day1'

def get_data(file_path)
  return File.readlines(file_path, chomp:true)
end

def main
  options = {:part => 1}
  OptionParser.new do |opts|
    opts.banner = "Usage main.rb [options]"

    opts.on("-d DAY", "--day DAY", Integer, "Select the day") do |day|
      options[:day] = day
    end

    opts.on("-p PART", "--part PART", Integer, "Select the part for the given day") do |part|
      options[:part] = part
    end

    opts.on("-f FILE", "--file FILE", "Select the file with the data") do |file|
      options[:file] = file
    end
  end.parse!

  data = get_data(options[:file])

  result = 0

  if options[:day] == 1
    if options[:part] == 1
      result = day1(data)
    elsif options[:part] == 2
      result = day1Part2(data)
    end
  else
    p "#{options[:day]} is not a valid day"
    return
  end

  p result
end

if __FILE__ == $0
  main
end
