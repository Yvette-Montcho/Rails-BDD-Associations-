# Model représentant un utilisateur du réseau social Gossip
# Peut écrire des potins, commenter, liker, et envoyer/recevoir des messages privés
class User < ApplicationRecord
  # Un utilisateur appartient à une seule ville (clé étrangère : city_id)
  belongs_to :city

  # Un utilisateur peut écrire plusieurs potins ; supprimés si l'utilisateur est supprimé
  has_many :gossips, dependent: :destroy

  # Un utilisateur peut écrire plusieurs commentaires ; supprimés si l'utilisateur est supprimé
  has_many :comments, dependent: :destroy

  # Un utilisateur peut liker plusieurs éléments ; supprimés si l'utilisateur est supprimé
  has_many :likes, dependent: :destroy

  # Un utilisateur peut envoyer plusieurs messages privés
  # class_name: "PrivateMessage" indique que "sender_id" référence la table private_messages
  # foreign_key: "sender_id" précise quelle colonne porte la clé étrangère côté expéditeur
  has_many :sent_messages, foreign_key: "sender_id", class_name: "PrivateMessage", dependent: :destroy

  # Un utilisateur peut recevoir plusieurs messages privés
  # foreign_key: "recipient_id" précise quelle colonne porte la clé étrangère côté destinataire
  has_many :received_messages, foreign_key: "recipient_id", class_name: "PrivateMessage", dependent: :destroy
end
