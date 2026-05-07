Rails.application.routes.draw do
  resources :books, only: [:index, :show] do
    member do
      post 'reserve'
      get 'reserved'
    end
  end

  resources :reservations, only: [:index]

  
end
