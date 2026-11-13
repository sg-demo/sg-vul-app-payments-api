# syntax=docker/dockerfile:1
# Service: payments-api
# Owner: team-payments
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:17.0.9_9-jdk-focal AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17-jre
WORKDIR /opt/app
COPY --from=build /src/target/payments-api.jar /opt/app/payments-api.jar
USER 10001
EXPOSE 8443
ENTRYPOINT ["java","-Dhttp.client.timeout=30000","-jar","/opt/app/payments-api.jar"]
