Devise.setup do |config|
  config.jwt do |jwt|
    jwt.secret = Rails.application.credentials.devise_jwt_secret
    jwt.dispatch_requests = [
      ["POST", %r{^/login$}]
    ]
    jwt.revocation_requests = [
      ["DELETE", %r{^/logout$}]
    ]
    jwt.expiration_time = 15.minutes.to_i
  end
end
