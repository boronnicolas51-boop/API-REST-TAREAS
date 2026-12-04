
class Api::V1::SesionesController < ApplicationController

  def create
    usuario = Usuario.find_by(correo: params[:correo])

    if usuario && usuario.authenticate(params[:password])

      token = JWT.encode(
        {
          sub: usuario.id,
          exp: 24.hours.from_now.to_i
        },
        Rails.application.secret_key_base,
        "HS256"
      )

      render json: {
        mensaje: "Inicio de sesión correcto",
        token: token,
        expira_en: 24.hours.from_now,
        usuario: usuario.as_json(only: [:id, :nombre, :correo])
      }, status: :ok

    else
      render json: {
        error: "Correo o contraseña incorrectos"
      }, status: :unauthorized
    end
  end

  def perfil
    authenticate_user!

    return if performed?

    render json: {
      usuario: current_user.as_json(only: [:id, :nombre, :correo])
    }, status: :ok
  end

end
