class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :set_current_user

  helper_method :current_user

  def current_user
    @current_user
  end

  private

  def set_current_user
    if params[:user_id].present?
      @current_user = User.find_by(id: params[:user_id])
    end
  end

  def require_user
    if current_user
      return
    end

    respond_to do |format|
      format.html do
        redirect_to students_path, alert: "Você precisa se identificar."
      end

      format.json do
        render json: { error: "Usuário não autenticado" }, status: :unauthorized
      end
    end
  end
end
