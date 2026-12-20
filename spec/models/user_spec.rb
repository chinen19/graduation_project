require 'rails_helper'

# テストの対象
RSpec.describe User, type: :model do

  # describeでテスト対象をグループ分け
  describe 'バリデーション' do
    # 状況をグループ分け
    context 'user_nameが空であるとき' do
      # itで何をテストしているのかをグループ分け
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, user_name: '')
        expect(user).not_to be_valid
        # user_nameが空の場合にエラーメッセージが含まれていることを確認
        expect(user.errors[:user_name]).to include("が入力されていません。")
      end
    end

    context 'user_nameが存在する' do
      it "有効であること（バリデーションエラーにならない）" do
        # should be invalid:有効になるべき
        # user_name: 'テスト太郎' で、user_name カラムに具体的な値( テスト太郎 )を指定
        user = build(:user, user_name: 'テスト太郎')
         # テスト検証
        expect(user).to be_valid
      end
    end

    context 'user_nameが重複している場合' do
      it "無効であること（バリデーションエラーになること）" do
        create(:user, user_name: '重複太郎')
        user = build(:user, user_name: '重複太郎')
        expect(user).not_to be_valid
        expect(user.errors[:user_name]).to include("はすでに存在します")
      end
    end

    context 'user_nameが255文字以内の場合' do
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, user_name: 'a' * 256)
        expect(user).not_to be_valid
        expect(user.errors[:user_name]).to include("は255文字以内で入力してください")
      end
    end

    # email
    context 'emailが空であるとき' do
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, email: '')
        expect(user).not_to be_valid
        expect(user.errors[:email]).to include("が入力されていません。")
      end
    end

    context 'emailが重複している場合' do
      it "無効であること（バリデーションエラーになること）" do
        create(:user, email: 'test@example.com')
        user = build(:user, email: 'test@example.com')
        expect(user).not_to be_valid
        expect(user.errors[:email]).to include("はすでに存在します")
      end
    end

    context 'すでに同じemailがある状態で、大文字小文字だけ変えたemailを入れる場合' do
      it "無効であること（バリデーションエラーになること）" do
        create(:user, email: 'test@example.com')
        user = build(:user, email: 'TEST@EXAMPLE.COM')
        expect(user).not_to be_valid
      end
    end

    # password
    context 'passwordが空の場合' do
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, password: '', password_confirmation: '')
        expect(user).not_to be_valid
        expect(user.errors.of_kind?(:password, :too_short)).to be true
      end
    end

    context 'passwordが2文字以内の場合' do
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, password: 'a' * 2, password_confirmation: 'a' * 2)
        expect(user).not_to be_valid
        expect(user.errors[:password]).to include("は3文字以上で入力してください")
      end
    end

    context 'passwordが3文字以上の場合' do
      it "有効であること（バリデーションエラーにならない）" do
        user = build(:user, password: 'abc', password_confirmation: 'abc')
        expect(user).to be_valid
      end
    end

    context 'passwordとpassword_confirmationが一致しない' do
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, password: 'password123', password_confirmation: 'different')
        expect(user).not_to be_valid
      end
    end

    context 'password_confirmationが空の場合' do
      it "無効であること（バリデーションエラーになること）" do
        user = build(:user, password: 'password123', password_confirmation: '')
        expect(user).not_to be_valid
        expect(user.errors[:password_confirmation]).to include("が入力されていません。")
      end
    end

    context '全ての属性が正しい場合' do
      it "有効であること（バリデーションエラーにならない）" do
        user = build(:user)
        expect(user).to be_valid
      end
    end
  end
end



