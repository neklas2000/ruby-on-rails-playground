Rails.application.routes.draw do
  devise_for :users,
             skip: [:registrations, :sessions],
             defaults: { format: :json }

  scope "/api" do
    scope "/v1" do
      resources :token_pairs
      resources :project_report_appendixes
      resources :project_reports
      resources :project_milestones
      resources :project_members
      resources :project_activities
      resources :milestone_estimates
      resources :app_settings
      resources :activity_connections
      resources :users
      resources :projects

      # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

      scope "/users", controller: :users do
        post "search", action: :search
      end

      scope "/auth" do
        devise_scope :user do
          post "register", to: "auth/registrations#create"
          post "login", to: "auth/sessions#create"
          post "logout", to: "auth/sessions#destroy"
          post "refresh", to: "auth/refresh#create"
        end
      end

      scope "/fileadmin", controller: :uploaded_files do
        get "", action: :list_my_files
        post "", action: :upload
        get "/:fileId", action: :get_file
        patch "/:fileId", action: :update
        put "/:fileId", action: :update
        delete "/:fileId", action: :destroy
      end
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
