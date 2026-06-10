Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  scope "(:locale)", locale: /en|nl/ do
    root "pages#home"
    resources :contact_messages, only: :create
  end
end
