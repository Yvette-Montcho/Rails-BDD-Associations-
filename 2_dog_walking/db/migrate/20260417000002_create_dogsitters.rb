# Migration pour créer la table 'dogsitters' (promeneurs de chiens)
# Dépend de la table cities (migration 001) qui doit être exécutée avant
class CreateDogsitters < ActiveRecord::Migration[7.1]
  def change
    # Création de la table dogsitters avec ses colonnes
    create_table :dogsitters do |t|
      # Prénom du promeneur (ex: "Marie")
      t.string :first_name

      # Nom de famille du promeneur (ex: "Dupont")
      t.string :last_name

      # Clé étrangère vers la ville du promeneur ; index pour accélérer les jointures
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
