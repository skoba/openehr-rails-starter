require 'rails_helper'

RSpec.describe '/bmi_calculations', type: :request do
  let(:valid_attributes) do
    {
      height: 1.0,
      body_weight: 1.0,
      body_mass_index: 1.0,
      body_mass_index_at0013: 'test',
    }
  end

  describe 'GET /index' do
    it 'renders a successful response' do
      BmiCalculation.create!(valid_attributes)
      get bmi_calculations_url
      expect(response).to be_successful
    end
  end

  describe 'GET /show' do
    it 'renders a successful response' do
      record = BmiCalculation.create!(valid_attributes)
      get bmi_calculation_url(record)
      expect(response).to be_successful
    end
  end

  describe 'POST /create' do
    it 'creates a new record and the RM composition' do
      expect do
        post bmi_calculations_url, params: { bmi_calculation: valid_attributes }
      end.to change(BmiCalculation, :count).by(1)

      expect(BmiCalculation.last.rm_composition['_type']).to eq('COMPOSITION')
    end
  end

  describe 'DELETE /destroy' do
    it 'destroys the record' do
      record = BmiCalculation.create!(valid_attributes)
      expect do
        delete bmi_calculation_url(record)
      end.to change(BmiCalculation, :count).by(-1)
    end
  end
end
