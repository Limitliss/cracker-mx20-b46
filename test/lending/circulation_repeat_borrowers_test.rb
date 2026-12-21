require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_once_in_ascending_order
    log = [9, 3, 9, 5, 3, 9, 1]
    original = log.dup
    assert_equal [3, 9], Circulation.repeat_borrowers(log)
    assert_equal original, log
  end

  def test_empty_and_single_loans_do_not_qualify
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [], Circulation.repeat_borrowers([3, 1, 2])
  end

  def test_two_loans_qualify_including_zero_id
    assert_equal [0], Circulation.repeat_borrowers([0, 0])
  end
end
