class Project < ApplicationRecord
  belongs_to :owner, class_name: "User"

  validates :report_interval, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

  after_initialize do
    self.official_start ||= Date.current
  end
end
