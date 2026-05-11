require "test_helper"

class AccountTest < ActiveSupport::TestCase
  def setup
    @account = FactoryBot.build(:account)
  end

  test "validates subdomain format" do
    @account.subdomain = ""
    assert_not @account.valid?

    @account.subdomain = "ab"
    assert_not @account.valid?

    @account.subdomain = "---"
    assert_not @account.valid?

    @account.subdomain = "-ab"
    assert_not @account.valid?

    @account.subdomain = "1abc"
    assert_not @account.valid?

    @account.subdomain = "abc1"
    assert @account.valid?

    @account.subdomain = "abc"
    assert @account.valid?

    @account.subdomain = "a-b1c"
    assert @account.valid?
  end

  test "normalizes host-like subdomain values" do
    @account.subdomain = "EduSphere.lvh.me:3000"

    assert @account.valid?
    assert_equal "edusphere", @account.subdomain
  end

  test "checks for subdomain uniqueness" do
    @account.save!
    another = FactoryBot.build(:account)
    assert another.valid?

    another.subdomain = @account.subdomain
    assert_not another.valid?
  end
end
