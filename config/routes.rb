Rails.application.routes.draw do

  devise_for :users

  # トップページ
 root 'homes#top'
 get 'home/about', to: 'homes#about'

  # ユーザー
  resources :users, only: [:show, :index, :edit, :update]

  # 本（投稿）
  resources :books

end