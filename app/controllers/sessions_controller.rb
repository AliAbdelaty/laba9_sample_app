class SessionsController < ApplicationController

  def new
  end

  # Listing 9.24 ("remember me" checkbox), with @user from exercise 9.3.1 (Listing 9.29)
  def create
    @user = User.find_by(email: params[:session][:email].downcase)
    if @user && @user.authenticate(params[:session][:password])
      reset_session
      params[:session][:remember_me] == '1' ? remember(@user) : forget(@user)
      log_in @user
      redirect_to @user
    else
      flash.now[:danger] = 'Invalid email/password combination'
      render 'new', status: :unprocessable_entity
    end
  end

  # Listing 9.17 (log out only if logged in)
  def destroy
    log_out if logged_in?
    redirect_to root_url, status: :see_other
  end
end
