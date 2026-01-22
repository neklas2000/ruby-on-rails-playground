class AppSettingsController < ApplicationController
  before_action :set_app_setting, only: %i[ show update destroy ]

  def initialize
    super AppSettingSerializer, AppSetting
  end

  # GET /app_settings
  def index
    @app_settings = AppSetting.all

    render json: @app_settings
  end

  # GET /app_settings/1
  def show
    render json: @app_setting
  end

  # POST /app_settings
  def create
    @app_setting = AppSetting.new(app_setting_params)

    if @app_setting.save
      render json: @app_setting, status: :created, location: @app_setting
    else
      render json: @app_setting.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /app_settings/1
  def update
    if @app_setting.update(app_setting_params)
      render json: @app_setting
    else
      render json: @app_setting.errors, status: :unprocessable_content
    end
  end

  # DELETE /app_settings/1
  def destroy
    @app_setting.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_app_setting
      @app_setting = AppSetting.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def app_setting_params
      params.fetch(:app_setting, {})
    end
end
