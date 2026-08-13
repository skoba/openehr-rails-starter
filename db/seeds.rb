# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
OpenehrTemplate.from_opt_file(Rails.root.join('app/templates/operational/bmi_calculation.opt')) if defined?(OpenehrTemplate)
OpenehrTemplate.from_opt_file(Rails.root.join('app/templates/operational/ProblemList.opt')) if defined?(OpenehrTemplate)
OpenehrTemplate.from_opt_file(Rails.root.join('app/templates/operational/patient_blood_pressure.v1.opt')) if defined?(OpenehrTemplate)
