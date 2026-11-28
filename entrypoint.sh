#!/bin/sh
set -e

# Run database migrations
flask db upgrade

# Start Gunicorn bound to Render's $PORT (fallback to 8000 locally)
exec gunicorn --bind 0.0.0.0:${PORT:-8000} student_groceries.wsgi:app
