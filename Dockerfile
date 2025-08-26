# Użyj obrazu JDK jako bazy
FROM openjdk:17-jdk-slim

# Katalog roboczy w kontenerze
WORKDIR /app

# Skopiuj plik JAR do kontenera
COPY build/libs/github_api-0.0.1-SNAPSHOT.jar app.jar

# Otwórz port 8080
EXPOSE 8080

# Komenda startowa kontenera
ENTRYPOINT ["java", "-jar", "app.jar"]