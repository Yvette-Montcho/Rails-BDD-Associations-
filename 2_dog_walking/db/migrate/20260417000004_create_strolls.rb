# Migration pour créer la table 'strolls' (promenades)
# Table intermédiaire de la relation N-N entre dogsitters et dogs
# Dépend des tables dogsitters (002) et dogs (003)
class CreateStrolls < ActiveRecord::Migration[7.1]
  def change
    # Création de la table strolls avec ses colonnes
    create_table :strolls do |t|
      # Date et heure de la promenade (format datetime)
      t.datetime :scheduled_at

      # Durée de la promenade en minutes (ex: 30, 60)
      t.integer :duration_minutes

      # Clé étrangère vers le promeneur concerné ; index pour accélérer les requêtes
      t.belongs_to :dogsitter, index: true

      # Clé étrangère vers le chien concerné ; index pour accélérer les requêtes
      t.belongs_to :dog, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
