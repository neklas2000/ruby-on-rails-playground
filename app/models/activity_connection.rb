class ActivityConnection < ApplicationRecord
  belongs_to :parent_activity, class_name: "ProjectActivity"
  belongs_to :child_activity, class_name: "ProjectActivity"

  enum connection_type, successor: "successor", predecessor: "predecessor"
end
