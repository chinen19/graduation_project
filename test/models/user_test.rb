# RSpecの基本的な書き方
require 'rails_helper'

# RSpec.describe "Addition" は、テストケースの説明を含むブロックを定義
RSpec.describe "Addition" do
  it "should return the sum of two numbers" do
    result = 1 + 1
    expect(result).to eq(2)
  end
end


