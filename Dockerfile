# ---------- STAGE 1: build ----------
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /build

COPY pom.xml .
RUN mvn dependency:go-offline

COPY src ./src
RUN mvn clean package -DskipTests

# ---------- STAGE 2: runtime ----------
FROM eclipse-temurin:21-jre
WORKDIR /app

COPY --from=build /build/target/*.jar app.jar

ENV SPRING_PROFILES_ACTIVE=test
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
