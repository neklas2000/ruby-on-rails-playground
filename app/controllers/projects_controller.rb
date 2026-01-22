class ProjectsController < ProtectedController
  skip_before_action :authenticate_user!

  self.serializer_class = ProjectSerializer
  self.model_class = Project

  def index
    serialize Project.includes(json_api_active_record_includes), includes: json_api_serializer_includes, fields: json_api_sparse_fieldsets
  end
end
