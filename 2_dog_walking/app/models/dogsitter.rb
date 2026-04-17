# Model représentant un promeneur de chiens (dogsitter)
# Relations : appartient à une ville, a des promenades, et peut promener plusieurs chiens
class Dogsitter < ApplicationRecord
  # Un promeneur appartient à une seule ville (clé étrangère : city_id)
  belongs_to :city

  # Un promeneur peut effectuer plusieurs promenades ; si supprimé, ses promenades le sont aussi
  has_many :strolls, dependent: :destroy

  # Un promeneur peut promener plusieurs chiens en passant par les promenades (N-N via strolls)
  # IMPORTANT : has_many :strolls doit être déclaré AVANT ce has_many through
  has_many :dogs, through: :strolls
end
