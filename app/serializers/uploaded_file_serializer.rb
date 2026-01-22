class UploadedFileSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :uploaded_file
  attributes :name, :mime_type, :uri,
             :user_id, :created_at, :updated_at
  belongs_to :user
end
