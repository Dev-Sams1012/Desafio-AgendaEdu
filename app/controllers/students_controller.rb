class StudentsController < ApplicationController
  before_action :require_user, only: :show
  before_action :set_student, only: :show
  before_action :set_teacher, only: :ranking
  before_action :authorize_student_access, only: :show
  # GET /students
  def index
    if current_user&.teacher?
      @students = Student.all
    else
      @students = Student.where(user_id: current_user&.id)
    end

    respond_to do |format|
      format.html

      format.json { render json: @students.map(&:profile_data) }
    end
  end

  # GET /students/x
  def show
    respond_to do |format|
      format.html

      format.json do
        render json: @student.profile_data_with_achievements
      end
    end
  end

  # GET /students/ranking?user_id=x
  def ranking
    if params[:user_id].present?
      # ranking do professor específico
      @students = Student.ranked_by_teacher(@teacher)
      data = @students.map { |s| s.ranking_info(@teacher) }
    else
      # ranking geral
      @students = Student.ranked_overall
      data = @students.map { |s| s.ranking_info }
    end

    respond_to do |format|
      format.html

      format.json { render json: data }
    end
  end

  private

  def set_student
    @student = Student.find_by(id: params[:id])

    if @student
      return
    end

    respond_to do |format|
      format.html do
        redirect_to students_path, alert: "Estudante não encontrado."
      end

      format.json do
        render json: { error: "Estudante não encontrado." }, status: :not_found
      end
    end
  end

  def set_teacher
    if !(params[:user_id].present?)
      return
    end

    @teacher = User.find_by(id: params[:user_id])

    if @teacher&.teacher?
      return
    end

    respond_to do |format|
      format.html do
        redirect_to students_path(user_id: params[:user_id]), alert: "Professor não encontrado."
      end

      format.json do
        render json: { error: "Professor não encontrado." }, status: :not_found
      end
    end
  end

  def authorize_student_access
    if current_user&.teacher?
      return
    end

    if current_user&.responsible? && @student.user_id == current_user.id
      return
    end

    respond_to do |format|
      format.html do
        redirect_to students_path(user_id: params[:user_id]), alert: "Você não tem permissão para acessar este aluno."
      end

      format.json do
        render json: { error: "Você não tem permissão para acessar este aluno." }, status: :forbidden
      end
    end
  end
end
