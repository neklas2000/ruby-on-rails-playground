class Auth::RefreshController < ApplicationController
  respond_to :json

  skip_before_action :authenticate_user!

  def create
    token = cookies.encrypted[:refresh_token]

    return head :unauthorized if token.blank?

    refresh_token = RefreshToken.find_by(token:)

    return head :unauthorized if refresh_token.nil?
    return head :unauthorized if refresh_token.expires_at.past?

    user = refresh_token.user

    refresh_token.destroy
    new_refresh_token = RefreshTokenIssuer.issue_for user

    cookies.encrypted[:refresh_token] = {
      value: new_refresh_token.token,
      httponly: true,
      secure: Rails.env.production?,
      same_site: :strict,
      expires: new_refresh_token.expires_at
    }

    jwt, _payload = Warden::JWTAuth::UserEncoder.new.call user, :user, nil

    response.set_header "Authorization", "Bearer #{jwt}"

    head :ok
  end
end
