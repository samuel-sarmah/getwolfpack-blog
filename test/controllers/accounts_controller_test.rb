require "test_helper"

class AccountsControllerTest < ActionDispatch::IntegrationTest
  test "shows new account form" do
    get new_account_url

    assert_response :success
    assert_instance_of Account, assigns(:account)
    assert_instance_of User, assigns(:account).owner
  end

  test "creates new account" do
    account_attributes = FactoryBot.attributes_for(:account).merge(owner_attributes: FactoryBot.attributes_for(:user))

    assert_difference -> { Account.count }, 1 do
      assert_difference -> { User.count }, 1 do
        post account_url, params: { account: account_attributes }
      end
    end

    assert_redirected_to root_url
  end
end
