class User < ApplicationRecord
  has_many :students, dependent: :destroy
  has_many :given_achievements, class_name: "Achievement", foreign_key: "teacher_id", dependent: :destroy # referência ao achievement que é dado pelo professor

  # "função" do usuário
  enum :role, { responsible: 0, teacher: 1 }

  # validações dos atributos do usuário
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true # garante que o email seja único ( login )
  validates :role, presence: true

  def teacher?
    role == "teacher"
  end
  def responsible?
    role == "responsible"
  end
end
