# ========================
# Stage 1: Build
# ========================
FROM eclipse-temurin:21-jdk AS build

WORKDIR /app

# Copy Gradle wrapper and build files first (for Docker layer caching)
COPY gradlew .
COPY gradle/wrapper gradle/wrapper
COPY build.gradle .
COPY settings.gradle .

# Ensure gradlew is executable
RUN chmod +x gradlew

# Download dependencies (cached layer)
RUN ./gradlew dependencies --no-daemon || true

# Copy source code
COPY src src

# Build the application (skip tests for faster Docker build)
RUN ./gradlew bootJar --no-daemon -x test

# ========================
# Stage 2: Run
# ========================
FROM eclipse-temurin:21-jre

WORKDIR /app

# Copy only the executable Spring Boot JAR (NOT the plain JAR)
COPY --from=build /app/build/libs/library-management-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
