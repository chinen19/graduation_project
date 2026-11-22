require 'rails_helper'

# テストの対象
RSpec.describe User, type: :model do

  # describeでテスト対象をグループ分け
  describe '#create' do
    # ユーザー名が空であるとき（状況をグループ分け）
    context 'when user_name is empty' do
      # should be invalid:無効になるべき（itで何をテストしているのかをグループ分け）
      it "should be invalid" do
        user = build(:user, user_name: '')
        expect(user).not_to be_valid
        
        # user_nameが空の場合にエラーメッセージが含まれていることを確認
        expect(user.errors[:user_name]).to include("が入力されていません。")
      end
    end

    # ユーザー名が存在する
    context 'when user_name is present' do
      it "should be valid" do
        # should be invalid:有効になるべき
        # user_name: 'テスト太郎' で、user_name カラムに具体的な値( テスト太郎 )を指定
        user = build(:user, user_name: 'テスト太郎')
         # テスト検証
        expect(user).to be_valid
      end
    end

    # ユーザー名が重複している
    context 'when user_name is duplicated' do
      it "should be invalid" do
        create(:user, user_name: '重複太郎')
        user = build(:user, user_name: '重複太郎')
        expect(user).not_to be_valid
        expect(user.errors[:user_name]).to include("はすでに存在します")
      end
    end

    # ユーザー名が255文字以内
    context 'when user_name is too long' do
      it "should be invalid" do
        user = build(:user, user_name: 'a' * 256)
        expect(user).not_to be_valid
        expect(user.errors[:user_name]).to include("は255文字以内で入力してください")
      end
    end

    # emailが大文字と小文字が異なる状態でメールアドレスが重複しているとき
    context 'when email is duplicated with different case' do
      it "should be invalid" do
        create(:user, email: 'test@example.com')
        user = build(:user, email: 'TEST@EXAMPLE.COM')
        expect(user).not_to be_valid
      end
    end

    # password
  end
end



