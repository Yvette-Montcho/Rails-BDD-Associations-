# Model représentant un chien inscrit sur la plateforme
# Relations : appartient à une ville, a des promenades, et peut avoir plusieurs promeneurs
class Dog < ApplicationRecord
  # Un chien appartient à une seule ville (clé étrangère : city_id)
  belongs_to :city

  # Un chien peut avoir plusieurs promenades ; si supprimé, ses promenades le sont aussi
  has_many :strolls, dependent: :destroy

  # Un chien peut avoir plusieurs promeneurs en passant par les promenades (N-N via strolls)
  # IMPORTANT : has_many :strolls doit être déclaré AVANT ce has_many through
  has_many :dogsitters, through: :strolls
end
