FactoryBot.define do
  factory :product do
    name { '牛乳' }
    rating { 3 }
    comment { '備考' }
    association :user
    association :category
  end
end
