class UserSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :user
  attributes :academic_title, :matriculation_number, :first_name,
             :last_name, :email_verified, :phone_number,
             :email, :encrypted_password, :reset_password_token,
             :reset_password_sent_at, :remember_created_at, :created_at,
             :updated_at
  has_one :token_pair
  has_one :app_settings, class: AppSetting
end
