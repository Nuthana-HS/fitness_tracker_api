# Fitness Tracker API

A RESTful API built using Ruby on Rails that allows users to track workouts and exercises.  
This project uses JWT authentication for secure access and PostgreSQL as the database.

---

## Tech Stack

- Ruby on Rails (API mode)
- PostgreSQL
- JWT Authentication
- Postman (API testing)
- Git & GitHub (SSH)

---

## Features

- User Registration and Login
- Secure Authentication using JWT
- Create, View, Update, and Delete Workouts
- Create and View Exercises
- Assign Exercises to Workouts
- has_many :through relationship implementation

---

## Database Models

User  
- has_many :workouts  

Workout  
- belongs_to :user  
- has_many :workout_exercises  
- has_many :exercises, through: :workout_exercises  

Exercise  
- has_many :workout_exercises  
- has_many :workouts, through: :workout_exercises  

WorkoutExercise  
- belongs_to :workout  
- belongs_to :exercise  

---

## API Endpoints

Authentication  
- POST /register  
- POST /login  

Workouts  
- GET /workouts  
- POST /workouts  
- PUT /workouts/:id  
- DELETE /workouts/:id  

Exercises  
- GET /exercises  
- POST /exercises  

WorkoutExercises  
- POST /workout_exercises  

## How to Run the Project
 Clone the repository:

git clone git@github.com:Nuthana-HS/fitness_tracker_api.git-


1)Go to project folder:

cd fitness_tracker_api

2)Install dependencies:
 bundle install

3)Create and migrate database:
 rails db:create
 rails db:migrate

4)Start server:
 rails s

5)Server runs at:
 
---

## Author

Nuthana HS  
GitHub: https://github.com/Nuthana-HS



---

## Author

Nuthana HS  
GitHub: https://github.com/Nuthana-HS




