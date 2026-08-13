# Generated from openEHR template patient_blood_pressure.v1 by openehr:scaffold.
class PatientBloodPressure < ApplicationRecord
  include OpenehrRails::Storable
  include OpenehrRails::AqlQueryable

  TEMPLATE_ID = 'patient_blood_pressure.v1'
  ROOT_ARCHETYPE_ID = 'openEHR-EHR-COMPOSITION.encounter.v1'

  # Single source of truth linking columns to openEHR RM paths and types.
  FIELD_MAP = {
    'heart_rate_pulse' => {label: "Rate", path: "/content[openEHR-EHR-OBSERVATION.heart_rate-pulse.v1]/data[at0002]/events[at0003]/data[at0001]/items[at0004]/value", rm_type: "DV_QUANTITY", node_id: "at0004", archetype_id: "openEHR-EHR-OBSERVATION.heart_rate-pulse.v1", entry_rm_type: "OBSERVATION", column_type: :float, required: false, units: "/min", magnitude_range: [0, nil]},
    'blood_pressure_systolic' => {label: "Systolic", path: "/content[openEHR-EHR-OBSERVATION.blood_pressure.v1]/data[at0001]/events[at0006]/data[at0003]/items[at0004]/value", rm_type: "DV_QUANTITY", node_id: "at0004", archetype_id: "openEHR-EHR-OBSERVATION.blood_pressure.v1", entry_rm_type: "OBSERVATION", column_type: :float, required: false, units: "mm[Hg]", magnitude_range: [0, 1000]},
    'blood_pressure_diastolic' => {label: "Diastolic", path: "/content[openEHR-EHR-OBSERVATION.blood_pressure.v1]/data[at0001]/events[at0006]/data[at0003]/items[at0005]/value", rm_type: "DV_QUANTITY", node_id: "at0005", archetype_id: "openEHR-EHR-OBSERVATION.blood_pressure.v1", entry_rm_type: "OBSERVATION", column_type: :float, required: false, units: "mm[Hg]", magnitude_range: [0, 1000]}
  }.freeze

  validates :heart_rate_pulse, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :blood_pressure_systolic, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1000 }, allow_nil: true
  validates :blood_pressure_diastolic, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 1000 }, allow_nil: true
end
