require 'test/unit'
require_relative '../day1/day1'

class Day1Test < Test::Unit::TestCase
  def test_count_data
    data = ["1", "2", "1", "3", "2", "1", "5", "5"]

    counted_data = count_data(data)

    assert(counted_data[1] == 3, "Expecting 1, 3 times")
    assert(counted_data[2] == 2, "Expecting 1, 3 times")
    assert(counted_data[3] == 1, "Expecting 1, 3 times")
    assert(counted_data[5] == 2, "Expecting 1, 3 times")
  end

  def test_get_three_most_common
    counted_data = {1=> 3, 2=> 1, 3=>2, 4=>5}

    three_most_common = get_three_most_common(counted_data)

    assert((counted_data.include? 1), "Expecting 1 to be present in array")
    assert((counted_data.include? 3), "Expecting 3 to be present in array")
    assert((counted_data.include? 4), "Expecting 4 to be present in array")
  end

  def test_get_result
    most_common = [2, 3, 5]

    result = get_result(most_common)

    assert(result == 30, "Expecting 2*3*5 to equal 30")
  end

  def test_day_1
    data = ["1", "5", "1", "2", "3", "2", "4", "2", "3", "3", "2", "5", "6", "5"]

    result = day1(data)

    assert(result == 30, "Expeting a result of 30")
  end

  def test_get_three_least_common
    data = {1=>10, 2=>7, 3=>12, 4=>20, 5=>2, 6=>3, 7=>4}

    three_least_common = get_three_least_common(data)

    assert((three_least_common.include? 5), "Expecting 5 to be in the least common data") 
    assert((three_least_common.include? 6), "Expecting 6 to be in the least common data") 
    assert((three_least_common.include? 7), "Expecting 7 to be in the least common data") 
  end

  def test_day1Part2
    data = ["10", "10", "10", "3", "3", "3", "3", "3", "5", "5", "2", "6", "7", "6", "7", "6", "7", "6", "7", "6"]

    result = day1Part2(data)

    assert(result == 100, "Expecting X to be result")
  end
end
