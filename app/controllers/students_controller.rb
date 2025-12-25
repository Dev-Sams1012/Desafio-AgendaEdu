class StudentsController < ApplicationController
  def index
    @students = Student.all
    render json: @students.as_json(methods: :total_points)
  end

  def show
    @student = Student.find(params[:id])
    render json: @student.as_json(methods: :total_points, include: :achievements)
  end
end
