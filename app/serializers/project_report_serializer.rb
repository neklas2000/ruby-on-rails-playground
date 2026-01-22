class ProjectReportSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :project_report
  attributes :sequence_number, :report_date, :deliverables,
             :hazards, :objectives, :other,
             :project_id, :created_at, :updated_at
  belongs_to :project
end
