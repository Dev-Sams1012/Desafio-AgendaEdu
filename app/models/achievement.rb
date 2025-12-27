class Achievement < ApplicationRecord
  belongs_to :student
  belongs_to :teacher, class_name: "User", foreign_key: "teacher_id" # referência ao usuário que é professor

  # validações dos atributos do achievement
  validates :name, :teacher, :message, presence: true
  validates :points, presence: true, numericality: { only_integer: true, greater_than: 0 } # validação de domínio matemático.

  validate :user_must_be_teacher
  validate :student_must_exist

  def mark_as_seen!
    update(seen: true)
  end

  private
  def user_must_be_teacher
    if !(teacher&.teacher?)
      errors.add(:teacher, "Professor não encontrado ou usuário sem permissão.")
    end
  end

  def student_must_exist
    if !(student)
      errors.add(:student, "Estudante não encontrado.")
    end
  end
end
