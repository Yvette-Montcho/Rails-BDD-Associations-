# Migration pour créer la table de jointure 'doctor_specialties'
# Modélise la relation N-N entre doctors et specialties
# Dépend des tables doctors (002) et specialties (005)
class CreateDoctorSpecialties < ActiveRecord::Migration[7.1]
  def change
    # Création de la table de jointure doctor_specialties
    create_table :doctor_specialties do |t|
      # Clé étrangère vers le médecin ; index pour accélérer les requêtes sur doctor_id
      t.belongs_to :doctor, index: true

      # Clé étrangère vers la spécialité ; index pour accélérer les requêtes sur specialty_id
      t.belongs_to :specialty, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
