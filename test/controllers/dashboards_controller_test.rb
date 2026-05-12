require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "redirects to sign in if user is not signed in" do
    host! "subdomain.prograils.io"

    get subdomain_root_url(subdomain: "subdomain")

    assert_response :redirect
    assert_redirected_to new_user_session_url
  end
end
