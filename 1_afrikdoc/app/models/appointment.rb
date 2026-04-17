# Model représentant un rendez-vous médical : table intermédiaire de la relation N-N Doctor ↔ Patient
# C'est l'objet central d'AfrikDoc ; il lie un médecin et un patient à une date et un lieu
class Appointment < ApplicationRecord
  # Un rendez-vous est associé à un seul médecin (clé étrangère : doctor_id)
  belongs_to :doctor

  # Un rendez-vous est associé à un seul patient (clé étrangère : patient_id)
  belongs_to :patient

  # Un rendez-vous peut se dérouler dans une ville (optionnel : le cabinet peut varier)
  belongs_to :city, optional: true
end
