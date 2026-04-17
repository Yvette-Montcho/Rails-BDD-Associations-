# Model représentant un patient sur la plateforme AfrikDoc
# Relations : appartient à une ville, a des rendez-vous et des médecins
class Patient < ApplicationRecord
  # Un patient est rattaché à une seule ville (clé étrangère : city_id dans la table patients)
  belongs_to :city

  # Un patient peut avoir plusieurs rendez-vous ; si le patient est supprimé, ses RDV le sont aussi
  has_many :appointments, dependent: :destroy

  # Un patient peut avoir plusieurs médecins en passant par les rendez-vous (N-N via appointments)
  # IMPORTANT : has_many :appointments doit être déclaré AVANT ce has_many through
  has_many :doctors, through: :appointments
end
