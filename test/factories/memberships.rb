FactoryBot.define do
  factory :membership do
    account { nil }
    user { nil }
    role { "#{SYSTEM_ROLES.first}" }
  end
end
