class Account < ApplicationRecord
  validates :name, :subdomain, presence: true
  validates :subdomain,
            format: { with: /\A[a-z][a-z0-9\-]+[a-z0-9]\Z/ },
            uniqueness: true

  has_many :memberships, dependent: :destroy
  has_many :users, through: :memberships
end
