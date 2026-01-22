class ProjectMemberSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :project_member
  attributes :role, :invite_pending, :user_id,
             :project_id, :created_at, :updated_at
  belongs_to :project
  belongs_to :user
end
