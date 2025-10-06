#!/bin/sh

# Aplica as migrações do banco de dados
echo "Applying database migrations..."
python manage.py migrate

# Inicia o servidor Gunicorn
echo "Starting Gunicorn..."
exec gunicorn core.wsgi:application --bind 0.0.0.0:8000 --reload