# Stage 1: build the jar. ci-java:1.0 has Maven and every dependency of the kitchen:
# the build downloads nothing.
FROM ci-java:1.0 AS build
WORKDIR /app
COPY . .
RUN mvn -B package -DskipTests

# Stage 2: run the jar. A Java runtime only: no Maven, no JDK, no source code.
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/kitchen.jar kitchen.jar
EXPOSE 8080
CMD ["java", "-jar", "kitchen.jar"]