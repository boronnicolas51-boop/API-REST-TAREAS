class Usuario < ApplicationRecord
  has_secure_password

  has_many :tareas, dependent: :destroy

  validates :nombre, presence: true
  validates :correo, presence: true, uniqueness: true
end