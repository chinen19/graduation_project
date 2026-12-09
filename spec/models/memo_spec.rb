RSpec.describe Memo, type: :model do
  describe 'バリデーション' do
    context '必要な項目が揃っている場合' do
      it '商品名・カテゴリ・評価（1〜5）があり、ユーザーが紐づいていれば有効であること' do
        memo = build(:memo, product_name: '牛乳', category: '食品', rating: 4, note: '賞味期限に注意')
        expect(memo).to be_valid
      end

      it '補足（note）が空でも有効であること' do
        memo = build(:memo, note: nil)
        expect(memo).to be_valid
      end
    end

    context '商品名（product_name）に不備がある場合' do
      it '空だと無効であること' do
        memo = build(:memo, product_name: nil)
        expect(memo).not_to be_valid
      end
    end

    context 'カテゴリ（category）に不備がある場合' do
      it '空だと無効であること' do
        memo = build(:memo, category: nil)
        expect(memo).not_to be_valid
      end

      it '指定外の値だとArgumentErrorになること' do
        memo = build(:memo)
        expect { memo.category = '家電' }.to raise_error(ArgumentError)
      end
    end

    context '評価（rating）に不備がある場合' do
      it '0以下だと無効であること' do
        memo = build(:memo, rating: 0)
        expect(memo).not_to be_valid
      end

      it '6以上だと無効であること' do
        memo = build(:memo, rating: 6)
        expect(memo).not_to be_valid
      end

      it '小数だと無効であること' do
        memo = build(:memo, rating: 3.5)
        expect(memo).not_to be_valid
      end
    end
  end
end
