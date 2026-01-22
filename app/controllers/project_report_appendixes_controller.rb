class ProjectReportAppendixesController < ApplicationController
  before_action :set_project_report_appendix, only: %i[ show update destroy ]

  def initialize
    super ProjectReportAppendixSerializer, ProjectReportAppendix
  end

  # GET /project_report_appendixes
  def index
    @project_report_appendixes = ProjectReportAppendix.all

    render json: @project_report_appendixes
  end

  # GET /project_report_appendixes/1
  def show
    render json: @project_report_appendix
  end

  # POST /project_report_appendixes
  def create
    @project_report_appendix = ProjectReportAppendix.new(project_report_appendix_params)

    if @project_report_appendix.save
      render json: @project_report_appendix, status: :created, location: @project_report_appendix
    else
      render json: @project_report_appendix.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /project_report_appendixes/1
  def update
    if @project_report_appendix.update(project_report_appendix_params)
      render json: @project_report_appendix
    else
      render json: @project_report_appendix.errors, status: :unprocessable_content
    end
  end

  # DELETE /project_report_appendixes/1
  def destroy
    @project_report_appendix.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project_report_appendix
      @project_report_appendix = ProjectReportAppendix.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_report_appendix_params
      params.fetch(:project_report_appendix, {})
    end
end
