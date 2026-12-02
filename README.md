
# Proyecto Final DevOps - Estudiante 34

## 1. Descripción del proyecto

Este proyecto implementa una API REST de gestión de tareas desarrollada con Python y Flask, conectada a una base de datos PostgreSQL.

La aplicación permite crear, consultar, actualizar y eliminar tareas mediante solicitudes HTTP.

El despliegue utiliza Docker Compose para administrar dos servicios independientes:

- **API:** aplicación Flask ejecutada con Gunicorn.
- **Base de datos:** PostgreSQL 16 Alpine con almacenamiento persistente.

## 2. Información del despliegue

| Elemento | Configuración |
|---|---|
| Estudiante | estudiante34 |
| Servidor | 178.128.14.98 |
| Puerto de la API | 8034 |
| Contenedor API | est34_api |
| Contenedor BD | est34_db |
| Base de datos | tareas |
| Puerto interno PostgreSQL | 5432 |
| Volumen | estudiante34_pgdata |

## 3. Tecnologías utilizadas

- Linux Ubuntu
- Git y GitHub
- Python 3.12
- Flask
- Gunicorn
- PostgreSQL 16
- Docker
- Docker Compose
- Gitleaks
- Semgrep
- Syft
- Trivy
- Hadolint

## 4. Estructura del proyecto

```text
devops-final/
├── app/
│   ├── app.py
│   └── requirements.txt
├── reportes/
├── Dockerfile
├── docker-compose.yml
├── seguridad.sh
├── .env.example
├── .gitignore
└── README.md
```

## 5. Configuración del entorno

Se crea el archivo privado `.env` a partir de `.env.example`.

Las variables utilizadas son:

- ESTUDIANTE: estudiante34
- API_PORT: 8034
- POSTGRES_DB: tareas
- POSTGRES_USER: estudiante
- POSTGRES_PASSWORD: contraseña privada
- DB_HOST: db
- DB_PORT: 5432

El archivo `.env` está excluido del repositorio mediante `.gitignore`.

## 6. Despliegue con Docker Compose

Para validar la configuración:

```bash
docker compose config --quiet
```

Para construir e iniciar los servicios:

```bash
docker compose up -d --build
```

Para consultar los contenedores:

```bash
docker ps
```

Para consultar los servicios del proyecto:

```bash
docker compose ls
```

Para consultar los registros:

```bash
docker logs est34_api
docker logs est34_db
```

## 7. Endpoints de la API

| Método | Ruta | Descripción |
|---|---|---|
| GET | / | Información del servicio |
| GET | /health | Estado de la API y PostgreSQL |
| GET | /tareas | Consultar tareas |
| POST | /tareas | Crear una tarea |
| PUT | /tareas/{id} | Actualizar una tarea |
| DELETE | /tareas/{id} | Eliminar una tarea |

Ejemplo de consulta:

```bash
curl http://178.128.14.98:8034/health
```

Crear una tarea:

```bash
curl -X POST http://178.128.14.98:8034/tareas \
-H "Content-Type: application/json" \
-d '{"titulo":"Primera tarea"}'
```

## 8. Seguridad DevSecOps

El archivo `seguridad.sh` contiene las siguientes herramientas:

- **Gitleaks:** detección de secretos.
- **Semgrep:** análisis estático del código.
- **Syft:** generación del inventario SBOM.
- **Trivy:** análisis de vulnerabilidades.
- **Hadolint:** análisis de buenas prácticas del Dockerfile.
**Estado actual:** Los análisis de seguridad están pendientes de ejecución.esultados se almacenan en `reportes/`.

Para ejecutar el análisis:

```bash
./seguridad.sh
```

## 9. Monitoreo

El script `seguridad.sh` incluye la función `monitorear`, que permite:

- Consultar el endpoint `/health`.
- Revisar el estado de los contenedores.
- Consultar los últimos registros de la API.
- Guardar los resultados en `monitoreo.log`.

Para ejecutar el monitoreo:

```bash
./seguridad.sh monitorear
```

## 10. Comandos Linux utilizados

Conexión al servidor:

```bash
ssh estudiante34@178.128.14.98
```

Creación de la carpeta:

```bash
mkdir -p ~/estudiante34
cd ~/estudiante34
```

Clonación del repositorio:

```bash
git clone https://github.com/mferb13/devops-final.git
cd devops-final
```

Creación de la carpeta de reportes:

```bash
mkdir -p reportes
```

Creación y protección del archivo de entorno:

```bash
nano .env
chmod 600 .env
git check-ignore .env
```

Creación de archivos:

```bash
nano docker-compose.yml
nano seguridad.sh
nano README.md
```

Permisos del script:

```bash
chmod +x seguridad.sh
```

Validación del script:

```bash
bash -n seguridad.sh
```

Validación de Docker Compose:

```bash
docker compose config --quiet
```

## 11. Historial de Git

Para consultar los commits:

```bash
git log --oneline --graph
```

## 12. Buenas prácticas

- No publicar contraseñas ni el archivo `.env`.
- Utilizar nombres exclusivos para los contenedores.
- Mantener PostgreSQL sin puertos publicados al exterior.
- Utilizar un volumen persistente para la base de datos.
- Revisar los registros y los reportes de seguridad.
