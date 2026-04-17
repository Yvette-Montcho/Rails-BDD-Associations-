# Fichier de données initiales (seeds) pour Gossip Project
# Utilise Faker pour générer des données réalistes
# Exécution : rails db:seed

# ─── Nettoyage de la base avant insertion ────────────────────────────────────
puts "🧹 Nettoyage de la base de données..."

# Suppression dans l'ordre inverse des dépendances pour éviter les erreurs de clé étrangère
Like.destroy_all            # Likes (polymorphiques : gossips et commentaires)
Comment.destroy_all         # Commentaires sur les potins
PrivateMessage.destroy_all  # Messages privés
GossipTag.destroy_all       # Table de jointure gossips ↔ tags
Tag.destroy_all             # Tags / hashtags
Gossip.destroy_all          # Potins
User.destroy_all            # Utilisateurs
City.destroy_all            # Villes

# ─── Création des villes ──────────────────────────────────────────────────────
puts "🏙️ Création de 10 villes..."

# Génération de 10 villes avec Faker
cities = 10.times.map do
  City.create!(
    name:     Faker::Address.city,      # Nom de ville aléatoire
    zip_code: Faker::Address.zip_code   # Code postal aléatoire
  )
end

# ─── Création des utilisateurs ────────────────────────────────────────────────
puts "👤 Création de 10 utilisateurs..."

# Génération de 10 utilisateurs avec des données réalistes
users = 10.times.map do
  User.create!(
    first_name:  Faker::Name.first_name,                  # Prénom aléatoire
    last_name:   Faker::Name.last_name,                   # Nom de famille aléatoire
    description: Faker::Lorem.sentence(word_count: 10),   # Description courte
    email:       Faker::Internet.unique.email,            # Email unique
    age:         rand(18..65),                            # Âge entre 18 et 65 ans
    city:        cities.sample                            # Ville aléatoire
  )
end

# ─── Création des tags ────────────────────────────────────────────────────────
puts "🏷️ Création de 10 tags..."

# Liste de tags thématiques pour un réseau social de potins
tag_titles = [
  "romance", "scandale", "exclu", "bromance",
  "drama", "tendance", "incroyable", "secret",
  "surprise", "celebrite"
]

# Création de chaque tag en base de données
tags = tag_titles.map { |title| Tag.create!(title: title) }

# ─── Création des potins ──────────────────────────────────────────────────────
puts "💬 Création de 20 potins..."

# Génération de 20 potins avec Faker
gossips = 20.times.map do
  Gossip.create!(
    title:   Faker::Lorem.sentence(word_count: 5),          # Titre court et accrocheur
    content: Faker::Lorem.paragraph(sentence_count: 3),     # Contenu détaillé
    user:    users.sample,                                   # Auteur aléatoire
    city:    cities.sample                                   # Ville du potin
  )
end

# Attribution d'au moins 1 tag à chaque potin (via la table de jointure gossip_tags)
gossips.each do |gossip|
  # Sélection de 1 à 3 tags aléatoires sans doublon
  tags.sample(rand(1..3)).each do |tag|
    GossipTag.create!(gossip: gossip, tag: tag)
  end
end

# ─── Création des messages privés ─────────────────────────────────────────────
puts "📩 Création de 10 messages privés..."

# Génération de 10 messages privés entre utilisateurs aléatoires
10.times do
  # Sélection de deux utilisateurs différents pour l'expéditeur et le destinataire
  sender, recipient = users.sample(2)
  PrivateMessage.create!(
    content:   Faker::Lorem.sentence(word_count: 8),  # Contenu du message
    sender:    sender,                                 # Expéditeur (User)
    recipient: recipient                               # Destinataire (User)
  )
end

# ─── Création des commentaires ────────────────────────────────────────────────
puts "💬 Création de 20 commentaires..."

# Génération de 20 commentaires sur des potins aléatoires
comments = 20.times.map do
  Comment.create!(
    content: Faker::Lorem.sentence(word_count: 6),  # Texte du commentaire
    user:    users.sample,                           # Auteur du commentaire
    gossip:  gossips.sample                          # Potin commenté
  )
end

# ─── Création des likes ───────────────────────────────────────────────────────
puts "❤️ Création de 20 likes..."

# Génération de 20 likes placés sur des potins ou des commentaires (polymorphisme)
20.times do
  # Sélection aléatoire du type d'objet likeable (Gossip ou Comment)
  likeable = [gossips.sample, comments.sample].sample

  Like.create!(
    user:     users.sample,  # Utilisateur qui like
    likeable: likeable       # Objet liké (Gossip ou Comment via polymorphisme)
  )
end

# ─── Résumé de l'insertion ────────────────────────────────────────────────────
puts ""
puts "✅ Seeds terminés !"
puts "   #{City.count} villes créées"
puts "   #{User.count} utilisateurs créés"
puts "   #{Tag.count} tags créés"
puts "   #{Gossip.count} potins créés"
puts "   #{GossipTag.count} liens potin-tag créés"
puts "   #{PrivateMessage.count} messages privés créés"
puts "   #{Comment.count} commentaires créés"
puts "   #{Like.count} likes créés"
