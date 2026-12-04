
Rails.application.routes.draw do

  namespace :api do
    namespace :v1 do

      # Registro y autenticación
      post "usuarios", to: "usuarios#create"
      post "login", to: "sesiones#create"

      # Perfil del usuario autenticado
      get "perfil", to: "sesiones#perfil"

      # CRUD de tareas
      resources :tareas

      # Estadísticas
      get "estadisticas", to: "estadisticas#index"

    end
  end

end
