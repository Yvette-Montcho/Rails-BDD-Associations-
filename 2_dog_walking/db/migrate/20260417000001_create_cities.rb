# Migration pour créer la table 'cities' (villes)
# À exécuter en premier car dogsitters et dogs référencent cette table
class CreateCities < ActiveRecord::Migration[7.1]
  def change
    # Création de la table cities avec ses colonnes
    create_table :cities do |t|
      # Nom de la ville (ex: "Paris", "Lyon", "Marseille")
      t.string :city_name

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
