#Stage 1: Build the JAR application using maven
FROM maven:3.8.3-openjdk-17 AS builder

WORKDIR /app

COPY . .

# create JAR file
RUN mvn clean install -DskipTests=true

#Stage 2: 
FROM eclipse-temurin:17-jre-alpine


COPY --from=builder /app/target/*.jar /app/expenseapp.jar


CMD ["java", "-jar", "/app/expenseapp.jar"]
