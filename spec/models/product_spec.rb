require 'rails_helper'

RSpec.describe Product, type: :model do
  describe 'バリデーション' do
    context '必要な項目が揃っている場合' do
      it '商品名・カテゴリ・評価（1〜5）があり、ユーザーが紐づいていれば有効であること' do
        category = create(:category)
        product = build(:product, name: '牛乳', category: category, rating: 4, comment: '賞味期限に注意')
        expect(product).to be_valid
      end

      it 'コメント（comment）が空でも有効であること' do
        product = build(:product, comment: nil)
        expect(product).to be_valid
      end
    end

    context '商品名（name）に不備がある場合' do
      it '空だと無効であること' do
        product = build(:product, name: nil)
        expect(product).not_to be_valid
      end
    end

    context 'カテゴリ（category）に不備がある場合' do
      it '空だと無効であること' do
        product = build(:product, category: nil)
        expect(product).not_to be_valid
      end

      it 'カテゴリがなければ無効であること' do
        product = build(:product, category: nil)
        expect(product).to be_invalid
      end
    end

    context '評価（rating）に不備がある場合' do
      it '0以下だと無効であること' do
        product = build(:product, rating: 0)
        expect(product).not_to be_valid
      end

      it '6以上だと無効であること' do
        product = build(:product, rating: 6)
        expect(product).not_to be_valid
      end

      it '小数だと無効であること' do
        product = build(:product, rating: 3.5)
        expect(product).not_to be_valid
      end
    end
  end
end
