class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :authenticate_user!
  include Pundit::Authorization

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  # We can ignore this manual redirecting, as we have enforcing     before_action :authenticate_user! if the user is not authenticated it will redirect user to sign_in path
  def after_sign_out_path_for(_resource_or_scope)
    new_user_session_path
  end

  private

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    flash[:warning] = "You are not authorized to perform this action."

    redirect_to(request.referrer || root_path)
  end
end
