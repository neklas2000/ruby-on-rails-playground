class Auth::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  def initialize
    puts "Hello World"
  end

  def create
    build_resource sign_up_params

    if resource.save
      sign_up resource_name, resource
      render json: { user: resource }, status: :created
    else
      render json: { errors: resource.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
    def sign_up_params
      params.require(:data).permit(:email, :password, :password_confirmation)
    end
end
