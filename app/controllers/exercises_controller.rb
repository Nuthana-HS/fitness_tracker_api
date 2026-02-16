class ExercisesController < ApplicationController

  before_action :authorize

  def index
    exercises = Exercise.all
    render json: exercises
  end

  def create
    exercise = Exercise.create(exercise_params)
    render json: exercise
  end

  def show
    exercise = Exercise.find(params[:id])
    render json: exercise
  end

  def update
    exercise = Exercise.find(params[:id])
    exercise.update(exercise_params)
    render json: exercise
  end

  def destroy
    exercise = Exercise.find(params[:id])
    exercise.destroy
    render json: { message: "Exercise deleted" }
  end

  private

  def exercise_params
    params.permit(:name)
  end

end

