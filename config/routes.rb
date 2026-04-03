Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  resource :cart, only: [ :show, :update ] do
    delete :empty
    resources :cart_products, only: [ :destroy ] do
      member do
        patch :increase_quantity
        patch :decrease_quantity
      end
    end
  end
  root "carts#show"
end
