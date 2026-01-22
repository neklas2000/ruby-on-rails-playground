class MilestoneEstimatesController < ApplicationController
  before_action :set_milestone_estimate, only: %i[ show update destroy ]

  def initialize
    super MilestoneEstimateSerializer, MilestoneEstimate
  end

  # GET /milestone_estimates
  def index
    @milestone_estimates = MilestoneEstimate.all

    render json: @milestone_estimates
  end

  # GET /milestone_estimates/1
  def show
    render json: @milestone_estimate
  end

  # POST /milestone_estimates
  def create
    @milestone_estimate = MilestoneEstimate.new(milestone_estimate_params)

    if @milestone_estimate.save
      render json: @milestone_estimate, status: :created, location: @milestone_estimate
    else
      render json: @milestone_estimate.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /milestone_estimates/1
  def update
    if @milestone_estimate.update(milestone_estimate_params)
      render json: @milestone_estimate
    else
      render json: @milestone_estimate.errors, status: :unprocessable_content
    end
  end

  # DELETE /milestone_estimates/1
  def destroy
    @milestone_estimate.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_milestone_estimate
      @milestone_estimate = MilestoneEstimate.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def milestone_estimate_params
      params.fetch(:milestone_estimate, {})
    end
end
