require 'rails_helper'

RSpec.describe User, type: :model do

  describe '#create' do
    context 'when user_name is empty' do
      it "should be invalid" do
        # user_nameを空にしてユーザーを生成
        user = build(:user, user_name: '')
        expect(user).not_to be_valid
        
        # user_nameが空の場合にエラーメッセージが含まれていることを確認
        expect(user.errors[:user_name]).to include("が入力されていません。")
      end
    end
  end
end



