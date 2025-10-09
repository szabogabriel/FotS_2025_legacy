FROM openjdk:21-jdk-slim
RUN mkdir /app
COPY legacy/target/*.jar /app/app.jar
COPY legacy/target/deps /app/deps/
CMD ["java", "-cp", "/app/app.jar:/app/deps/*", "com.ibm.sk.fots.App"]