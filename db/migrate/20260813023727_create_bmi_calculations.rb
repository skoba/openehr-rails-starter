class CreateBmiCalculations < ActiveRecord::Migration[8.1]
  def change
    create_table :bmi_calculations do |t|
      t.float :height
      t.string :height_units, default: 'cm'
      t.float :body_weight
      t.string :body_weight_units, default: 'kg'
      t.float :body_mass_index
      t.string :body_mass_index_units, default: 'kg/m2'
      t.string :body_mass_index_at0013
      t.string :ehr_id
      t.datetime :composed_at
      t.json :rm_composition
      t.string :template_id, null: false, default: 'bmi_calculation'
      t.string :uid

      t.timestamps
    end
    add_index :bmi_calculations, :ehr_id
    add_index :bmi_calculations, :uid, unique: true
  end
end
