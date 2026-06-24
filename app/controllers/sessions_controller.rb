class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(name: params[:name])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      flash[:success] = "successfully logged in"
      redirect_to user_path(user)
    else
      flash[:error] = "error: invalid name or password"
      redirect_to new_session_path
    end
  end

  def destroy
    session[:user_id] = nil
    flash[:success] = "successfully logged out"
    redirect_to root_path
  end
end
