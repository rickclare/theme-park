class RegistrationsController < ApplicationController
  allow_unauthenticated_access only: %i[new create]

  content_security_policy false, only: [:new]

  def new
    @form = Form.new
  end

  def create
    @form = Form.new(user_params)
    @form.validate

    if User.exists?(email_address: @form.email_address&.strip)
      @form.errors.add(:email_address, "already exists")
      render :new, status: :unprocessable_entity
      return
    end

    if @form.valid?
      user = User.create!(email_address: @form.email_address, password: "Password123!")
      start_new_session_for(user)

      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  class Form
    include ActiveModel::Model

    attr_accessor :email_address, :password

    validates :email_address, presence: true
    # validates :password, presence: true

    validates_format_of :email_address, with: /\A[^@\s]+@[^@\s]+\.[^@\s]+\z/,
      message: "must be valid email address", allow_blank: true

    def initialize(attributes = {})
      attributes.each { |name, value| send("#{name}=", value) }
    end
  end

  def user_params
    params.require(:registration).permit(:email_address, :password)
  end
end
