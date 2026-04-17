# Model représentant un message privé (MP) entre deux utilisateurs
# Utilise class_name pour différencier l'expéditeur du destinataire (deux User différents)
class PrivateMessage < ApplicationRecord
  # L'expéditeur est un utilisateur : class_name indique que sender_id référence la table users
  # Contrairement à belongs_to :user, ceci permet d'appeler message.sender (plus explicite)
  belongs_to :sender, class_name: "User"

  # Le destinataire est aussi un utilisateur : recipient_id référence également la table users
  # Contrairement à belongs_to :user, ceci permet d'appeler message.recipient (plus explicite)
  belongs_to :recipient, class_name: "User"
end
