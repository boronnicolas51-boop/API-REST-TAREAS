const API_URL = "/api/v1/tareas";

async function cargarEstadisticas() {
    const mensajeApi = document.getElementById("mensaje-api");

    try {
        const respuesta = await fetch(API_URL);

        if (!respuesta.ok) {
            throw new Error(`Error HTTP: ${respuesta.status}`);
        }

        const tareas = await respuesta.json();

        const total = tareas.length;
        const pendientes = tareas.filter(t => t.estado === "pendiente").length;
        const progreso = tareas.filter(t => t.estado === "en_progreso").length;
        const completadas = tareas.filter(t => t.estado === "completada").length;

        document.getElementById("total-tareas").textContent = total;
        document.getElementById("total-pendientes").textContent = pendientes;
        document.getElementById("total-progreso").textContent = progreso;
        document.getElementById("total-completadas").textContent = completadas;

        mensajeApi.textContent = "● Conexión correcta con la API de Ruby on Rails";
        mensajeApi.style.color = "#34d399";

    } catch (error) {
        console.error("Error:", error);
        mensajeApi.textContent = "● No se pudo conectar con la API";
        mensajeApi.style.color = "#f87171";
    }
}

cargarEstadisticas();