class UsersController < ApplicationController
  def show
    @user = User.where(params[:id]).first
  end
end
