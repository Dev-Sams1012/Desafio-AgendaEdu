class AchievementsController < ApplicationController
  before_action :set_achievement, only: [ :destroy, :update ]

  # POST /achievements
  def create
    @achievement = Achievement.new(achievement_params)

    if @achievement.save
        render json: @achievement, status: :created
    else
        render json: { errors: @achievement.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /achievements/x
  def destroy
      @achievement.destroy
      render json: { message: "Conquista removida e pontos recalculados." }, status: :ok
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
