require 'rails_helper'

RSpec.describe '/patient_blood_pressures', type: :request do
  let(:valid_attributes) do
    {
      heart_rate_pulse: 1.0,
      blood_pressure_systolic: 1.0,
      blood_pressure_diastolic: 1.0,
    }
  end

  describe 'GET /index' do
    it 'renders a successful response' do
      PatientBloodPressure.create!(valid_attributes)
      get patient_blood_pressures_url
      expect(response).to be_successful
    end
  end

  describe 'GET /show' do
    it 'renders a successful response' do
      record = PatientBloodPressure.create!(valid_attributes)
      get patient_blood_pressure_url(record)
      expect(response).to be_successful
    end
  end

  describe 'POST /create' do
    it 'creates a new record and the RM composition' do
      expect do
        post patient_blood_pressures_url, params: { patient_blood_pressure: valid_attributes }
      end.to change(PatientBloodPressure, :count).by(1)

      expect(PatientBloodPressure.last.rm_composition['_type']).to eq('COMPOSITION')
    end
  end

  describe 'DELETE /destroy' do
    it 'destroys the record' do
      record = PatientBloodPressure.create!(valid_attributes)
      expect do
        delete patient_blood_pressure_url(record)
      end.to change(PatientBloodPressure, :count).by(-1)
    end
  end
end
