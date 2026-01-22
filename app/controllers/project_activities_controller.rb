class ProjectActivitiesController < ApplicationController
  before_action :set_project_activity, only: %i[ show update destroy ]

  def initialize
    super ProjectActivitySerializer, ProjectActivity
  end

  # GET /project_activities
  def index
    @project_activities = ProjectActivity.all

    render json: @project_activities
  end

  # GET /project_activities/1
  def show
    render json: @project_activity
  end

  # POST /project_activities
  def create
    @project_activity = ProjectActivity.new(project_activity_params)

    if @project_activity.save
      render json: @project_activity, status: :created, location: @project_activity
    else
      render json: @project_activity.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /project_activities/1
  def update
    if @project_activity.update(project_activity_params)
      render json: @project_activity
    else
      render json: @project_activity.errors, status: :unprocessable_content
    end
  end

  # DELETE /project_activities/1
  def destroy
    @project_activity.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project_activity
      @project_activity = ProjectActivity.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_activity_params
      params.fetch(:project_activity, {})
    end
end
