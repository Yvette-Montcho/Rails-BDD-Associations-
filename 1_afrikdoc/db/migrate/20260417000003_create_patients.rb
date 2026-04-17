# Migration pour créer la table 'patients' (patients)
# Dépend de la table cities (migration 001) qui doit être exécutée avant
class CreatePatients < ActiveRecord::Migration[7.1]
  def change
    # Création de la table patients avec ses colonnes
    create_table :patients do |t|
      # Prénom du patient (ex: "Fatou")
      t.string :first_name

      # Nom de famille du patient (ex: "Traoré")
      t.string :last_name

      # Clé étrangère vers la table cities ; index pour accélérer les jointures
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
