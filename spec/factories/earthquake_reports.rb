FactoryBot.define do
  factory :earthquake_report do
    name { Faker::Address.city }
    magnitude { rand(1.0..9.9).round(1) }
  end
end
