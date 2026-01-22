class ProjectActivitySerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :project_activity
  attributes :name, :duration, :start_at,
             :end_at, :project_id, :created_at,
             :updated_at
  belongs_to :project
end
