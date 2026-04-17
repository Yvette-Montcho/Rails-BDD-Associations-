# Fichier de données initiales (seeds) pour AfrikDoc
# Utilise Faker pour générer des données réalistes
# Exécution : rails db:seed

# ─── Nettoyage de la base avant insertion ────────────────────────────────────
puts "🧹 Nettoyage de la base de données..."

# Suppression dans l'ordre inverse des dépendances pour éviter les erreurs de clé étrangère
DoctorSpecialty.destroy_all  # Table de jointure doctors ↔ specialties
Appointment.destroy_all      # Table de jointure doctors ↔ patients
Specialty.destroy_all        # Spécialités médicales
Doctor.destroy_all           # Médecins
Patient.destroy_all          # Patients
City.destroy_all             # Villes

# ─── Création des villes ──────────────────────────────────────────────────────
puts "🌍 Création de 10 villes..."

# Génération de 10 villes avec des noms et codes postaux aléatoires
cities = 10.times.map do
  City.create!(
    name:     Faker::Address.city,      # Nom de ville aléatoire
    zip_code: Faker::Address.zip_code   # Code postal aléatoire
  )
end

# ─── Création des spécialités médicales ──────────────────────────────────────
puts "🏥 Création des spécialités médicales..."

# Liste prédéfinie de spécialités médicales courantes
specialty_names = [
  "Cardiologie",       # Maladies du cœur
  "Dermatologie",      # Maladies de la peau
  "Pédiatrie",         # Médecine des enfants
  "Neurologie",        # Maladies du système nerveux
  "Ophtalmologie",     # Maladies des yeux
  "Gynécologie",       # Santé féminine
  "Orthopédie",        # Maladies des os et articulations
  "Psychiatrie",       # Santé mentale
  "Radiologie",        # Imagerie médicale
  "Chirurgie générale" # Chirurgie polyvalente
]

# Création de chaque spécialité en base de données
specialties = specialty_names.map { |name| Specialty.create!(name: name) }

# ─── Création des médecins ────────────────────────────────────────────────────
puts "👨‍⚕️ Création de 15 médecins..."

# Génération de 15 médecins avec Faker
doctors = 15.times.map do
  Doctor.create!(
    first_name: Faker::Name.first_name,   # Prénom aléatoire
    last_name:  Faker::Name.last_name,    # Nom de famille aléatoire
    zip_code:   Faker::Address.zip_code,  # Code postal du cabinet
    city:       cities.sample             # Ville aléatoire parmi celles créées
  )
end

# Attribution de 1 à 3 spécialités à chaque médecin (via la table de jointure)
doctors.each do |doctor|
  # Sélection aléatoire de 1 à 3 spécialités sans doublon
  specialties.sample(rand(1..3)).each do |specialty|
    DoctorSpecialty.create!(doctor: doctor, specialty: specialty)
  end
end

# ─── Création des patients ────────────────────────────────────────────────────
puts "🧑‍🤝‍🧑 Création de 20 patients..."

# Génération de 20 patients avec Faker
patients = 20.times.map do
  Patient.create!(
    first_name: Faker::Name.first_name,  # Prénom aléatoire
    last_name:  Faker::Name.last_name,   # Nom de famille aléatoire
    city:       cities.sample            # Ville aléatoire parmi celles créées
  )
end

# ─── Création des rendez-vous ─────────────────────────────────────────────────
puts "📅 Création de 30 rendez-vous..."

# Génération de 30 rendez-vous en liant aléatoirement médecins et patients
30.times do
  Appointment.create!(
    date:    Faker::Time.forward(days: 60),  # Date dans les 60 prochains jours
    doctor:  doctors.sample,                 # Médecin aléatoire
    patient: patients.sample,                # Patient aléatoire
    city:    cities.sample                   # Ville du cabinet (optionnel)
  )
end

# ─── Résumé de l'insertion ────────────────────────────────────────────────────
puts ""
puts "✅ Seeds terminés !"
puts "   #{City.count} villes créées"
puts "   #{Specialty.count} spécialités créées"
puts "   #{Doctor.count} médecins créés"
puts "   #{Patient.count} patients créés"
puts "   #{Appointment.count} rendez-vous créés"
puts "   #{DoctorSpecialty.count} liens médecin-spécialité créés"
