class PatientBloodPressuresController < ApplicationController
  before_action :set_patient_blood_pressure, only: %i[show edit update destroy]

  # GET /patient_blood_pressures
  def index
    @patient_blood_pressures = PatientBloodPressure.all

    respond_to do |format|
      format.html
      format.json { render json: @patient_blood_pressures }
    end
  end

  # GET /patient_blood_pressures/1
  def show
    respond_to do |format|
      format.html
      format.json { render json: @patient_blood_pressure }
    end
  end

  # GET /patient_blood_pressures/new
  def new
    @patient_blood_pressure = PatientBloodPressure.new
  end

  # GET /patient_blood_pressures/1/edit
  def edit
  end

  # POST /patient_blood_pressures
  def create
    @patient_blood_pressure = PatientBloodPressure.new(patient_blood_pressure_params)

    respond_to do |format|
      if @patient_blood_pressure.save
        format.html { redirect_to patient_blood_pressure_url(@patient_blood_pressure), notice: 'Colnec patient blood pressure.v0 was successfully created.' }
        format.json { render json: @patient_blood_pressure, status: :created }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @patient_blood_pressure.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /patient_blood_pressures/1
  def update
    respond_to do |format|
      if @patient_blood_pressure.update(patient_blood_pressure_params)
        format.html { redirect_to patient_blood_pressure_url(@patient_blood_pressure), notice: 'Colnec patient blood pressure.v0 was successfully updated.' }
        format.json { render json: @patient_blood_pressure, status: :ok }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @patient_blood_pressure.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /patient_blood_pressures/1
  def destroy
    @patient_blood_pressure.destroy!

    respond_to do |format|
      format.html { redirect_to patient_blood_pressures_url, notice: 'Colnec patient blood pressure.v0 was successfully destroyed.', status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_patient_blood_pressure
    @patient_blood_pressure = PatientBloodPressure.find(params[:id])
  end

  def patient_blood_pressure_params
    params.require(:patient_blood_pressure).permit(:heart_rate_pulse, :blood_pressure_systolic, :blood_pressure_diastolic)
  end
end
