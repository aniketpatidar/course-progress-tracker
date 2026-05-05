class Lesson < ApplicationRecord
  belongs_to :course
  has_many :lesson_completions, dependent: :destroy

  validates :title, presence: true
  validates :position, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  default_scope { order(:position, :created_at) }
end
