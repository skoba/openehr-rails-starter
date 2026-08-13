class ProblemlistsController < ApplicationController
  before_action :set_problemlist, only: %i[show edit update destroy]

  # GET /problemlists
  def index
    @problemlists = Problemlist.all

    respond_to do |format|
      format.html
      format.json { render json: @problemlists }
    end
  end

  # GET /problemlists/1
  def show
    respond_to do |format|
      format.html
      format.json { render json: @problemlist }
    end
  end

  # GET /problemlists/new
  def new
    @problemlist = Problemlist.new
  end

  # GET /problemlists/1/edit
  def edit
  end

  # POST /problemlists
  def create
    @problemlist = Problemlist.new(problemlist_params)

    respond_to do |format|
      if @problemlist.save
        format.html { redirect_to problemlist_url(@problemlist), notice: 'Problemlist was successfully created.' }
        format.json { render json: @problemlist, status: :created }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @problemlist.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /problemlists/1
  def update
    respond_to do |format|
      if @problemlist.update(problemlist_params)
        format.html { redirect_to problemlist_url(@problemlist), notice: 'Problemlist was successfully updated.' }
        format.json { render json: @problemlist, status: :ok }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @problemlist.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /problemlists/1
  def destroy
    @problemlist.destroy!

    respond_to do |format|
      format.html { redirect_to problemlists_url, notice: 'Problemlist was successfully destroyed.', status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_problemlist
    @problemlist = Problemlist.find(params[:id])
  end

  def problemlist_params
    params.require(:problemlist).permit(:problem_diagnosis_problem_diagnosis_name, :problem_diagnosis_date_time_of_onset, :problem_diagnosis_date_time_clinically_recognised, :problem_diagnosis_date_time_of_resolution, :problem_diagnosis_diagnostic_certainty)
  end
end
