class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course

  def progress_percentage
    total = course.lessons.count
    return 0 if total.zero?
    completed = LessonCompletion.where(user_id: user_id, lesson_id: course.lessons).count
    (completed.to_f / total * 100).round
  end

  def completed_lessons_count
    LessonCompletion.where(user_id: user_id, lesson_id: course.lessons).count
  end
end
