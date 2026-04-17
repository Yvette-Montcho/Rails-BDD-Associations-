# Migration pour créer la table 'doctors' (médecins)
# Dépend de la table cities (migration 001) qui doit être exécutée avant
class CreateDoctors < ActiveRecord::Migration[7.1]
  def change
    # Création de la table doctors avec ses colonnes
    create_table :doctors do |t|
      # Prénom du médecin (ex: "Amadou")
      t.string :first_name

      # Nom de famille du médecin (ex: "Diallo")
      t.string :last_name

      # Code postal du cabinet médical (utile pour la recherche géographique)
      t.string :zip_code

      # Clé étrangère vers la table cities ; index pour accélérer les jointures
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
