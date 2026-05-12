Rails.application.routes.draw do
  # Dashboard como página de inicio
  root "dashboard#index"

  # Tickets con comentarios anidados
  resources :tickets do
    resources :ticket_comments, only: [:create, :destroy], as: :comments
    member do
      patch :change_status
    end
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
