require 'rails_helper'

RSpec.describe '/problemlists', type: :request do
  let(:valid_attributes) do
    {
      problem_diagnosis_problem_diagnosis_name: 'test',
      problem_diagnosis_date_time_of_onset: Time.current,
      problem_diagnosis_date_time_clinically_recognised: Time.current,
      problem_diagnosis_date_time_of_resolution: Time.current,
      problem_diagnosis_diagnostic_certainty: "at0074",
    }
  end

  describe 'GET /index' do
    it 'renders a successful response' do
      Problemlist.create!(valid_attributes)
      get problemlists_url
      expect(response).to be_successful
    end
  end

  describe 'GET /show' do
    it 'renders a successful response' do
      record = Problemlist.create!(valid_attributes)
      get problemlist_url(record)
      expect(response).to be_successful
    end
  end

  describe 'POST /create' do
    it 'creates a new record and the RM composition' do
      expect do
        post problemlists_url, params: { problemlist: valid_attributes }
      end.to change(Problemlist, :count).by(1)

      expect(Problemlist.last.rm_composition['_type']).to eq('COMPOSITION')
    end
  end

  describe 'DELETE /destroy' do
    it 'destroys the record' do
      record = Problemlist.create!(valid_attributes)
      expect do
        delete problemlist_url(record)
      end.to change(Problemlist, :count).by(-1)
    end
  end
end
