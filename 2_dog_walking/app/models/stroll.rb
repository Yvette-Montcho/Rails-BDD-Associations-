# Model représentant une promenade (Stroll) : table intermédiaire de la relation N-N Dogsitter ↔ Dog
# Une promenade lie un promeneur et un chien à une date précise
class Stroll < ApplicationRecord
  # Une promenade est effectuée par un seul promeneur (clé étrangère : dogsitter_id)
  belongs_to :dogsitter

  # Une promenade concerne un seul chien (clé étrangère : dog_id)
  belongs_to :dog
end
