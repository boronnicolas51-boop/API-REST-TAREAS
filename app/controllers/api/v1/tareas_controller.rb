
class Api::V1::TareasController < ApplicationController

  before_action :authenticate_user!
  before_action :set_tarea, only: [:show, :update, :destroy]

  # GET: listar tareas propias
  def index
    @tareas = current_user.tareas

    # Filtrar por estado
    if params[:estado].present?
      @tareas = @tareas.where(estado: params[:estado])
    end

    # Filtrar por prioridad
    if params[:prioridad].present?
      @tareas = @tareas.where(prioridad: params[:prioridad])
    end

    # Filtrar por fecha inicial
    if params[:fecha_desde].present?
      @tareas = @tareas.where("fecha_limite >= ?", params[:fecha_desde])
    end

    # Filtrar por fecha final
    if params[:fecha_hasta].present?
      @tareas = @tareas.where("fecha_limite <= ?", params[:fecha_hasta])
    end

    # Ordenar por fecha de creación
    @tareas = @tareas.order(created_at: :desc)

    # Paginación
    pagina = [params.fetch(:page, 1).to_i, 1].max
    por_pagina = params.fetch(:per_page, 10).to_i.clamp(1, 100)

    total = @tareas.count
    total_paginas = (total.to_f / por_pagina).ceil

    @tareas = @tareas.offset((pagina - 1) * por_pagina).limit(por_pagina)

    render json: {
      tareas: @tareas,
      paginacion: {
        pagina_actual: pagina,
        por_pagina: por_pagina,
        total_tareas: total,
        total_paginas: total_paginas
      }
    }, status: :ok
  end

  # GET: consultar una tarea propia
  def show
    render json: @tarea, status: :ok
  end

  # POST: crear tarea propia
  def create
    @tarea = current_user.tareas.new(tarea_params)

    if @tarea.save
      render json: @tarea, status: :created
    else
      render json: {
        errores: @tarea.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # PUT: actualizar tarea propia
  def update
    if @tarea.update(tarea_params)
      render json: @tarea, status: :ok
    else
      render json: {
        errores: @tarea.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # DELETE: eliminar tarea propia
  def destroy
    @tarea.destroy

    render json: {
      mensaje: "Tarea eliminada correctamente"
    }, status: :ok
  end

  private

  def set_tarea
    @tarea = current_user.tareas.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: {
      error: "Tarea no encontrada"
    }, status: :not_found
  end

  def tarea_params
    params.require(:tarea).permit(
      :titulo,
      :descripcion,
      :estado,
      :prioridad,
      :fecha_limite
    )
  end

end
