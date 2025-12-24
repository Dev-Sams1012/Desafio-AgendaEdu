class Student < ApplicationRecord
  belongs_to :user
  has_many :achievements, dependent: :destroy

  # validações dos atributos do estudante
  validates :name, presence: true
  validates :registration_number, presence: true, uniqueness: true # garante que o número de matrícula seja único

  # método para calcular a soma dos pontos dos achievements do estudante
  def total_points
    achievements.sum(:points)
  end
end
