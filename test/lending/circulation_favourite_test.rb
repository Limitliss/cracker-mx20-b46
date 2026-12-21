require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_order
    assert_equal [2, 2], Circulation.favourite([10, 2, 10, 2].freeze)
    assert_equal [2, 2], Circulation.favourite([2, 10, 2, 10])
    assert_equal [-3, 1], Circulation.favourite([2, -3, 10])
  end

  def test_count_takes_priority_and_empty_log_returns_nil
    assert_equal [10, 3], Circulation.favourite([2, 10, 10, 2, 10])
    assert_equal [7, 1], Circulation.favourite([7])
    assert_nil Circulation.favourite([])
  end
end
