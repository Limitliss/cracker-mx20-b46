require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansRemindTest < Minitest::Test
  def test_checkout_day_is_not_a_reminder_day
    refute Loans.remind?(10, 10, 7)
    refute Loans.remind?(0, 0, 1)
  end

  def test_days_before_checkout_are_not_reminder_days
    refute Loans.remind?(10, 3, 7)
    refute Loans.remind?(10, 9, 1)
  end

  def test_only_positive_interval_multiples_trigger_reminders
    assert Loans.remind?(10, 17, 7)
    assert Loans.remind?(10, 24, 7)
    refute Loans.remind?(10, 11, 7)
    refute Loans.remind?(10, 18, 7)
    assert Loans.remind?(0, 1, 1)
  end
end
