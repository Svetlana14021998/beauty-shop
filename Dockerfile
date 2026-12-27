FROM maven:3.8-eclipse-temurin-17-alpine AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar beauty-shop.jar

EXPOSE 8082
ENTRYPOINT ["java", "-jar", "beauty-shop.jar"]