# Model représentant un médecin sur la plateforme AfrikDoc
# Relations : appartient à une ville, a des rendez-vous, des patients et des spécialités
class Doctor < ApplicationRecord
  # Un médecin est rattaché à une seule ville (clé étrangère : city_id dans la table doctors)
  belongs_to :city

  # Un médecin peut avoir plusieurs rendez-vous ; si le médecin est supprimé, ses RDV le sont aussi
  has_many :appointments, dependent: :destroy

  # Un médecin peut avoir plusieurs patients en passant par les rendez-vous (N-N via appointments)
  # IMPORTANT : has_many :appointments doit être déclaré AVANT ce has_many through
  has_many :patients, through: :appointments

  # Un médecin peut avoir plusieurs entrées dans la table de jointure (1-N)
  has_many :doctor_specialties, dependent: :destroy

  # Un médecin peut exercer plusieurs spécialités (N-N via doctor_specialties)
  # IMPORTANT : has_many :doctor_specialties doit être déclaré AVANT ce has_many through
  has_many :specialties, through: :doctor_specialties
end
