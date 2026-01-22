class MilestoneEstimateSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :milestone_estimate
  attributes :report_date, :estimated_date, :milestone_id,
             :created_at, :updated_at
  belongs_to :milestone,
          class: ProjectMilestone,
          record_type: :project_milestone,
          serializer: ProjectMilestoneSerializer
end
