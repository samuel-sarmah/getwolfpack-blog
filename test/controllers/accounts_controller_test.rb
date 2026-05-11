require "test_helper"

class AccountsControllerTest < ActionDispatch::IntegrationTest
  test "shows new account form" do
    get :new

    must_respond_with :success
    must_render_template :new

    assigns(:account).must_be_instance_of Account
    assigns(:account).owner.must_be_instance_of User
  end
end
