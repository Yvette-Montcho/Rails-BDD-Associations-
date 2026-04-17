# Migration pour créer la table 'likes' (likes sur potins et commentaires)
# Utilise une association polymorphique : un like peut appartenir à un Gossip OU un Comment
class CreateLikes < ActiveRecord::Migration[7.1]
  def change
    # Création de la table likes avec ses colonnes
    create_table :likes do |t|
      # Clé étrangère vers l'utilisateur qui a liké ; index pour accélérer les requêtes
      t.belongs_to :user, index: true

      # Colonne polymorphique : stocke le nom de la classe concernée ("Gossip" ou "Comment")
      # polymorphic: true crée deux colonnes : likeable_type (string) et likeable_id (integer)
      t.belongs_to :likeable, polymorphic: true, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
