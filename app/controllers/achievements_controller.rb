class AchievementsController < ApplicationController
  before_action :set_achievement, only: [ :destroy, :edit, :update, :mark_as_seen ]
  before_action :authorize_teacher, only: [ :new, :create, :destroy, :edit, :update ]

  def new
    @student = Student.find_by(id: params[:student_id])
    @achievement = @student.achievements.build
  end

  # POST /achievements
  def create
    @achievement = Achievement.new(achievement_params)

    @achievement.teacher_id = current_user.id

    if @achievement.save
      redirect_to student_path(@achievement.student, user_id: current_user.id), notice: "Criado com sucesso."
    else
      @student = @achievement.student
      render :new, status: :unprocessable_entity
    end
  end

  # DELETE /achievements/x
  def destroy
    @student = @achievement.student
    @achievement.destroy
    redirect_to student_path(@student, user_id: params[:user_id]), notice: "Conquista removida."
  end

  def edit
    @student = @achievement.student
  end

  # PATCH(PUT) /achievements/x
  def update
    params_with_reset = achievement_params.merge(seen: false)

    if @achievement.update(params_with_reset)
      redirect_to student_path(@achievement.student, user_id: params[:user_id]), notice: "Conquista atualizada."
    else
      @student = @achievement.student
      render :edit, status: :unprocessable_entity
    end
  end

  def mark_as_seen
    @achievement.mark_as_seen!
    redirect_to student_path(@achievement.student, user_id: params[:user_id]), notice: "Conquista marcada como vista."
  end

  private

  def set_achievement
    @achievement = Achievement.find_by(id: params[:id])

    if !(@achievement)
      redirect_to students_path(user_id: params[:user_id]), alert: "Conquista não encontrada." and return
    end
  end

  def authorize_teacher
    if !(current_user&.teacher?)
      redirect_to students_path(user_id: params[:user_id]), alert: "Usuário não identificado." and return
    end

    if @achievement && @achievement.teacher_id != current_user.id
      redirect_to students_path(user_id: params[:user_id]), alert: "Acesso negado: esta conquista não é sua." and return
    end
  end

  def achievement_params
    params.require(:achievement).permit(:name, :points, :message, :student_id, :teacher_id)
  end
end
