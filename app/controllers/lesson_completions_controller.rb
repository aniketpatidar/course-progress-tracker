class LessonCompletionsController < ApplicationController
  before_action :set_course
  before_action :set_lesson

  def create
    enrollment = Current.user.enrollments.find_by(course: @course)
    return redirect_to @course, alert: "You must be enrolled to track progress." unless enrollment

    LessonCompletion.find_or_create_by(user: Current.user, lesson: @lesson)
    redirect_to course_lesson_path(@course, @lesson)
  end

  def destroy
    enrollment = Current.user.enrollments.find_by(course: @course)
    return redirect_to @course, alert: "You must be enrolled to track progress." unless enrollment

    LessonCompletion.find_by(user: Current.user, lesson: @lesson)&.destroy
    redirect_to course_lesson_path(@course, @lesson)
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_lesson
    @lesson = @course.lessons.find(params[:lesson_id])
  end
end
