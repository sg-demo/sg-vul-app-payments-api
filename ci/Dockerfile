# Service: payments-api
# Owner: team-payments
# Image: registry.sg-vul-app.example/payments-api
ARG APP_VERSION=3.2.0
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:17.0.13_11-jdk-noble
LABEL org.opencontainers.image.title="payments-api-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
