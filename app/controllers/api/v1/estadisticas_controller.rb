
class Api::V1::EstadisticasController < ApplicationController

  before_action :authenticate_user!

  def index
    tareas = current_user.tareas

    render json: {
      total_tareas: tareas.count,

      pendientes: tareas.where(estado: "pendiente").count,

      en_progreso: tareas.where(estado: "en_progreso").count,

      completadas: tareas.where(estado: "completada").count,

      prioridad_baja: tareas.where(prioridad: "baja").count,

      prioridad_media: tareas.where(prioridad: "media").count,

      prioridad_alta: tareas.where(prioridad: "alta").count
    }, status: :ok
  end

end
