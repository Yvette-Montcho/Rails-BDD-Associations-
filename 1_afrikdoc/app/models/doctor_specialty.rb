# Table de jointure entre Doctor et Specialty pour modéliser la relation N-N
# Un médecin peut avoir plusieurs spécialités et une spécialité peut concerner plusieurs médecins
class DoctorSpecialty < ApplicationRecord
  # Ce lien appartient à un médecin précis (clé étrangère : doctor_id)
  belongs_to :doctor

  # Ce lien appartient à une spécialité précise (clé étrangère : specialty_id)
  belongs_to :specialty
end
