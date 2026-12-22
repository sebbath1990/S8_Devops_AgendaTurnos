# AgendaTurnos - Entrega Semana 8 (DEVPS1301-1-DEVOPS)

**Autor:** Sebastián Castro Vilches  
**Asignatura:** DEVPS1301-1-DEVOPS  S8


## Descripción del proyecto
Portal web informativo estático para la reserva de horas médicas (**AgendaTurnos**), empaquetado mediante **Docker** sobre **Nginx Alpine**, orquestado con **Docker Compose** y automatizado mediante un pipeline CI/CD en **GitHub Actions** (`build`, `test` y `deploy` condicional en `main`).

## Estructura del repositorio
- `src/index.html`: Vista principal con especialidades, horarios disponibles simulados y formulario estático.
- `src/styles.css`: Hoja de estilos responsiva de la aplicación.
- `src/verificacion.html`: Página de verificación de estado operativo del servicio.
- `Dockerfile`: Definición de imagen liviana basada en `nginx:1.27-alpine`.
- `compose.yaml`: Definición declarativa del servicio expuesto en `http://localhost:8080`.
- `.github/workflows/ci-cd.yml`: Flujo automatizado de integración y despliegue continuo.

## Ejecución local
1. Construir y levantar el servicio en segundo plano:
   ```bash
   docker compose up -d --build
   ```
2. Verificar estado del contenedor:
   ```bash
   docker compose ps
   ```
3. Acceder en el navegador:
   - Portal principal: `http://localhost:8080`
   - Verificación técnica: `http://localhost:8080/verificacion.html`
4. Monitoreo operativo básico:
   ```bash
   docker stats --no-stream s8_agendaturnos_web
   docker logs s8_agendaturnos_web
   ```
5. Detener el entorno:
   ```bash
   docker compose down
   ```
