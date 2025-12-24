class Achievement < ApplicationRecord
  belongs_to :student
  belongs_to :teacher, class_name: "User", foreign_key: "teacher_id" # referência ao usuário que é professor

  # validações dos atributos do achievement
  validates :name, presence: true
  validates :teacher, presence: true
  validates :message, presence: true
  validates :points, presence: true, numericality: { only_integer: true, greater_than: 0 } # validação de domínio matemático.
end
