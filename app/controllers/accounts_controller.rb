class AccountsController < ApplicationController
  def new
    @account = Account.new
    @account.build_owner
  end

  def create
    @account = Account.new(account_params)

    if @account.save
      redirect_to root_url
    else
      render :new
    end
  end

  private

  def account_params
    params.require(:account).permit(:name, :subdomain, owner_attributes: [ :email, :first_name, :last_name, :password, :password_confirmation ])
  end
end
