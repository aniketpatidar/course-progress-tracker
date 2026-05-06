class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :enrollments, dependent: :destroy
  has_many :courses, through: :enrollments
  has_many :lesson_completions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
