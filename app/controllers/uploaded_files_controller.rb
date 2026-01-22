class UploadedFilesController < ApplicationController
  before_action :set_uploaded_file, only: %i[ show update destroy ]

  def initialize
    super UploadedFileSerializer, UploadedFile
  end

  # GET /api/v1/fileadmin
  def list_my_files
    @uploaded_files = UploadedFile.all

    render json: @uploaded_files
  end

  # GET /api/v1/fileadmin/1
  def get_file
    render json: @uploaded_file
  end

  # POST /api/v1/fileadmin
  def upload
    @uploaded_file = UploadedFile.new(uploaded_file_params)

    if @uploaded_file.save
      render json: @uploaded_file, status: :created, location: @uploaded_file
    else
      render json: @uploaded_file.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /api/v1/fileadmin/1
  def update
    if @uploaded_file.update(uploaded_file_params)
      render json: @uploaded_file
    else
      render json: @uploaded_file.errors, status: :unprocessable_content
    end
  end

  # DELETE /api/v1/fileadmin/1
  def destroy
    @uploaded_file.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_uploaded_file
      @uploaded_file = UploadedFile.find(params.expect(:fileId))
    end

    # Only allow a list of trusted parameters through.
    def uploaded_file_params
      params.fetch(:file, {})
    end
end
