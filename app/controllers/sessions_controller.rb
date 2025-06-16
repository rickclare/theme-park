class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]

  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_session_url, alert: "Try again later."
  }

  def new
    @email_address = params[:email_address] || params[:email]

    if Rails.env.development? && @email_address.blank?
      @email_address = "jane@example.com"
      @password = "Password123!"
    end
  end

  def create
    if user = User.authenticate_by(session_params)
      start_new_session_for user
      redirect_to after_authentication_url, notice: "Logged in successfully"
    else
      @email_address = params[:email_address]
      flash.now[:alert] = "Try another email address or password"

      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_path, notice: "Logged out successfully"
  end

  private

  def session_params
    params.slice(:email_address, :password).permit!
  end
end
