class StudentsController < ApplicationController
  before_action :set_student, only: :show
  before_action :set_teacher, only: :ranking
  # GET /students
  def index
    @students = Student.all
    render json: @students.map { |s| s.profile_data }

    # apenas para mostrar que por padrão, o :seen é false
    # render json: @students.map { |s| s.profile_data_with_achievements }
  end

  # GET /students/x
  def show
      # o responsável visualizou as conquistas, então marca todas como vistas
      @student.achievements.update_all(seen: true)
      render json: @student.profile_data_with_achievements
  end

  # GET /students/ranking?teacher_id=x
  def ranking
    if params[:teacher_id].present?
      # ranking do professor específico
      @students = Student.ranked_by_teacher(@teacher)
      render json: @students.map { |s| s.ranking_info(@teacher) }
    else
      # ranking geral
      @students = Student.ranked_overall
      render json: @students.map { |s| s.ranking_info }
    end
  end

  private

  def set_student
    @student = Student.find_by(id: params[:id])

    if !(@student)
      render json: { error: "Estudante não encontrado." }, status: :not_found and return
    end
  end

  def set_teacher
    if params[:teacher_id].present?
      @teacher = User.find_by(id: params[:teacher_id])

      if !(@teacher&.teacher?)
        render json: { error: "Professor não encontrado ou usuário sem permissão." }, status: :not_found and return
      end
    end
  end
end
