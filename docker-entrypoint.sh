#!/bin/sh
set -e

# Convert Render's postgresql:// URL to a JDBC URL
if [ -n "$DATABASE_URL" ] && [ -z "$SPRING_DATASOURCE_URL" ]; then
  export SPRING_DATASOURCE_URL="jdbc:postgresql://${DATABASE_URL##*@}"
fi

exec java -jar /app/app.jar "$@"
