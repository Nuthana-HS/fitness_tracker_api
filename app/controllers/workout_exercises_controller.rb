class WorkoutExercisesController < ApplicationController

  before_action :authorize

  def index
    workout_exercises = WorkoutExercise.all
    render json: workout_exercises
  end

  def create
    workout_exercise = WorkoutExercise.create(workout_exercise_params)
    render json: workout_exercise
  end

  def show
    workout_exercise = WorkoutExercise.find(params[:id])
    render json: workout_exercise
  end

  def update
    workout_exercise = WorkoutExercise.find(params[:id])
    workout_exercise.update(workout_exercise_params)
    render json: workout_exercise
  end

  def destroy
    workout_exercise = WorkoutExercise.find(params[:id])
    workout_exercise.destroy
    render json: { message: "Deleted successfully" }
  end

  private

  def workout_exercise_params
    params.permit(:workout_id, :exercise_id, :sets, :reps)
  end

end

