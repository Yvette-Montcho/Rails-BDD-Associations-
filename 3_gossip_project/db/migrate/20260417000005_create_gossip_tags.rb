# Migration pour créer la table de jointure 'gossip_tags'
# Modélise la relation N-N entre gossips et tags
# Dépend des tables gossips (003) et tags (004)
class CreateGossipTags < ActiveRecord::Migration[7.1]
  def change
    # Création de la table de jointure gossip_tags
    create_table :gossip_tags do |t|
      # Clé étrangère vers le potin ; index pour accélérer les requêtes sur gossip_id
      t.belongs_to :gossip, index: true

      # Clé étrangère vers le tag ; index pour accélérer les requêtes sur tag_id
      t.belongs_to :tag, index: true

      # Colonnes created_at et updated_at gérées automatiquement par Rails
      t.timestamps
    end
  end
end
