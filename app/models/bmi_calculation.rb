# Generated from openEHR template bmi_calculation by openehr:scaffold.
class BmiCalculation < ApplicationRecord
  include OpenehrRails::Storable
  include OpenehrRails::AqlQueryable

  TEMPLATE_ID = 'bmi_calculation'
  ROOT_ARCHETYPE_ID = 'openEHR-EHR-COMPOSITION.report-result.v1'

  # Single source of truth linking columns to openEHR RM paths and types.
  FIELD_MAP = {
    'height' => {label: "身長", path: "/content[openEHR-EHR-OBSERVATION.height.v2]/data[at0001]/events[at0002]/data[at0003]/items[at0004]/value", rm_type: "DV_QUANTITY", node_id: "at0004", archetype_id: "openEHR-EHR-OBSERVATION.height.v2", entry_rm_type: "OBSERVATION", column_type: :float, required: false, units: "cm", magnitude_range: [0, 1000]},
    'body_weight' => {label: "体重", path: "/content[openEHR-EHR-OBSERVATION.body_weight.v2]/data[at0002]/events[at0003]/data[at0001]/items[at0004]/value", rm_type: "DV_QUANTITY", node_id: "at0004", archetype_id: "openEHR-EHR-OBSERVATION.body_weight.v2", entry_rm_type: "OBSERVATION", column_type: :float, required: false, units: "kg", magnitude_range: [0, 1000]},
    'body_mass_index' => {label: "Body mass index", path: "/content[openEHR-EHR-OBSERVATION.body_mass_index.v2]/data[at0001]/events[at0002]/data[at0003]/items[at0004]/value", rm_type: "DV_QUANTITY", node_id: "at0004", archetype_id: "openEHR-EHR-OBSERVATION.body_mass_index.v2", entry_rm_type: "OBSERVATION", column_type: :float, required: false, units: "kg/m2", magnitude_range: [0, 1000]},
    'body_mass_index_at0013' => {label: "判定", path: "/content[openEHR-EHR-OBSERVATION.body_mass_index.v2]/data[at0001]/events[at0002]/data[at0003]/items[at0013]/value", rm_type: "DV_TEXT", node_id: "at0013", archetype_id: "openEHR-EHR-OBSERVATION.body_mass_index.v2", entry_rm_type: "OBSERVATION", column_type: :string, required: false}
  }.freeze

  validates :height, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1000 }, allow_nil: true
  validates :body_weight, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1000 }, allow_nil: true
  validates :body_mass_index, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1000 }, allow_nil: true
end
