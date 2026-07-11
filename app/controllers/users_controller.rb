class UsersController < ApplicationController
  before_action :authenticate_user, except: [:new, :create]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      flash[:success] = "successfully signed up"
      redirect_to user_path(@user)
    else
      flash.now[:error] = "error"
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @book = Book.new
    @users = User.all
  end

  def show
    @user = User.find(params[:id])
    @book = Book.new
    @books = @user.books
  end

  def edit
    @user = User.find(params[:id])
    redirect_to user_path(current_user) if @user != current_user
  end

  def update
  @user = User.find(params[:id])

  if @user != current_user
    redirect_to user_path(current_user)
    return
  end

  if @user.update(user_params)
    flash[:success] = "successfully updated"
    redirect_to user_path(@user)
  else
    flash.now[:error] = "error"
    render :edit, status: :unprocessable_entity
  end
end
  private

  def user_params
    params.require(:user).permit(:name, :email_address, :password, :password_confirmation, :introduction, :profile_image)
  end

  def followings
  @user = User.find(params[:id])
  @users = @user.followings
  @book = Book.new
end

def followers
  @user = User.find(params[:id])
  @users = @user.followers
  @book = Book.new
end
end