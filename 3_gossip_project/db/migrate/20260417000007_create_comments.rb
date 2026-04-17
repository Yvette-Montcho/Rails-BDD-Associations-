# Migration pour créer la table 'comments' (commentaires sur les potins)
# Dépend des tables users (002) et gossips (003)
class CreateComments < ActiveRecord::Migration[7.1]
  def change
    # Création de la table comments avec ses colonnes
    create_table :comments do |t|
      # Contenu du commentaire (texte long)
      t.text :content

      # Clé étrangère vers l'auteur du commentaire ; index pour accélérer les requêtes
      t.belongs_to :user, index: true

      # Clé étrangère vers le potin commenté ; index pour accélérer les requêtes
      t.belongs_to :gossip, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
