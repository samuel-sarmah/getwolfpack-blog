class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :redirect_to_subdomain

  private

  def redirect_to_subdomain
    return unless user_signed_in? # skip further checking if the user is not signed in

    # otherwise check if subdomain exists.
    if request.subdomain.blank?
      if current_user.accounts.any?
        redirect_to root_url(subdomain: current_user.accounts.first.subdomain)
      else
        unless current_user.accounts.pluck(:subdomain).include?(request.subdomain)
          redirect_to root_url(subdomain: current_user.accounts.first.subdomain)
        end
      end
    end
  end
end
