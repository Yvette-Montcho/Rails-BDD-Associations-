# Migration pour créer la table 'private_messages' (messages privés)
# Utilise deux références vers la table users : sender_id et recipient_id
# On n'utilise pas foreign_key: true car Rails rechercherait des tables "senders" et "recipients" inexistantes
class CreatePrivateMessages < ActiveRecord::Migration[7.1]
  def change
    # Création de la table private_messages avec ses colonnes
    create_table :private_messages do |t|
      # Contenu du message privé (texte long)
      t.text :content

      # Référence vers l'expéditeur (un User) ; index uniquement car la table "senders" n'existe pas
      t.references :sender, index: true

      # Référence vers le destinataire (un User) ; index uniquement car la table "recipients" n'existe pas
      t.references :recipient, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
