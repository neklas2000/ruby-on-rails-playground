class ProjectMember < ApplicationRecord
  belongs_to :project
  belongs_to :user

  enum role, contributor: "Contributor", tutor: "Tutor"
end
