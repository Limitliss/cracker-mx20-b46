require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_accepts_isbn13_with_weights_starting_at_one
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('9780131103627'.freeze)
  end

  def test_rejects_wrong_check_digit_that_passes_reversed_weights
    refute Catalog.checksum?('9780306406159'.freeze)
  end

  def test_validates_every_possible_check_digit
    prefix = '978030640615'
    assert_equal [7], (0..9).select { |digit| Catalog.checksum?(prefix + digit.to_s) }
  end
end
