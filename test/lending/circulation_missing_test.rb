require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_stock_entries_satisfy_only_one_request_and_preserve_order
    requests = [7, 2, 7, 3, 2, 7].freeze
    stock = [7, 2].freeze

    assert_equal [7, 3, 2, 7], Circulation.missing(requests, stock)
    assert_equal [7, 2, 7, 3, 2, 7], requests
    assert_equal [7, 2], stock
  end

  def test_duplicate_stock_and_surplus_stock
    assert_equal [7], Circulation.missing([7, 7, 7], [7, 7])
    assert_equal [], Circulation.missing([7, 7], [7, 7, 7, 2])
  end

  def test_empty_requests_or_stock
    assert_equal [], Circulation.missing([], [7])
    assert_equal [7, 2, 7], Circulation.missing([7, 2, 7], [])
    assert_equal [], Circulation.missing([], [])
  end
end
