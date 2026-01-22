class ActivityConnectionsController < ApplicationController
  before_action :set_activity_connection, only: %i[ show update destroy ]

  def initialize
    super ActivityConnectionSerializer, ActivityConnection
  end

  # GET /activity_connections
  def index
    @activity_connections = ActivityConnection.all

    render json: @activity_connections
  end

  # GET /activity_connections/1
  def show
    render json: @activity_connection
  end

  # POST /activity_connections
  def create
    @activity_connection = ActivityConnection.new(activity_connection_params)

    if @activity_connection.save
      render json: @activity_connection, status: :created, location: @activity_connection
    else
      render json: @activity_connection.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /activity_connections/1
  def update
    if @activity_connection.update(activity_connection_params)
      render json: @activity_connection
    else
      render json: @activity_connection.errors, status: :unprocessable_content
    end
  end

  # DELETE /activity_connections/1
  def destroy
    @activity_connection.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_activity_connection
      @activity_connection = ActivityConnection.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def activity_connection_params
      params.fetch(:activity_connection, {})
    end
end
