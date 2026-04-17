# Model représentant un potin (Gossip) publié par un utilisateur
# Peut avoir des tags, des commentaires, et recevoir des likes
class Gossip < ApplicationRecord
  # Un potin est écrit par un seul utilisateur (clé étrangère : user_id)
  belongs_to :user

  # Un potin est associé à une ville précise (pour la recherche géographique)
  belongs_to :city

  # Un potin peut apparaître dans plusieurs entrées de la table de jointure gossip_tags
  has_many :gossip_tags, dependent: :destroy

  # Un potin peut avoir plusieurs tags (N-N via gossip_tags)
  # IMPORTANT : has_many :gossip_tags doit être déclaré AVANT ce has_many through
  has_many :tags, through: :gossip_tags

  # Un potin peut avoir plusieurs commentaires ; supprimés si le potin est supprimé
  has_many :comments, dependent: :destroy

  # Un potin peut recevoir plusieurs likes via l'association polymorphique
  # as: :likeable indique que Gossip joue le rôle de "likeable" (polymorphisme)
  has_many :likes, as: :likeable, dependent: :destroy
end
