class TokenPairSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :token_pair
  attributes :access_token, :access_token_expiration_date, :refresh_token,
             :refresh_token_expiration_date, :user_id, :created_at,
             :updated_at
  has_one :user
end
