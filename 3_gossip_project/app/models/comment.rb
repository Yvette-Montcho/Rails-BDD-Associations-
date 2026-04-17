# Model représentant un commentaire posté sur un potin
# Un commentaire peut également recevoir des likes (via l'association polymorphique)
class Comment < ApplicationRecord
  # Un commentaire est rédigé par un seul utilisateur (clé étrangère : user_id)
  belongs_to :user

  # Un commentaire est attaché à un seul potin (clé étrangère : gossip_id)
  belongs_to :gossip

  # Un commentaire peut recevoir plusieurs likes via l'association polymorphique
  # as: :likeable indique que Comment joue le rôle de "likeable" (polymorphisme)
  has_many :likes, as: :likeable, dependent: :destroy
end
