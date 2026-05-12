Rails.application.routes.draw do
  resource :account, only: [ :new, :create ]

  class SubdomainRequired
    def self.matches?(request)
      request.subdomain.present? && request.subdomain != "www"
    end
  end

  devise_for :users

  constraints SubdomainRequired do
    root to: "dashboards#show", as: "subdomain_root"
  end

  root "welcome#index"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
