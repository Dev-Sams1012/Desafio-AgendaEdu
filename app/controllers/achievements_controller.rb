class AchievementsController < ApplicationController
  def create
    teacher = User.find_by(id: achievement_params[:teacher_id])
    student = Student.find_by(id: achievement_params[:student_id])

    if !(teacher&.teacher?)
      return render json: { error: "Professor não encontrado ou usuário sem permissão." }, status: :not_found
    end

    if !student
      return render json: { error: "Estudante não encontrado." }, status: :not_found
    end

    @achievement = Achievement.new(achievement_params)

    if @achievement.save
        render json: @achievement, status: :created
    else
        render json: { errors: @achievement.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @achievement = Achievement.find_by(id: params[:id])

    if @achievement
      @achievement.destroy
      render json: { message: "Conquista removida e pontos recalculados." }, status: :ok
    else
      render json: { error: "Conquista não encontrada." }, status: :not_found
    end
  end

  def update
    @achievement = Achievement.find_by(id: params[:id])

    if @achievement
      if @achievement.update(achievement_params)
        render json: @achievement, status: :ok
      else
        render json: { errors: @achievement.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: "Conquista não encontrada." }, status: :not_found
    end
  end

  private

  def achievement_params
    params.require(:achievement).permit(:name, :points, :message, :student_id, :teacher_id)
  end
end
