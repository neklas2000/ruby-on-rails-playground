class Auth::SessionsController < Devise::SessionsController
  respond_to :json

  before_action authenticate_user!

  def create
    super
  end

  def destroy
    super
  end
end
