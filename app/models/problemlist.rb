# Generated from openEHR template ProblemList by openehr:scaffold.
class Problemlist < ApplicationRecord
  include OpenehrRails::Storable
  include OpenehrRails::AqlQueryable

  TEMPLATE_ID = 'ProblemList'
  ROOT_ARCHETYPE_ID = 'openEHR-EHR-COMPOSITION.problem_list.v2'

  # Single source of truth linking columns to openEHR RM paths and types.
  FIELD_MAP = {
    'problem_diagnosis_problem_diagnosis_name' => {label: "Problem/Diagnosis name", path: "/content[openEHR-EHR-EVALUATION.problem_diagnosis.v1]/data[at0001]/items[at0002]/value", rm_type: "DV_CODED_TEXT", node_id: "at0002", archetype_id: "openEHR-EHR-EVALUATION.problem_diagnosis.v1", entry_rm_type: "EVALUATION", column_type: :string, required: false},
    'problem_diagnosis_date_time_of_onset' => {label: "Date/time of onset", path: "/content[openEHR-EHR-EVALUATION.problem_diagnosis.v1]/data[at0001]/items[at0077]/value", rm_type: "DV_DATE_TIME", node_id: "at0077", archetype_id: "openEHR-EHR-EVALUATION.problem_diagnosis.v1", entry_rm_type: "EVALUATION", column_type: :datetime, required: false},
    'problem_diagnosis_date_time_clinically_recognised' => {label: "Date/time clinically recognised", path: "/content[openEHR-EHR-EVALUATION.problem_diagnosis.v1]/data[at0001]/items[at0003]/value", rm_type: "DV_DATE_TIME", node_id: "at0003", archetype_id: "openEHR-EHR-EVALUATION.problem_diagnosis.v1", entry_rm_type: "EVALUATION", column_type: :datetime, required: false},
    'problem_diagnosis_date_time_of_resolution' => {label: "Date/time of resolution", path: "/content[openEHR-EHR-EVALUATION.problem_diagnosis.v1]/data[at0001]/items[at0030]/value", rm_type: "DV_DATE_TIME", node_id: "at0030", archetype_id: "openEHR-EHR-EVALUATION.problem_diagnosis.v1", entry_rm_type: "EVALUATION", column_type: :datetime, required: false},
    'problem_diagnosis_diagnostic_certainty' => {label: "Diagnostic certainty", path: "/content[openEHR-EHR-EVALUATION.problem_diagnosis.v1]/data[at0001]/items[at0073]/value", rm_type: "DV_CODED_TEXT", node_id: "at0073", archetype_id: "openEHR-EHR-EVALUATION.problem_diagnosis.v1", entry_rm_type: "EVALUATION", column_type: :string, required: false, code_list: ["at0074", "at0076"], code_labels: {"at0074" => "Suspected", "at0076" => "Confirmed"}, terminology_id: "local"}
  }.freeze

end
