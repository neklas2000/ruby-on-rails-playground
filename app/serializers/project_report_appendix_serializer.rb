class ProjectReportAppendixSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :project_report_appendix
  attributes :file_id, :report_id, :created_at,
             :updated_at
  belongs_to :file,
             class: UploadedFile,
             record_type: :uploaded_file,
             serializer: UploadedFileSerializer
  belongs_to :report,
          class: ProjectReport,
          record_type: :project_report,
          serializer: ProjectReportSerializer
end
