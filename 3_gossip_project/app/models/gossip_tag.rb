# Table de jointure entre Gossip et Tag pour modéliser la relation N-N
# Un potin peut avoir plusieurs tags et un tag peut être présent sur plusieurs potins
class GossipTag < ApplicationRecord
  # Ce lien appartient à un potin précis (clé étrangère : gossip_id)
  belongs_to :gossip

  # Ce lien appartient à un tag précis (clé étrangère : tag_id)
  belongs_to :tag
end
