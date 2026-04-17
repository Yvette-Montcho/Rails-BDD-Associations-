# Classe abstraite de base dont héritent tous les models ActiveRecord de l'application
# Elle centralise la configuration commune à tous les models
class ApplicationRecord < ActiveRecord::Base
  # Empêche l'instanciation directe de cette classe (elle ne correspond à aucune table)
  self.abstract_class = true
end
