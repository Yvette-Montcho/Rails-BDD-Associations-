# Model représentant un like posé par un utilisateur sur un potin ou un commentaire
# Utilise le polymorphisme pour s'associer à n'importe quel type d'objet "likeable"
class Like < ApplicationRecord
  # Un like est posé par un seul utilisateur (clé étrangère : user_id)
  belongs_to :user

  # Association polymorphique : un like peut appartenir à un Gossip OU un Comment
  # likeable_type stocke le nom de la classe ("Gossip" ou "Comment")
  # likeable_id stocke l'identifiant de l'objet concerné
  belongs_to :likeable, polymorphic: true
end
