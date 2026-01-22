class ProjectReport < ApplicationRecord
  belongs_to :project

  after_initialize do
    self.report_date ||= Date.current
  end
end
