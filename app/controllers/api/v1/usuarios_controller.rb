
class Api::V1::UsuariosController < ApplicationController

  def create
    @usuario = Usuario.new(usuario_params)

    if @usuario.save
      render json: {
        mensaje: "Usuario registrado correctamente",
        usuario: @usuario.as_json(only: [:id, :nombre, :correo])
      }, status: :created
    else
      render json: {
        errores: @usuario.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def usuario_params
    params.require(:usuario).permit(
      :nombre,
      :correo,
      :password,
      :password_confirmation
    )
  end

end
