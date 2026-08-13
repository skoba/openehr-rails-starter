class CreateProblemlists < ActiveRecord::Migration[8.1]
  def change
    create_table :problemlists do |t|
      t.string :problem_diagnosis_problem_diagnosis_name
      t.datetime :problem_diagnosis_date_time_of_onset
      t.datetime :problem_diagnosis_date_time_clinically_recognised
      t.datetime :problem_diagnosis_date_time_of_resolution
      t.string :problem_diagnosis_diagnostic_certainty
      t.string :ehr_id
      t.datetime :composed_at
      t.json :rm_composition
      t.string :template_id, null: false, default: 'ProblemList'
      t.string :uid

      t.timestamps
    end
    add_index :problemlists, :ehr_id
    add_index :problemlists, :uid, unique: true
  end
end
