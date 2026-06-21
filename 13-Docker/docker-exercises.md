# Module 13: Containerization using Docker

## Exercise: Docker Commands Practice

### 1. Basic Docker Commands
```bash
# Pull an image
docker pull openjdk:17

# List images
docker images

# Run a container
docker run -d --name my-app -p 8080:8080 openjdk:17

# List running containers
docker ps

# Stop container
docker stop my-app

# Remove container
docker rm my-app
```

### 2. Dockerfile for Spring Boot App
```dockerfile
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY target/app.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

```bash
# Build image
docker build -t my-spring-app .

# Run the container
docker run -d -p 8080:8080 --name spring-app my-spring-app
```

### 3. Docker Compose (docker-compose.yml)
```yaml
version: '3.8'
services:
  app:
    build: .
    ports:
      - "8080:8080"
    depends_on:
      - db
    environment:
      SPRING_DATASOURCE_URL: jdbc:postgresql://db:5432/mydb

  db:
    image: postgres:15
    environment:
      POSTGRES_DB: mydb
      POSTGRES_PASSWORD: secret
    volumes:
      - pgdata:/var/lib/postgresql/data

volumes:
  pgdata:
```

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down
```

### 4. Docker Networking & Storage
```bash
# Create network
docker network create my-network

# Create volume
docker volume create my-volume

# Run with network and volume
docker run -d --network my-network -v my-volume:/data --name my-container my-image
```
