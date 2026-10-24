class User < ApplicationRecord
  authenticates_with_sorcery!
  # Sorceryの認証機能をこのモデルで有効にするための宣言

  # アソシエーション
  has_many :products, dependent: :destroy
  # ユーザー名の存在チェック、presence: trueはメールアドレスが空でないことと重複禁止
  validates :user_name, presence: true, uniqueness: true, length: { maximum: 255 }
  # emailの大文字と小文字の区別と重複禁止
  validates :email, presence: true,uniqueness: { case_sensitive: false }, length: { maximum: 255 }
# パスワードのバリデーション
  validates :password, length: { minimum: 3 }, if: -> { new_record? || changes[:crypted_password] }
  validates :password, confirmation: true, if: -> { new_record? || changes[:crypted_password] }
  validates :password_confirmation, presence: true, if: -> { new_record? || changes[:crypted_password] }
end
