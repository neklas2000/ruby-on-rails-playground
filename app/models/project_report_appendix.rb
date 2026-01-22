class ProjectReportAppendix < ApplicationRecord
  belongs_to :file, class_name: "UploadedFile"
  belongs_to :report, class_name: "ProjectReport"
end
