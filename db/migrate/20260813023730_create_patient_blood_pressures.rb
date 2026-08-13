class CreatePatientBloodPressures < ActiveRecord::Migration[8.1]
  def change
    create_table :patient_blood_pressures do |t|
      t.float :heart_rate_pulse
      t.string :heart_rate_pulse_units, default: '/min'
      t.float :blood_pressure_systolic
      t.string :blood_pressure_systolic_units, default: 'mm[Hg]'
      t.float :blood_pressure_diastolic
      t.string :blood_pressure_diastolic_units, default: 'mm[Hg]'
      t.string :ehr_id
      t.datetime :composed_at
      t.json :rm_composition
      t.string :template_id, null: false, default: 'patient_blood_pressure.v1'
      t.string :uid

      t.timestamps
    end
    add_index :patient_blood_pressures, :ehr_id
    add_index :patient_blood_pressures, :uid, unique: true
  end
end
