Rails.application.routes.draw do
  # Deviseのログイン機能
  devise_for :users

  # 最初にログイン画面を表示
  devise_scope :user do
    root to: "devise/sessions#new"
  end

  # マイページ
  get "mypage", to: "users#show", as: "mypage"

  # ユーザー情報編集（DeviseとURLを分ける）
  get "mypage/edit", to: "users#edit", as: "edit_mypage"
  patch "mypage", to: "users#update", as: "update_mypage"

  # 投稿機能
  resources :posts

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check
end