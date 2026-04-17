# Migration pour créer la table 'specialties' (spécialités médicales)
# Cette table remplace l'attribut 'specialty' (string) de la table doctors
class CreateSpecialties < ActiveRecord::Migration[7.1]
  def change
    # Création de la table specialties avec ses colonnes
    create_table :specialties do |t|
      # Nom de la spécialité (ex: "Cardiologie", "Dermatologie", "Pédiatrie")
      t.string :name

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
