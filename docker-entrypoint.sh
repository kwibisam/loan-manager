#!/bin/sh
set -e

# Render provides the database as postgresql://user:password@host[:port]/db,
# but the JDBC driver needs jdbc:postgresql://host[:port]/db. Credentials are
# passed separately via SPRING_DATASOURCE_USERNAME / SPRING_DATASOURCE_PASSWORD.
if [ -n "$DATABASE_URL" ] && [ -z "$SPRING_DATASOURCE_URL" ]; then
  export SPRING_DATASOURCE_URL="jdbc:postgresql://${DATABASE_URL##*@}"
fi

exec java -jar /app/app.jar "$@"
