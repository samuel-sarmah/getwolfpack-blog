require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = create(:user)
  end

  test "redirects to sign in if user is not signed in" do
    host! "subdomain.prograils.io"

    get subdomain_root_url(subdomain: "subdomain")

    assert_response :redirect
    assert_redirected_to new_user_session_url
  end

  test "renders dashboard for signed in user on subdomain" do
    account = create(:account)
    create(:membership, account: account, user: @user, role: "owner")
    sign_in @user

    host! "#{account.subdomain}.prograils.io"

    get subdomain_root_url(subdomain: account.subdomain)

    assert_response :success
    assert_match "Dashboard", response.body
    assert_match account.name, response.body
  end

  test "raises open redirect protection when redirecting signed in user across hosts" do
    account = create(:account)
    create(:membership, account: account, user: @user, role: "owner")
    sign_in @user

    host! "prograils.io"

    assert_raises(ActionController::Redirecting::UnsafeRedirectError) do
      get root_url
    end
  end
end
