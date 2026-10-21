require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup #インスタンス作成
    # @user が「インスタンス変数」（使い回せるデータ）
    @user = User.new(name: "test3", email: "test3@example.com")
  end

  #nameとemailにそれぞれ空白を入れる。バリデーションが無いので@user.valid?はtrueを返し、assert_notに反するため、テストは失敗する。
  test "name should be present" do
    @user.name = "     "
    assert_not @user.valid? 
  end

  test "email should be present" do
    @user.email = "  "
    assert_not @user.valid?
  end
end
