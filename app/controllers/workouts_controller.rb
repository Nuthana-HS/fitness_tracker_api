class WorkoutsController < ApplicationController

  before_action :authorize

  def index
    workouts = current_user.workouts
    render json: workouts
  end

  def create
    workout = current_user.workouts.create(workout_params)
    render json: workout
  end

  def show
    workout = Workout.find(params[:id])
    render json: workout
  end

  def update
    workout = Workout.find(params[:id])
    workout.update(workout_params)
    render json: workout
  end

  def destroy
    workout = Workout.find(params[:id])
    workout.destroy
    render json: { message: "Workout deleted" }
  end

  private

  def workout_params
    params.permit(:name, :date)
  end

end
