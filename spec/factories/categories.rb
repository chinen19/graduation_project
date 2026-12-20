FactoryBot.define do
  factory :category do
    # sequenceはFactoryBotを使う時にバリデーションに引っかからないようにデータが重複しないことを防ぐためのもの
    # category.name に入れる値
    sequence(:name) { |n| "カテゴリ#{n}" }
  end
end
