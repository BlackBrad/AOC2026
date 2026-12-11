def day1(data)
  counted_data = count_data(data)
  common_data = get_three_most_common(counted_data)
  return get_result(common_data)
end

def count_data(data)
  counted_data = {}

  data.each do |number|
    if counted_data.include? :"#{number}"
      counted_data[:"#{number}"] += 1
    else
      counted_data[:"#{number}"] = 1
    end
  end

  return counted_data.transform_keys { |k| k.to_s.to_i }
end

def get_three_most_common(counted_data)
  sorted_data = ((counted_data.sort_by { | key, value | -value}.to_h).keys).first(3)
end

def get_three_least_common(counted_data)
  sorted_data = ((counted_data.sort_by { | key, value | value}.to_h).keys).first(3)
end

def get_result(most_common)
  return most_common[0] * most_common[1] * most_common[2]
end

def day1Part2(data)
  counted_data = count_data(data)
  common_data = get_three_least_common(counted_data)
  return get_result(common_data)
end
