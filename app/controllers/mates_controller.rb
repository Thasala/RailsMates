class MatesController < ApplicationController
  before_action :set_mate, only: %i[ show edit update destroy ]
  before_action :authenticate_user!, expect: [ :index, :show]
  before_action :correct_user, only: [:edit, :update, :destroy]
  # GET /mates or /mates.json
  def index
    @mates = current_user.mates  # ✅ only shows mates for logged-in user
  end


  # GET /mates/1 or /mates/1.json
  def show
  end

  # GET /mates/new
  def new
    @mate=current_user.mates.build
    #@mate = Mate.new
  end

  # GET /mates/1/edit
  def edit
  end

  # POST /mates or /mates.json
  def create
    @mate = current_user.mates.build(mate_params)

    respond_to do |format|
      if @mate.save
        format.html { redirect_to @mate, notice: "Mate was successfully created." }
        format.json { render :show, status: :created, location: @mate }
      else
        puts @mate.errors.full_messages  # 👈 optional debug
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @mate.errors, status: :unprocessable_entity }
      end
    end
  end


  # PATCH/PUT /mates/1 or /mates/1.json
  def update
    respond_to do |format|
      if @mate.update(mate_params)
        format.html { redirect_to @mate, notice: "Mate was successfully updated." }
        format.json { render :show, status: :ok, location: @mate }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @mate.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /mates/1 or /mates/1.json
  def destroy
    @mate.destroy!

    respond_to do |format|
      format.html { redirect_to mates_path, status: :see_other, notice: "Mate was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def correct_user
    @mate =current_user.mates.find_by(id: params[:id])
    redirect_to mates_path, notice: "Not Authorized To Edit This Mate" if @mate.nil?
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_mate
      @mate = Mate.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def mate_params
      params.expect(mate: [ :First_Name, :Last_Name, :Phone, :IG , :user_id])
    end
end
