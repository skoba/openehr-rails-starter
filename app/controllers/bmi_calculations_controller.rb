class BmiCalculationsController < ApplicationController
  before_action :set_bmi_calculation, only: %i[show edit update destroy]

  # GET /bmi_calculations
  def index
    @bmi_calculations = BmiCalculation.all

    respond_to do |format|
      format.html
      format.json { render json: @bmi_calculations }
    end
  end

  # GET /bmi_calculations/1
  def show
    respond_to do |format|
      format.html
      format.json { render json: @bmi_calculation }
    end
  end

  # GET /bmi_calculations/new
  def new
    @bmi_calculation = BmiCalculation.new
  end

  # GET /bmi_calculations/1/edit
  def edit
  end

  # POST /bmi_calculations
  def create
    @bmi_calculation = BmiCalculation.new(bmi_calculation_params)

    respond_to do |format|
      if @bmi_calculation.save
        format.html { redirect_to bmi_calculation_url(@bmi_calculation), notice: 'Bmi calculation was successfully created.' }
        format.json { render json: @bmi_calculation, status: :created }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @bmi_calculation.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /bmi_calculations/1
  def update
    respond_to do |format|
      if @bmi_calculation.update(bmi_calculation_params)
        format.html { redirect_to bmi_calculation_url(@bmi_calculation), notice: 'Bmi calculation was successfully updated.' }
        format.json { render json: @bmi_calculation, status: :ok }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @bmi_calculation.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /bmi_calculations/1
  def destroy
    @bmi_calculation.destroy!

    respond_to do |format|
      format.html { redirect_to bmi_calculations_url, notice: 'Bmi calculation was successfully destroyed.', status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_bmi_calculation
    @bmi_calculation = BmiCalculation.find(params[:id])
  end

  def bmi_calculation_params
    params.require(:bmi_calculation).permit(:height, :body_weight, :body_mass_index, :body_mass_index_at0013)
  end
end
