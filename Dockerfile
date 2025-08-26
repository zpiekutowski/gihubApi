#Step1
FROM openjdk:17-jdk-slim AS builder

WORKDIR /app

COPY . .

RUN chmod +x ./gradlew

RUN ./gradlew build

#Step2
FROM openjdk:17-jdk-slim

WORKDIR /app

COPY --from=builder /app/build/libs/github_api-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

#Start the app
ENTRYPOINT ["java", "-jar", "app.jar"]