# Migration pour créer la table 'tags' (hashtags des potins)
# Exemples de tags : #romance, #scandale, #exclu, #bromance
class CreateTags < ActiveRecord::Migration[7.1]
  def change
    # Création de la table tags avec ses colonnes
    create_table :tags do |t|
      # Titre du tag (ex: "romance", "scandale", "exclu")
      t.string :title

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
