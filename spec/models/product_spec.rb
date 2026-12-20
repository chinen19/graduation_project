require 'rails_helper'

RSpec.describe Product, type: :model do
  describe 'バリデーション' do
    context '必要な項目が揃っている場合' do
      it 'コメント（comment）が空でも有効であること' do
        product = build(:product, comment: nil)
        expect(product).to be_valid
      end
    end

    context '商品名（name）が空であるとき' do
      it '無効であること（バリデーションエラーになること)' do
        product = build(:product, name: nil)
        expect(product).not_to be_valid
      end
    end

    #category
    context 'カテゴリ（category）が空であるとき' do
      it '無効であること（バリデーションエラーになること)' do
        product = build(:product, category: nil)
        expect(product).not_to be_valid
      end
    end

    #rating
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
