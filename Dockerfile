# Sebastian Castro - DEVOPS S8 - IACC
FROM nginx:1.27-alpine

# Limpiar contenido estático por defecto de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copiar los archivos estáticos de AgendaTurnos al directorio público de Nginx
COPY src/ /usr/share/nginx/html/

# Documentar el puerto interno del servidor web
EXPOSE 80

# Verificación de salud interna del contenedor
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0 || exit 1

CMD ["nginx", "-g", "daemon off;"]
