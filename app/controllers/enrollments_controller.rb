class EnrollmentsController < ApplicationController
  before_action :set_enrollment, only: %i[ show edit update destroy ]

  def index
    @enrollments = Current.user.enrollments.includes(:course)
    @courses = Course.all
  end

  def show
  end

  def new
    @enrollment = Enrollment.new
    @courses = Course.all
  end

  def edit
    @courses = Course.all
  end

  def create
    @enrollment = Enrollment.new(enrollment_params)
    @enrollment.user = Current.user

    if @enrollment.save
      redirect_to @enrollment.course, notice: "You are now enrolled."
    else
      @courses = Course.all
      render :new, status: :unprocessable_entity
    end
  end

  def update
    respond_to do |format|
      if @enrollment.update(enrollment_params)
        format.html { redirect_to @enrollment, notice: "Enrollment was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @enrollment }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @enrollment.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @enrollment.destroy!

    respond_to do |format|
      format.html { redirect_to enrollments_path, notice: "Enrollment was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_enrollment
    @enrollment = Current.user.enrollments.find(params.expect(:id))
  end

  def enrollment_params
    params.expect(enrollment: [ :course_id ])
  end
end
