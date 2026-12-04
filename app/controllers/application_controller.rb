
class ApplicationController < ActionController::API

  attr_reader :current_user

  private

  def authenticate_user!
    authorization = request.headers["Authorization"]

    unless authorization.present? && authorization.match?(/\ABearer\s+\S+\z/i)
      return render json: {
        error: "No se proporcionó un token de autenticación"
      }, status: :unauthorized
    end

    token = authorization.split(" ", 2).last

    decoded_token = JWT.decode(
      token,
      Rails.application.secret_key_base,
      true,
      { algorithm: "HS256" }
    )

    user_id = decoded_token.first["sub"]

    @current_user = Usuario.find(user_id)

  rescue JWT::ExpiredSignature
    render json: { error: "El token ha expirado" }, status: :unauthorized

  rescue JWT::DecodeError, ActiveRecord::RecordNotFound
    render json: { error: "Token inválido" }, status: :unauthorized
  end

end
