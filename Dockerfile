# 1. Imagen base apropiada
FROM python:3.11-slim

# 2. Documentación de la imagen
LABEL autor="Kevin Alexis Mendez"
LABEL version="1.0.0"
LABEL descripcion="NoticeBoard - Tablero de anuncios colaborativo"

# 3. Directorio de trabajo dentro del contenedor
WORKDIR /app

# 4. Variables de entorno 
ENV PYTHONUNBUFFERED=1
ENV PORT=5000

# 5. Creación del usuario dedicado no-root
RUN useradd -m appuser

# 6. Optimización de caché de capas
COPY requirements.txt .

# 7. Instalación de dependencias 
RUN pip install --no-cache-dir -r requirements.txt

# 8. Copiar resto de la aplicación y asignar propiedad al usuario
COPY --chown=appuser:appuser . .

#Dar propiedad de la carpeta /app a usuario
RUN chown appuser:appuser /app

# 9. Usar usuario sin privilegios
USER appuser

# 10. Qué puerto utiliza la aplicación
EXPOSE $PORT

# 11. Comando de arranque autocontenido
CMD ["python", "run.py"]

