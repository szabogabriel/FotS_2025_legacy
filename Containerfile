FROM openjdk:21-jdk-slim
RUN mkdir /app
COPY helloworld/target/helloworld-1.0-SNAPSHOT.jar /app/app.jar
COPY helloworld/target/deps /app/deps/
CMD ["java", "-cp", "/app/app.jar:/app/deps/*", "com.ibm.example.App"]