FROM eclipse-temurin:17-jdk
WORKDIR /app

RUN addgroup --system spring && adduser --system spring --ingroup spring
USER spring:spring

COPY target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java","--add-opens=java.base/java.io=ALL-UNNAMED","-jar","/app/app.jar"]