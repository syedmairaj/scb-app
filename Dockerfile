FROM openjdk:17

# Copy any jar from target and rename to app.jar
COPY target/*.jar /usr/app/app.jar

# Set working directory
WORKDIR /usr/app/

# Expose application port
EXPOSE 8080

# Run the app
ENTRYPOINT ["java", "-jar", "app.jar"]
