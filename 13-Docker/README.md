# Module 13: Docker Containerization

**Status:** ✅ Successful

## Commands Practiced
```bash
docker build -t myapp .
docker run -p 8080:8080 myapp
docker-compose up
docker ps, images, stop, rm
```

## Dockerfile
```dockerfile
FROM openjdk:17
COPY target/app.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]
```
