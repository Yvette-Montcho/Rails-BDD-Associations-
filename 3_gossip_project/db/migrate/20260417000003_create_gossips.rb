# Migration pour créer la table 'gossips' (potins)
# Dépend des tables users (002) et cities (001)
class CreateGossips < ActiveRecord::Migration[7.1]
  def change
    # Création de la table gossips avec ses colonnes
    create_table :gossips do |t|
      # Titre du potin (court et accrocheur, ex: "T'as vu ce qui s'est passé hier ?")
      t.string :title

      # Contenu détaillé du potin (texte long)
      t.text :content

      # Clé étrangère vers l'auteur du potin ; index pour accélérer les requêtes
      t.belongs_to :user, index: true

      # Clé étrangère vers la ville du potin (pour la recherche géographique)
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
