class SessionsController < ApplicationController
  def create
    auth = request.env["omniauth.auth"]
    user = User.find_or_initialize_by(uid: auth.uid)
    user.update!(
      email: auth.info.email,
      name: [auth.info.first_name, auth.info.last_name].compact.join(" "),
      slack_id: auth.info.slack_id
    )
    session[:user_id] = user.id
    redirect_to root_path
  end

  def destroy
    reset_session
    redirect_to root_path
  end
end