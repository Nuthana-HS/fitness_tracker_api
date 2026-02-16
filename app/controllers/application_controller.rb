class ApplicationController < ActionController::API

  SECRET_KEY = Rails.application.secret_key_base

  def encode_token(payload)
    JWT.encode(payload, SECRET_KEY)
  end

  def auth_header
    request.headers['Authorization']
  end

  def decoded_token
    if auth_header
      token = auth_header.split(" ")[1]
      JWT.decode(token, SECRET_KEY)
    end
  end

  def current_user
    if decoded_token
      user_id = decoded_token[0]["user_id"]
      User.find(user_id)
    end
  end

  def authorize
    render json: { message: "Please login" }, status: :unauthorized unless current_user
  end

end


