require 'rails_helper'

RSpec.describe Category, type: :model do
  describe 'バリデーション' do
    context 'nameが空であるとき' do
      it "無効であること（バリデーションエラーになること）" do
        category = build(:category, name: '')
        expect(category).not_to be_valid
        expect(category.errors[:name]).to include("が選択されていません。")
      end
    end

    context '全ての属性が正しい場合' do
      it "有効であること（バリデーションエラーにならない）" do
        category = build(:category)
        expect(category).to be_valid
      end
    end
  end

  describe '.fixed' do
    let!(:fixed_category)     { create(:category, fixed: true) }
    let!(:non_fixed_category) { create(:category, fixed: false) }

    it 'fixed: true のカテゴリーのみ取得できること' do
      expect(Category.fixed).to include(fixed_category)
      expect(Category.fixed).not_to include(non_fixed_category)
    end
  end
end