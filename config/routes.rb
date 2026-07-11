Rails.application.routes.draw do
  root "homes#top"

  resource :session, only: [:new, :create, :destroy]

  get "home/about", to: "homes#about", as: :about
  get "search", to: "searches#search"

  resources :users do
    member do
      get :followings
      get :followers
    end

    resource :relationship, only: [:create, :destroy]
  end

  resources :books do
    resources :book_comments, only: [:create, :destroy]
    resource :favorite, only: [:create, :destroy]
  end
end