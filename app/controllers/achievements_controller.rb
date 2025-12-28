class AchievementsController < ApplicationController
  before_action :require_user
  before_action :set_achievement, only: [ :destroy, :edit, :update, :mark_as_seen ]
  before_action :set_student, only: [ :new, :create ]
  before_action :set_teacher, only: [ :new, :create, :edit, :update, :destroy ]
  before_action :authorize_achievement_owner, only: [ :destroy, :edit, :update ]
  before_action :authorize_mark_as_seen, only: :mark_as_seen

  def new
    @achievement = @student.achievements.build
  end

  # POST /achievements
  def create
    @achievement = @student.achievements.build(achievement_params)

    @achievement.teacher_id = current_user.id

    respond_to do |format|
      if @achievement.save
        format.html { redirect_to student_path(@student, user_id: current_user.id), notice: "Criado com sucesso." }
        format.json { render json: @achievement, status: :created }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @achievement.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /achievements/x
  def destroy
    @student = @achievement.student
    @achievement.destroy
    respond_to do |format|
      format.html { redirect_to student_path(@student, user_id: params[:user_id]), notice: "Conquista removida." }
      format.json { head :no_content }
    end
  end

  def edit
    @student = @achievement.student
  end

  # PATCH(PUT) /achievements/x
  def update
    params_with_reset = achievement_params.merge(seen: false)

    respond_to do |format|
      if @achievement.update(params_with_reset)
        format.html { redirect_to student_path(@achievement.student, user_id: params[:user_id]), notice: "Conquista atualizada." }
        format.json { render json: @achievement, status: :ok }
      else
        @student = @achievement.student
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @achievement.errors, status: :unprocessable_entity }
      end
    end
  end

  def mark_as_seen
    @achievement.mark_as_seen!

    respond_to do |format|
      format.html { redirect_to student_path(@achievement.student, user_id: params[:user_id]), notice: "Conquista marcada como vista." }
      format.json { render json: @achievement, status: :ok }
    end
  end

  private

  def set_achievement
    @achievement = Achievement.find_by(id: params[:id])

    if @achievement
      return
    end

    respond_to do |format|
      format.html { redirect_to students_path, alert: "Conquista não encontrada." }
      format.json { render json: { error: "Conquista não encontrada" }, status: :not_found }
    end
  end

  def set_student
    student_id = params[:student_id] || params.dig(:achievement, :student_id)

    @student = Student.find_by(id: student_id)

    if @student
      return
    end

    respond_to do |format|
      format.html { redirect_to students_path, alert: "Estudante não encontrado ou inválido." }
      format.json { render json: { error: "Estudante não encontrado ou inválido" }, status: :not_found }
    end
  end

  def set_teacher
    if current_user.teacher?
      return
    end

    respond_to do |format|
      format.html { redirect_to students_path, alert: "Acesso permitido apenas para professores." }
      format.json { render json: { error: "Acesso permitido apenas para professores." }, status: :forbidden }
    end
  end

  def authorize_achievement_owner
    if current_user.teacher? && @achievement.teacher_id == current_user.id
      return
    end

    respond_to do |format|
      format.html do
        redirect_to student_path(@achievement.student, user_id: params[:user_id]), alert: "Você não tem permissão para alterar esta conquista."
      end

      format.json do
        render json: { error: "Você não tem permissão para alterar esta conquista." }, status: :forbidden
      end
    end
  end

  def authorize_mark_as_seen
    if current_user == @achievement.student.user
      return
    end

    respond_to do |format|
      format.html do
        redirect_to student_path(@achievement.student, user_id: params[:user_id]), alert: "Sem permissão."
      end
      format.json { render json: { error: "Sem permissão" }, status: :forbidden }
    end
  end

  def achievement_params
    params.require(:achievement).permit(:name, :points, :message, :student_id)
  end
end
