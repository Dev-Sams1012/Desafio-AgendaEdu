class AchievementsController < ApplicationController
  before_action :set_achievement, only: [ :destroy, :update ]

  def new
    @student = Student.find_by(id: params[:student_id])
    @achievement = @student.achievements.build
  end

  # POST /achievements
  def create
    @achievement = Achievement.new(achievement_params)

    if current_user
      @achievement.teacher_id = current_user.id

      if @achievement.save
        redirect_to student_path(@achievement.student, user_id: current_user.id), notice: "Criado!"
      else
          erro = @achievement.errors.full_messages.join(", ")
    redirect_to student_path(@achievement.student, user_id: current_user.id), alert: "Erro: #{erro}"
      end
    else
        redirect_to students_path, alert: "Usuário não identificado."
    end
  end

  # DELETE /achievements/x
  def destroy
    @student = @achievement.student
    @achievement.destroy
    redirect_to student_path(@student, user_id: params[:user_id]), notice: "Conquista removida!"
  end

  # PATCH(PUT) /achievements/x
  def update
    if @achievement.update(achievement_params)
      render json: @achievement, status: :ok
    else
      render json: { errors: @achievement.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_achievement
    @achievement = Achievement.find_by(id: params[:id])

    if !(@achievement)
      render json: { error: "Conquista não encontrada." }, status: :not_found and return
    end
  end

  def achievement_params
    params.require(:achievement).permit(:name, :points, :message, :student_id, :teacher_id)
  end
end
