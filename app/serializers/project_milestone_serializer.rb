class ProjectMilestoneSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :project_milestone
  attributes :name, :is_reached, :project_id,
             :created_at, :updated_at
  belongs_to :project
end
