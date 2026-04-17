# Model représentant un tag (hashtag) pouvant être associé à plusieurs potins
# Exemples : #romance, #scandale, #exclu
class Tag < ApplicationRecord
  # Un tag peut apparaître dans plusieurs entrées de la table de jointure gossip_tags
  has_many :gossip_tags, dependent: :destroy

  # Un tag peut être associé à plusieurs potins (N-N via gossip_tags)
  # IMPORTANT : has_many :gossip_tags doit être déclaré AVANT ce has_many through
  has_many :gossips, through: :gossip_tags
end
