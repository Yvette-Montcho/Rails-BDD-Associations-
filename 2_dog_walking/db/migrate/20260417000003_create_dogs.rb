# Migration pour créer la table 'dogs' (chiens)
# Dépend de la table cities (migration 001) qui doit être exécutée avant
class CreateDogs < ActiveRecord::Migration[7.1]
  def change
    # Création de la table dogs avec ses colonnes
    create_table :dogs do |t|
      # Nom du chien (ex: "Rex", "Bella", "Max")
      t.string :name

      # Race du chien (ex: "Labrador", "Berger Allemand", "Chihuahua")
      t.string :breed

      # Clé étrangère vers la ville du chien ; index pour accélérer les jointures
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
