    # Step 1: Build using Maven + Java 21
    FROM maven:3.9.4-eclipse-temurin-21 AS build

    WORKDIR /app

    COPY pom.xml .
    COPY src ./src

    RUN mvn clean package -DskipTests

    # Step 2: Run with Java 21
    FROM eclipse-temurin:21-jdk-alpine

    WORKDIR /app
    COPY --from=build /app/target/*.jar app.jar

    EXPOSE 8081

    ENTRYPOINT ["java", "-jar", "app.jar"]
