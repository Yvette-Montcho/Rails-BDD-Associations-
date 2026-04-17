# Model représentant une ville (relation 1-N avec doctors, patients et appointments)
class City < ApplicationRecord
  # Une ville peut accueillir plusieurs médecins (1-N)
  has_many :doctors

  # Une ville peut contenir plusieurs patients (1-N)
  has_many :patients

  # Une ville peut avoir plusieurs rendez-vous qui s'y déroulent (1-N)
  has_many :appointments
end
