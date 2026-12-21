require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_prorates_before_rounding
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 100, Fees.refund(100, 3, 3)
  end

  def test_rounds_to_nearest_cent_with_halves_up
    assert_equal 1, Fees.refund(1, 1, 2)
    assert_equal 0, Fees.refund(1, 1, 3)
    assert_equal 1, Fees.refund(1, 2, 3)
    assert_equal 2, Fees.refund(3, 1, 2)
  end

  def test_zero_and_exact_refunds
    assert_equal 0, Fees.refund(100, 0, 3)
    assert_equal 0, Fees.refund(0, 2, 3)
    assert_equal 50, Fees.refund(100, 1, 2)
    assert_equal 101, Fees.refund(101, 1, 1)
  end

  def test_large_integer_refund_is_exact
    total = 10**20 + 1
    assert_equal (total + 1) / 2, Fees.refund(total, 1, 2)
  end
end
