# ---- build stage ----
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

# Download Gradle and dependencies first so they are cached between builds.
COPY gradlew settings.gradle build.gradle ./
COPY gradle ./gradle
RUN chmod +x gradlew && ./gradlew dependencies --no-daemon > /dev/null

COPY src ./src
# Tests need a live database, so they are skipped in the image build.
RUN ./gradlew bootJar --no-daemon -x test

# ---- run stage ----
FROM eclipse-temurin:17-jre
WORKDIR /app

RUN useradd --system --create-home app
COPY --from=build /app/build/libs/app.jar app.jar
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
USER app

# Keep the heap inside the 512 MB of Render's free instance.
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75"
EXPOSE 8080
ENTRYPOINT ["docker-entrypoint.sh"]
