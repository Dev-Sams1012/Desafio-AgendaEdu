class StudentsController < ApplicationController
  before_action :set_student, only: :show
  before_action :set_teacher, only: :ranking
  # GET /students
  def index
    if current_user&.teacher?
      @students = Student.all
    else
      @students = Student.where(user_id: current_user&.id)
    end
  end

  # GET /students/x
  def show
    if !(authentic?)
      redirect_to students_path, alert: "Acesso negado. Identifique-se primeiro." and return
    end
  end

  # GET /students/ranking?user_id=x
  def ranking
    if params[:user_id].present?
      # ranking do professor específico
      @students = Student.ranked_by_teacher(@teacher)
    else
      # ranking geral
      @students = Student.ranked_overall
    end
  end

  private

  def set_student
    @student = Student.find_by(id: params[:id])

    if !(@student)
      redirect_to students_path, alert: "Estudante não encontrado." and return
    end
  end

  def set_teacher
    if params[:user_id].present?
      user = User.find_by(id: params[:user_id])
      if user&.teacher?
        @teacher = user
      end
    end
  end
end
