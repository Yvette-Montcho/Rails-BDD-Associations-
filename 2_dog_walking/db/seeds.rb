# Fichier de données initiales (seeds) pour Dog Walking
# Utilise Faker pour générer des données réalistes
# Exécution : rails db:seed

# ─── Nettoyage de la base avant insertion ────────────────────────────────────
puts "🧹 Nettoyage de la base de données..."

# Suppression dans l'ordre inverse des dépendances pour éviter les erreurs de clé étrangère
Stroll.destroy_all      # Table de jointure dogsitters ↔ dogs
Dog.destroy_all         # Chiens
Dogsitter.destroy_all   # Promeneurs
City.destroy_all        # Villes

# ─── Création des villes ──────────────────────────────────────────────────────
puts "🏙️ Création de 8 villes..."

# Génération de 8 villes avec des noms réalistes
cities = 8.times.map do
  City.create!(city_name: Faker::Address.city)  # Nom de ville aléatoire
end

# ─── Création des promeneurs ──────────────────────────────────────────────────
puts "🚶 Création de 10 promeneurs..."

# Génération de 10 promeneurs avec Faker
dogsitters = 10.times.map do
  Dogsitter.create!(
    first_name: Faker::Name.first_name,  # Prénom aléatoire
    last_name:  Faker::Name.last_name,   # Nom de famille aléatoire
    city:       cities.sample            # Ville aléatoire parmi celles créées
  )
end

# ─── Création des chiens ──────────────────────────────────────────────────────
puts "🐕 Création de 15 chiens..."

# Liste de races de chiens courantes
dog_breeds = [
  "Labrador Retriever", "Berger Allemand", "Bouledogue Français",
  "Golden Retriever", "Caniche", "Chihuahua", "Boxer",
  "Husky Sibérien", "Dalmatien", "Jack Russell Terrier"
]

# Génération de 15 chiens avec Faker
dogs = 15.times.map do
  Dog.create!(
    name:  Faker::Creature::Dog.name,  # Nom de chien aléatoire
    breed: dog_breeds.sample,          # Race aléatoire parmi la liste
    city:  cities.sample               # Ville aléatoire parmi celles créées
  )
end

# ─── Création des promenades ──────────────────────────────────────────────────
puts "🐾 Création de 25 promenades..."

# Génération de 25 promenades en liant aléatoirement promeneurs et chiens
25.times do
  Stroll.create!(
    scheduled_at:     Faker::Time.forward(days: 30),  # Date dans les 30 prochains jours
    duration_minutes: [30, 45, 60, 90].sample,        # Durée aléatoire parmi les options
    dogsitter:        dogsitters.sample,               # Promeneur aléatoire
    dog:              dogs.sample                      # Chien aléatoire
  )
end

# ─── Résumé de l'insertion ────────────────────────────────────────────────────
puts ""
puts "✅ Seeds terminés !"
puts "   #{City.count} villes créées"
puts "   #{Dogsitter.count} promeneurs créés"
puts "   #{Dog.count} chiens créés"
puts "   #{Stroll.count} promenades créées"
