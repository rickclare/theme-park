class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  # https://guides.rubyonrails.org/active_record_encryption.html#deterministic-and-non-deterministic-encryption
  encrypts :email_address, deterministic: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
