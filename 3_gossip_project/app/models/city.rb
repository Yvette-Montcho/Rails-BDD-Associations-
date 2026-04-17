# Model représentant une ville dans le réseau social Gossip
# Permet de rechercher des potins par localisation géographique
class City < ApplicationRecord
  # Une ville peut être associée à plusieurs utilisateurs (relation 1-N)
  has_many :users

  # Une ville peut être mentionnée dans plusieurs potins (relation 1-N)
  has_many :gossips
end
