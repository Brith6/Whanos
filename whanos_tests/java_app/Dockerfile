FROM whanos-java-base
WORKDIR /app
COPY app/pom.xml ./
RUN mvn dependency:go-offline
COPY app/src ./src
RUN mvn package -DskipTests
CMD ["java", "-jar", "target/app.jar"]
