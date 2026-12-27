#!/bin/sh
set -e

cd /app

# Keep going if the database is down: exiting here puts Render in a restart loop.
python -c "from app.db import init_db; init_db(); print('DB initialized')" \
    || echo "WARNING: database unavailable at startup; starting web server anyway"

exec gunicorn app.web.app:app \
    --bind 0.0.0.0:8080 \
    --timeout 120 \
    --workers 1 \
    --access-logfile - \
    --error-logfile -
