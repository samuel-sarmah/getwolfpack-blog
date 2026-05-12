class DashboardsController < ApplicationController
  before_action :authenticate_user!
  def show
    @account = Account.order(:created_at).last
    @memberships = @account&.memberships&.includes(:user) || Membership.none
    @membership_counts = @memberships.group(:role).count
  end
end
