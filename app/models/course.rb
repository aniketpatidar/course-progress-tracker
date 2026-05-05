class Course < ApplicationRecord
  has_one_attached :image
  has_rich_text :curriculum
  has_many :lessons, dependent: :destroy
  has_many :enrollments, dependent: :destroy
  has_many :users, through: :enrollments
end
