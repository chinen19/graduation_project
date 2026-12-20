class Category < ApplicationRecord
  has_many :products, dependent: :destroy
  
  validates :name, presence: { message: 'が選択されていません。' }, uniqueness: true

  # 固定カテゴリを取得するスコープを追加
  scope :fixed, -> { where(fixed: true) }
end
