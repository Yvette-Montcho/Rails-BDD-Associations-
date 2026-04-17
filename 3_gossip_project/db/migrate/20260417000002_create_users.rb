# Migration pour créer la table 'users' (utilisateurs du réseau social)
# Dépend de la table cities (migration 001) qui doit être exécutée avant
class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    # Création de la table users avec ses colonnes
    create_table :users do |t|
      # Prénom de l'utilisateur (ex: "Jean")
      t.string :first_name

      # Nom de famille de l'utilisateur (ex: "Dupont")
      t.string :last_name

      # Description / bio de l'utilisateur (texte long)
      t.text :description

      # Adresse e-mail de l'utilisateur (pour l'authentification et les notifications)
      t.string :email

      # Âge de l'utilisateur (entier, ex: 25)
      t.integer :age

      # Clé étrangère vers la ville de l'utilisateur ; index pour accélérer les jointures
      t.belongs_to :city, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
