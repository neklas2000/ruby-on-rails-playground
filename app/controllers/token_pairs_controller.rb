class TokenPairsController < ApplicationController
  before_action :set_token_pair, only: %i[ show update destroy ]

  def initialize
    super TokenPairSerializer, TokenPair
  end

  # GET /token_pairs
  def index
    @token_pairs = TokenPair.all

    render json: @token_pairs
  end

  # GET /token_pairs/1
  def show
    render json: @token_pair
  end

  # POST /token_pairs
  def create
    @token_pair = TokenPair.new(token_pair_params)

    if @token_pair.save
      render json: @token_pair, status: :created, location: @token_pair
    else
      render json: @token_pair.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /token_pairs/1
  def update
    if @token_pair.update(token_pair_params)
      render json: @token_pair
    else
      render json: @token_pair.errors, status: :unprocessable_content
    end
  end

  # DELETE /token_pairs/1
  def destroy
    @token_pair.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_token_pair
      @token_pair = TokenPair.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def token_pair_params
      params.fetch(:token_pair, {})
    end
end
