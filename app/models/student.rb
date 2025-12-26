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

  # método para calcular a soma dos pontos dos achievements do estudante dados por um professor específico
  def total_points_from(teacher)
    achievements.where(teacher: teacher).sum(:points)
  end

  # dados formatados
  def profile_data
    as_json(except: [ :created_at, :updated_at ],
            methods: :total_points)
  end

  def profile_data_with_achievements
    as_json(except: [ :created_at, :updated_at ],
            methods: :total_points,
            include: { achievements: { except: [ :created_at, :updated_at, :student_id ] } })
  end

  def ranking_info(teacher = nil)
  {
    id: id,
    name: name,
    points: teacher ? total_points_from(teacher) : total_points
  }
  end

  # métodos de classe para ranqueamento dos estudantes de um professor específico ou geral
  def self.ranked_by_teacher(teacher)
    includes(:achievements)
      .select { |s| s.achievements.where(teacher: teacher).any? }
      .sort_by { |s| s.total_points_from(teacher) }
      .reverse
  end

  def self.ranked_overall
    includes(:achievements)
      .select { |s| s.achievements.any? }
      .sort_by { |s| s.total_points }
      .reverse
  end
end
