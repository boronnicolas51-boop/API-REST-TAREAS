# API REST de Usuarios y Tareas

# 1. Descripción del proyecto

Este proyecto consiste en el desarrollo de una API REST utilizando Ruby on Rails, que permite administrar tareas mediante operaciones HTTP.

La API incorpora un sistema de usuarios y autenticación mediante JSON Web Token (JWT), permitiendo que cada usuario gestione únicamente sus propias tareas.

Las funcionalidades principales son:

- Registro de usuarios.
- Inicio de sesión.
- Autenticación mediante JWT.
- Consulta del perfil del usuario.
- Creación, consulta, actualización y eliminación de tareas.
- Protección de tareas según el usuario autenticado.
- Filtros por estado, prioridad y rango de fechas.
- Paginación de resultados.
- Ordenamiento por fecha de creación.
- Estadísticas de tareas por usuario.

# 2. Tecnologías utilizadas

1. Ruby 4.0.9
2. Ruby on Rails 8.1.4.1
3. MySQL / MariaDB
4. BCrypt para el almacenamiento seguro de contraseñas.
5. JWT para la autenticación.
6. Postman para realizar pruebas.
7. Git y GitHub para el control de versiones.


# 3. Configuración de la base de datos

Configurar los datos de conexión a MySQL o MariaDB en:

`config/database.yml`

Crear la base de datos:

```bash
rails db:create
```

Ejecutar las migraciones:

```bash
rails db:migrate
```

# 4. Ejecución del proyecto

Iniciar el servidor:

```bash
rails server
```

La API estará disponible en:

`http://localhost:3000`

# 5. Autenticación

La API utiliza JWT para proteger las operaciones que requieren autenticación.

El usuario debe iniciar sesión para obtener un token.

El token tiene una duración de 24 horas.

Para acceder a los endpoints protegidos, se debe configurar en Postman:

- Authorization
- Bearer Token
- Pegar el token obtenido al iniciar sesión.

Encabezado utilizado:

```text
Authorization: Bearer TOKEN_JWT
```

# 6. Endpoints de la API

Dirección base:

`http://localhost:3000/api/v1`

| Método | Endpoint      | Funcionalidad          | JWT|
| POST   | /usuarios     | Registrar usuario      | No |
| POST   | /login        | Iniciar sesión         | No |
| GET    | /perfil       | Consultar perfil       | Sí |
| POST   | /tareas       | Crear tarea            | Sí |
| GET    | /tareas       | Listar tareas          | Sí |
| GET    | /tareas/:id   | Consultar tarea        | Sí |
| PUT    | /tareas/:id   | Actualizar tarea       | Sí |
| DELETE | /tareas/:id   | Eliminar tarea         | Sí |
| GET    | /estadisticas | Consultar estadísticas | Sí |

# 7. Registro de usuarios

Endpoint:

`POST /api/v1/usuarios`

Ejemplo de JSON:

```json
{
  "usuario": {
    "nombre": "Usuario Prueba",
    "correo": "prueba@api.com",
    "password": "123456",
    "password_confirmation": "123456"
  }
}
```

Las contraseñas se almacenan utilizando BCrypt.

El correo electrónico debe ser único.

# 8. Inicio de sesión

Endpoint:

`POST /api/v1/login`

Ejemplo:

```json
{
  "correo": "prueba@api.com",
  "password": "123456"
}
```

Si las credenciales son correctas, la API devuelve un token JWT y la información del usuario.

# 9. Administración de tareas

Cada tarea contiene los siguientes campos:

- titulo
- descripcion
- estado
- prioridad
- fecha_limite
- usuario_id

El propietario se asigna automáticamente desde el backend utilizando el usuario autenticado.

No se permite que un usuario consulte, modifique o elimine las tareas de otro usuario.

# Estados permitidos

- pendiente
- en_progreso
- completada

# Prioridades permitidas

- baja
- media
- alta

# 10. Filtros y paginación

La API permite filtrar las tareas mediante parámetros en la URL.

Filtrar por estado:

```text
/api/v1/tareas?estado=pendiente
```

Filtrar por prioridad:

```text
/api/v1/tareas?prioridad=alta
```

Filtrar por rango de fechas:

```text
/api/v1/tareas?fecha_desde=2026-12-01&fecha_hasta=2026-12-15
```

Paginación:

```text
/api/v1/tareas?page=1&per_page=5
```

Las tareas se ordenan por fecha de creación, de la más reciente a la más antigua.

# 11. Estadísticas

Endpoint:

`GET /api/v1/estadisticas`

Devuelve un resumen de las tareas del usuario autenticado.

Incluye:

- Total de tareas.
- Tareas pendientes.
- Tareas en progreso.
- Tareas completadas.
- Tareas por nivel de prioridad.

# 12. Códigos de respuesta HTTP

| Código | Significado                                      |
| 200    | Solicitud realizada correctamente                |
| 201    | Recurso creado correctamente                     |
| 401    | No autorizado: token ausente, inválido o vencido |
| 404    | Recurso no encontrado                            |
| 422    | Error de validación                              |
| 500    | Error interno del servidor                       |

# 13. Pruebas con Postman

Se utiliza Postman para comprobar el funcionamiento de los endpoints.

Las pruebas incluyen:

- Registro de usuarios.
- Inicio de sesión.
- Contraseñas incorrectas.
- Correos duplicados.
- Consulta del perfil.
- Acceso con y sin token.
- Creación y administración de tareas.
- Protección de tareas entre dos usuarios.
- Filtros por estado, prioridad y fechas.
- Paginación.
- Ordenamiento.
- Estadísticas.

Para las solicitudes que envían información JSON se utilizan los encabezados:

```text
Content-Type: application/json
Accept: application/json
```

# 14. Control de versiones

El proyecto se desarrolla sobre la rama:

`feature/authentication`

Se utiliza Git para registrar los cambios y GitHub para almacenar el repositorio.

# 14. Objetivo final

Implementar una API REST de usuarios y tareas con autenticación JWT, relaciones entre tablas, permisos de acceso, consultas avanzadas y documentación, garantizando que cada usuario gestione únicamente sus propios recursos.