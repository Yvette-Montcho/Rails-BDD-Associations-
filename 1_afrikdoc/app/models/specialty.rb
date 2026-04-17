# Model représentant une spécialité médicale (ex: Cardiologie, Dermatologie)
# Liée aux médecins via une relation N-N à travers la table de jointure doctor_specialties
class Specialty < ApplicationRecord
  # Une spécialité apparaît dans plusieurs entrées de la table de jointure (1-N)
  has_many :doctor_specialties, dependent: :destroy

  # Une spécialité peut être exercée par plusieurs médecins (N-N via doctor_specialties)
  # L'ordre : has_many :doctor_specialties DOIT précéder ce has_many through
  has_many :doctors, through: :doctor_specialties
end
