class ProjectReportsController < ApplicationController
  before_action :set_project_report, only: %i[ show update destroy ]

  def initialize
    super ProjectReportSerializer, ProjectReport
  end

  # GET /project_reports
  def index
    @project_reports = ProjectReport.all

    render json: @project_reports
  end

  # GET /project_reports/1
  def show
    render json: @project_report
  end

  # POST /project_reports
  def create
    @project_report = ProjectReport.new(project_report_params)

    if @project_report.save
      render json: @project_report, status: :created, location: @project_report
    else
      render json: @project_report.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /project_reports/1
  def update
    if @project_report.update(project_report_params)
      render json: @project_report
    else
      render json: @project_report.errors, status: :unprocessable_content
    end
  end

  # DELETE /project_reports/1
  def destroy
    @project_report.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project_report
      @project_report = ProjectReport.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_report_params
      params.fetch(:project_report, {})
    end
end
