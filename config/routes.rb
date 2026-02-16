Rails.application.routes.draw do

  post "/register", to: "auth#register"
  post "/login", to: "auth#login"

  resources :workouts
  resources :exercises
  resources :workout_exercises

end

