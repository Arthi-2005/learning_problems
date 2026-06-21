import java.util.*;

// Demonstrates Docker workflow with Java code simulation
public class DockerDemo {

    static class DockerImage {
        String name, tag;
        List<String> layers = new ArrayList<>();

        DockerImage(String name, String tag) {
            this.name = name; this.tag = tag;
        }

        void addLayer(String cmd) { layers.add(cmd); }

        String build() {
            System.out.println("  Building image " + name + ":" + tag + "...");
            for (String l : layers) System.out.println("    " + l);
            return name + ":" + tag;
        }
    }

    static class Container {
        String image, name, ports;
        boolean running;

        Container(String image, String name, String ports) {
            this.image = image; this.name = name; this.ports = ports;
        }

        void start() {
            running = true;
            System.out.println("  Container " + name + " started (" + image + ")");
            System.out.println("  Port mapping: " + ports);
        }

        void stop() {
            running = false;
            System.out.println("  Container " + name + " stopped");
        }

        void exec(String cmd) {
            System.out.println("  Exec in " + name + ": " + cmd);
        }
    }

    static class DockerCompose {
        Map<String, String> services = new LinkedHashMap<>();

        void addService(String name, String config) {
            services.put(name, config);
        }

        void up() {
            System.out.println("  docker-compose up - starting all services...");
            for (var e : services.entrySet())
                System.out.println("    " + e.getKey() + ": " + e.getValue());
        }
    }

    public static void main(String[] args) {
        System.out.println("=== Docker - Containerization Demo ===\n");

        // 1. BUILD IMAGE
        System.out.println("1. BUILD IMAGE (Dockerfile)");
        var img = new DockerImage("myapp", "1.0");
        img.addLayer("FROM openjdk:17-jdk-alpine");
        img.addLayer("COPY target/app.jar app.jar");
        img.addLayer("EXPOSE 8080");
        img.addLayer("ENTRYPOINT [\"java\",\"-jar\",\"app.jar\"]");
        String built = img.build();
        System.out.println("  Image created: " + built + "\n");

        // 2. RUN CONTAINER
        System.out.println("2. RUN CONTAINER");
        var c1 = new Container(built, "app-container", "8080:8080");
        c1.start();
        c1.exec("curl localhost:8080/api/health -> 200 OK");
        System.out.println();

        // 3. DOCKER COMPOSE (multi-service)
        System.out.println("3. DOCKER COMPOSE");
        var compose = new DockerCompose();
        compose.addService("app", "build: ., ports: 8080:8080, depends_on: db");
        compose.addService("db",  "image: postgres:15, env: POSTGRES_DB=mydb");
        compose.up();
        System.out.println();

        // 4. SCALE & STOP
        System.out.println("4. MANAGE CONTAINERS");
        var c2 = new Container(built, "app-container-2", "8081:8080");
        c2.start();
        System.out.println("  docker ps -> 2 containers running");
        c1.stop();
        c2.stop();
        System.out.println("  docker ps -> 0 containers running");
        System.out.println();

        // 5. KEY COMMANDS SUMMARY
        System.out.println("5. KEY DOCKER COMMANDS");
        System.out.println("  docker build -t myapp .         # Build");
        System.out.println("  docker run -p 8080:8080 myapp  # Run");
        System.out.println("  docker ps                      # List");
        System.out.println("  docker stop <id>               # Stop");
        System.out.println("  docker-compose up              # Multi-container");
        System.out.println("  docker-compose down            # Stop all");
    }
}
