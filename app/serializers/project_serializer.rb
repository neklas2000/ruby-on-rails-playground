class ProjectSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :project
  attributes :name, :official_start, :official_end,
             :report_interval, :type, :created_at, :updated_at,
             :owner_id
  belongs_to :owner, class: User, record_type: :user, serializer: UserSerializer
end
