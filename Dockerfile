# Build du jar avant l'image : mvn clean package -DskipTests
# BASE_IMAGE permet de reutiliser une image Java 21 deja presente si Docker Hub est injoignable.
ARG BASE_IMAGE=eclipse-temurin:21-jre
FROM ${BASE_IMAGE}
WORKDIR /app
COPY target/timesheet-devops-1.0.jar app.jar
EXPOSE 8082
ENTRYPOINT ["java", "-Xmx256m", "-jar", "app.jar"]
