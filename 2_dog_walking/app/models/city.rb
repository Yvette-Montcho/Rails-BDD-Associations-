# Model représentant une ville dans l'application de promenade de chiens
# Chaque promeneur et chaque chien appartiennent à une seule ville
class City < ApplicationRecord
  # Une ville peut contenir plusieurs promeneurs (relation 1-N)
  has_many :dogsitters

  # Une ville peut contenir plusieurs chiens (relation 1-N)
  has_many :dogs
end
