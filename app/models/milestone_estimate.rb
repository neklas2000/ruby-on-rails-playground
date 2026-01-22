class MilestoneEstimate < ApplicationRecord
  belongs_to :milestone, class_name: "ProjectMilestone"

  after_initialize do
    self.report_date ||= Date.current
  end
end
