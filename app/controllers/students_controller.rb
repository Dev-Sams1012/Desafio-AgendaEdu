class StudentsController < ApplicationController
  # GET /students
  def index
    @students = Student.all
    render json: @students.as_json(except: [ :created_at, :updated_at ],
                                   methods: :total_points)

    # apenas para mostrar que por padrão, o :seen é false
    ""'render json: @students.as_json(except: [ :created_at, :updated_at ],
                                      methods: :total_points,
                                      include: { achievements: { except: [ :created_at, :updated_at, :student_id ] } })'""
  end

  # GET /students/x
  def show
    @student = Student.find_by(id: params[:id])

    if @student
      # o responsável visualizou as conquistas, então marca todas como vistas
      @student.achievements.update_all(seen: true)
      render json: @student.as_json(except: [ :created_at, :updated_at ],
                                    methods: :total_points,
                                    include: { achievements: { except: [ :created_at, :updated_at, :student_id ] } })
    else
      render json: { error: "Estudante não encontrado." }, status: :not_found
    end
  end

  # GET /students/ranking?teacher_id=x
  def ranking
    if params[:teacher_id].present?
      teacher = User.find_by(id: params[:teacher_id])

      if teacher&.teacher?
        # ranking do professor específico
        @students = Student.includes(:achievements)
                           .select { |s| s.achievements.where(teacher: teacher).any? }
                           .sort_by { |s| s.achievements.where(teacher: teacher).sum(:points) }
                           .reverse

        ranking_json = @students.map do |s|
          {
            id: s.id,
            name: s.name,
            points: s.achievements.where(teacher: teacher).sum(:points)
          }
        end
      else
        return render json: { error: "Professor não encontrado ou usuário sem permissão." }, status: :not_found
      end

    else
      # ranking geral
      @students = Student.includes(:achievements)
                         .select { |s| s.achievements.any? }
                         .sort_by { |s| s.achievements.sum(:points) }
                         .reverse

      ranking_json = @students.map do |s|
        {
          id: s.id,
          name: s.name,
          points: s.achievements.sum(:points)
        }
      end
    end

    render json: ranking_json
  end
end
