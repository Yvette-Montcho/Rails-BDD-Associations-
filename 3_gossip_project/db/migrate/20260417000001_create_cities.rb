# Migration pour créer la table 'cities' (villes)
# À exécuter en premier car users et gossips référencent cette table
class CreateCities < ActiveRecord::Migration[7.1]
  def change
    # Création de la table cities avec ses colonnes
    create_table :cities do |t|
      # Nom de la ville (ex: "Paris", "Dakar", "Abidjan")
      t.string :name

      # Code postal de la ville (ex: "75001", "14000")
      t.string :zip_code

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
