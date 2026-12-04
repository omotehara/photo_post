
# frozen_string_literal: true

Devise.setup do |config|

  # メール送信元
  config.mailer_sender = 'please-change-me-at-config-initializers-devise@example.com'

  # ORM設定
  require 'devise/orm/active_record'

  # 認証に使用する項目を名前に変更
  config.authentication_keys = [:name]

  # 名前の大文字・小文字を区別しない
  config.case_insensitive_keys = [:name]

  # 名前の前後の空白を取り除く
  config.strip_whitespace_keys = [:name]

  # セッション設定
  config.skip_session_storage = [:http_auth]

  # パスワードの暗号化設定
  config.stretches = Rails.env.test? ? 1 : 12

  # メールアドレス変更時の再確認
  config.reconfirmable = true

  # ログイン状態の保持期間
  config.expire_all_remember_me_on_sign_out = true

  # パスワードの文字数
  config.password_length = 6..128

  # メールアドレスの形式
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/

  # パスワード再設定の有効期限
  config.reset_password_within = 6.hours

  # ログアウト方法
  config.sign_out_via = :delete

  # Turbo対応
  config.responder.error_status = :unprocessable_content
  config.responder.redirect_status = :see_other

end
