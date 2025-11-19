Rails.application.routes.draw do
  devise_for :users

  root to: "welcome#index"  # Postavljanje root rute na index akciju WelcomeController-a

end
