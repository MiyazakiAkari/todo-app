class ApplicationController < ActionController::Base
  before_action :authenticate_user!, unless: :devise_controller?
  protected

  def after_sign_in_path_for(resource)
    todos_path
  end

  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end
end
