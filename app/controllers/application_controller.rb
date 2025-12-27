class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user

  def current_user
    if @current_user
      @current_user
    else
      if params[:user_id]
        @current_user = User.find_by(id: params[:user_id])
      end
    end
  end

  def authentic?
    current_user && (current_user.responsible? || current_user.teacher?)
  end
end
