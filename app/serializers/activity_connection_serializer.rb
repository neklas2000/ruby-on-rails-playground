class ActivityConnectionSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :activity_connection
  attributes :parent_activity_id, :child_activity_id, :connection_type
  belongs_to :parent_activity,
             class: ProjectActivity,
             record_type: :project_activities,
             serializer: ProjectActivitySerializer
  belongs_to :child_activity,
             class: ProjectActivity,
             record_type: :project_activities,
             serializer: ProjectActivitySerializer
end
