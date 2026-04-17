# Migration pour créer la table 'appointments' (rendez-vous)
# Table intermédiaire de la relation N-N entre doctors et patients
# Dépend des tables doctors (002), patients (003) et cities (001)
class CreateAppointments < ActiveRecord::Migration[7.1]
  def change
    # Création de la table appointments avec ses colonnes
    create_table :appointments do |t|
      # Date et heure du rendez-vous (format datetime : "2026-04-17 14:30:00")
      t.datetime :date

      # Clé étrangère vers le médecin concerné ; index pour accélérer les requêtes
      t.belongs_to :doctor, index: true

      # Clé étrangère vers le patient concerné ; index pour accélérer les requêtes
      t.belongs_to :patient, index: true

      # Clé étrangère vers la ville du cabinet (facultatif : belongs_to :city, optional: true dans le model)
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
