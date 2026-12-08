# Usamos una imagen oficial y ligera de Python
FROM python:3.12-slim

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

# Copiamos e instalamos dependencias primero (aprovecha la caché de Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos el resto del código de la aplicación
COPY . .

# Exponemos el puerto de Flask
EXPOSE 5000

# Comando para arrancar la aplicación con Gunicorn
CMD ["python", "app.py"]
