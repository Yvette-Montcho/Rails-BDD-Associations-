# Rails BDD Associations 


Ce dépôt contient **3 applications Rails** indépendantes illustrant les associations entre modèles de base de données (relations 1-N et N-N) avec ActiveRecord.

---

## Sommaire

- [Rails BDD Associations](#rails-bdd-associations)
  - [Sommaire](#sommaire)
  - [Prérequis](#prérequis)
  - [Extensions VS Code recommandées](#extensions-vs-code-recommandées)
  - [Structure du projet](#structure-du-projet)
  - [Projets](#projets)
    - [1. AfrikDoc](#1-afrikdoc)
    - [2. Dog Walking](#2-dog-walking)
    - [3. Gossip Project](#3-gossip-project)
  - [Comment exécuter avec VS Code](#comment-exécuter-avec-vs-code)
    - [Étape 1 — Ouvrir le dossier dans VS Code](#étape-1--ouvrir-le-dossier-dans-vs-code)
    - [Étape 2 — Ouvrir un terminal intégré VS Code](#étape-2--ouvrir-un-terminal-intégré-vs-code)
    - [Étape 3 — Créer chaque application Rails](#étape-3--créer-chaque-application-rails)
    - [Étape 4 — Commandes utiles en console Rails](#étape-4--commandes-utiles-en-console-rails)
  - [Tester les associations en console](#tester-les-associations-en-console)
    - [AfrikDoc — Relation N-N Doctor ↔ Patient](#afrikdoc--relation-n-n-doctor--patient)
    - [Gossip — class\_name et polymorphisme](#gossip--class_name-et-polymorphisme)
  - [Ressources](#ressources)

---

## Prérequis

Avant de commencer, assurez-vous d'avoir installé les outils suivants :

| Outil | Version recommandée | Vérification |
|-------|---------------------|--------------|
| Ruby | 3.2.2 | `ruby -v` |
| Rails | 7.1.x | `rails -v` |
| Bundler | 2.x | `bundler -v` |
| SQLite3 | 3.x | `sqlite3 --version` |
| Node.js | 18.x+ | `node -v` |
| Git | 2.x+ | `git --version` |

**Installation de Ruby avec rbenv (recommandé) :**
```bash
rbenv install 3.2.2
rbenv global 3.2.2
```

**Installation de Rails :**
```bash
gem install rails -v 7.1.3
```

---

## Extensions VS Code recommandées

Installez ces extensions avant d'ouvrir le projet dans VS Code.  
Raccourci pour ouvrir le panneau d'extensions : `Ctrl+Shift+X`

| Extension | Identifiant | Description |
|-----------|-------------|-------------|
| **Ruby LSP** | `shopify.ruby-lsp` | Autocomplétion, navigation et diagnostics Ruby (Shopify) |
| **Ruby Solargraph** | `castwide.solargraph` | IntelliSense, documentation et refactoring Ruby |
| **Rails** | `bung.vscode-rails` | Snippets Rails, navigation models/views/controllers |
| **Rails DB Schema** | `aki77.rails-db-schema` | Autocomplétion des colonnes depuis le schéma de BDD |
| **SQLite Viewer** | `qwtel.sqlite-viewer` | Visualisation des fichiers `.sqlite3` directement dans VS Code |
| **GitLens** | `eamodio.gitlens` | Historique Git enrichi, blame, comparaisons |
| **endwise** | `kaiwood.endwise` | Fermeture automatique des blocs Ruby (`end`) |
| **Prettier** | `esbenp.prettier-vscode` | Formatage automatique du code |
| **ERD Editor** | `dineug.vuerd-vscode` | Visualisation et édition de schémas de base de données |
| **indent-rainbow** | `oderwat.indent-rainbow` | Colorisation de l'indentation (aide la lisibilité) |

**Installation rapide via le terminal VS Code :**
```bash
code --install-extension shopify.ruby-lsp
code --install-extension castwide.solargraph
code --install-extension bung.vscode-rails
code --install-extension aki77.rails-db-schema
code --install-extension qwtel.sqlite-viewer
code --install-extension eamodio.gitlens
code --install-extension kaiwood.endwise
code --install-extension esbenp.prettier-vscode
```

---

## Structure du projet

```
rails-bdd-associations/
├── README.md                    ← Ce fichier
│
├── 1_afrikdoc/                  ← Application AfrikDoc (concurrent de Doctolib)
│   ├── Gemfile                  ← Dépendances Ruby/Rails
│   ├── app/
│   │   └── models/
│   │       ├── application_record.rb
│   │       ├── city.rb          ← Ville (1-N avec Doctor, Patient, Appointment)
│   │       ├── specialty.rb     ← Spécialité médicale (N-N avec Doctor)
│   │       ├── doctor_specialty.rb ← Table de jointure Doctor ↔ Specialty
│   │       ├── doctor.rb        ← Médecin
│   │       ├── patient.rb       ← Patient
│   │       └── appointment.rb   ← Rendez-vous (table intermédiaire Doctor ↔ Patient)
│   └── db/
│       ├── migrate/             ← 6 fichiers de migration
│       └── seeds.rb             ← Données de test avec Faker
│
├── 2_dog_walking/               ← Application de promenade de chiens
│   ├── Gemfile
│   ├── app/
│   │   └── models/
│   │       ├── application_record.rb
│   │       ├── city.rb          ← Ville (1-N avec Dogsitter, Dog)
│   │       ├── dogsitter.rb     ← Promeneur
│   │       ├── dog.rb           ← Chien
│   │       └── stroll.rb        ← Promenade (table intermédiaire Dogsitter ↔ Dog)
│   └── db/
│       ├── migrate/             ← 4 fichiers de migration
│       └── seeds.rb
│
└── 3_gossip_project/            ← Réseau social Gossip (le plus complexe)
    ├── Gemfile
    ├── app/
    │   └── models/
    │       ├── application_record.rb
    │       ├── city.rb          ← Ville
    │       ├── user.rb          ← Utilisateur (avec class_name pour les MP)
    │       ├── gossip.rb        ← Potin (avec likes polymorphiques)
    │       ├── tag.rb           ← Hashtag
    │       ├── gossip_tag.rb    ← Table de jointure Gossip ↔ Tag
    │       ├── private_message.rb ← Message privé (sender/recipient via class_name)
    │       ├── comment.rb       ← Commentaire
    │       └── like.rb          ← Like (association polymorphique)
    └── db/
        ├── migrate/             ← 8 fichiers de migration
        └── seeds.rb
```

---

## Projets

### 1. AfrikDoc

**Concept :** Plateforme de prise de rendez-vous médicaux (concurrent de Doctolib).

**Modèles et relations :**
```
City ──(1-N)──> Doctor
City ──(1-N)──> Patient
City ──(1-N)──> Appointment
Doctor ──(N-N via Appointment)──> Patient
Doctor ──(N-N via DoctorSpecialty)──> Specialty
```

**Diagramme :**
```
[City] 1──N [Doctor] N──N(via DoctorSpecialty) [Specialty]
         |
         └──N [Patient]
         |
         └──N [Appointment] N──1 [Doctor]
                             N──1 [Patient]
```

---

### 2. Dog Walking

**Concept :** Plateforme de mise en relation entre promeneurs et propriétaires de chiens.

**Modèles et relations :**
```
City ──(1-N)──> Dogsitter
City ──(1-N)──> Dog
Dogsitter ──(N-N via Stroll)──> Dog
```

---

### 3. Gossip Project

**Concept :** Réseau social de potins avec tags, commentaires, likes et messages privés.

**Modèles et relations :**
```
City ──(1-N)──> User ──(1-N)──> Gossip ──(N-N via GossipTag)──> Tag
                 |                  └──(1-N)──> Comment ──(has_many likes)
                 ├──(sent_messages / received_messages via class_name)──> PrivateMessage
                 └──(1-N)──> Like (polymorphique : Gossip ou Comment)
```

**Fonctionnalités avancées :**
- `class_name` : différencier expéditeur et destinataire d'un message privé
- `polymorphic: true` : un like peut appartenir à un Gossip ou un Comment
- `optional: true` : associations optionnelles
- `dependent: :destroy` : suppression en cascade

---

## Comment exécuter avec VS Code

### Étape 1 — Ouvrir le dossier dans VS Code

```bash
# Depuis le terminal, ouvrir le dossier racine
code "D:/ETP4A/Week 5/Jour 4"
```

Ou **Fichier > Ouvrir le dossier** et sélectionnez `Jour 4`.

### Étape 2 — Ouvrir un terminal intégré VS Code

Raccourci : `` Ctrl+` `` (backtick)  
Ou **Terminal > Nouveau terminal**

### Étape 3 — Créer chaque application Rails

> Chaque projet doit être initialisé séparément avec `rails new`.  
> Les fichiers fournis (models, migrations, seeds) remplacent ensuite ceux générés.

```bash
# ── Projet 1 : AfrikDoc ──────────────────────────────────────────────────────
rails new afrikdoc_app --database=sqlite3 --skip-git
cd afrikdoc_app

# Copier les fichiers depuis 1_afrikdoc/ dans les bons dossiers :
# - 1_afrikdoc/app/models/     → app/models/
# - 1_afrikdoc/db/migrate/     → db/migrate/
# - 1_afrikdoc/db/seeds.rb     → db/seeds.rb
# - 1_afrikdoc/Gemfile         → Gemfile (ou fusionner les gems Faker/Byebug)

bundle install           # Installe les dépendances (dont Faker)
rails db:migrate         # Crée les tables en base de données
rails db:seed            # Peuple la base avec les données de test
rails console            # Lance la console interactive pour tester

cd ..

# ── Projet 2 : Dog Walking ───────────────────────────────────────────────────
rails new dog_walking_app --database=sqlite3 --skip-git
cd dog_walking_app
# (même procédure que ci-dessus avec 2_dog_walking/)
bundle install
rails db:migrate
rails db:seed
rails console
cd ..

# ── Projet 3 : Gossip Project ────────────────────────────────────────────────
rails new gossip_app --database=sqlite3 --skip-git
cd gossip_app
# (même procédure que ci-dessus avec 3_gossip_project/)
bundle install
rails db:migrate
rails db:seed
rails console
```

### Étape 4 — Commandes utiles en console Rails

```ruby
# Recharger les models sans redémarrer la console
reload!

# Afficher toutes les erreurs d'un objet
monobjet.errors.messages

# Compter les entrées d'une table
Doctor.count

# Supprimer toutes les entrées et recommencer les seeds
rails db:seed:replant   # Rails 6+
# OU
rails db:reset          # Supprime et recrée la BDD + migrations + seeds
```

---

## Tester les associations en console

### AfrikDoc — Relation N-N Doctor ↔ Patient

```ruby
# Créer et lier des objets
city = City.first
doc  = Doctor.create!(first_name: "Omar", last_name: "Ba", zip_code: "75001", city: city)
pat  = Patient.create!(first_name: "Aïcha", last_name: "Diop", city: city)
appt = Appointment.create!(date: DateTime.now + 7, doctor: doc, patient: pat)

# Vérifier les associations
appt.doctor          # => #<Doctor id:... Omar Ba>
appt.patient         # => #<Patient id:... Aïcha Diop>
doc.patients         # => [#<Patient id:... Aïcha Diop>]
pat.doctors          # => [#<Doctor id:... Omar Ba>]
```

### Gossip — class_name et polymorphisme

```ruby
# Messages privés avec class_name
alice = User.first
bob   = User.second
pm    = PrivateMessage.create!(content: "Psst t'as vu ?", sender: alice, recipient: bob)
alice.sent_messages     # => [pm]
bob.received_messages   # => [pm]

# Likes polymorphiques
gossip  = Gossip.first
comment = Comment.first
Like.create!(user: alice, likeable: gossip)   # Like sur un Gossip
Like.create!(user: alice, likeable: comment)  # Like sur un Comment
alice.likes.map { |l| l.likeable_type }       # => ["Gossip", "Comment"]
```

---

## Ressources

- [Doc Rails — Associations](https://guides.rubyonrails.org/association_basics.html)
- [Faker gem](https://github.com/faker-ruby/faker)
- [ActiveRecord Migrations](https://guides.rubyonrails.org/active_record_migrations.html)
