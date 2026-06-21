import java.util.*;

// Demonstrates AWS cloud deployment workflow with Java code simulation
public class CloudDemo {

    static class EC2 {
        String id, type, state;

        EC2 launch(String type) {
            this.id = "i-0" + new Random().nextInt(9999);
            this.type = type;
            this.state = "running";
            System.out.println("  EC2 " + id + " (" + type + ") launched");
            return this;
        }

        void deploy(String jar) {
            System.out.println("  Deploying " + jar + " to EC2 " + id);
            System.out.println("  scp " + jar + " ec2-user@" + id + ":/app/");
            System.out.println("  ssh ec2-user@" + id + " 'java -jar /app/app.jar &'");
            System.out.println("  App accessible at http://" + id + ":8080\n");
        }

        void stop() { state = "stopped"; System.out.println("  EC2 " + id + " stopped"); }
    }

    static class S3 {
        String bucket;

        S3 create(String name) {
            bucket = name;
            System.out.println("  S3 bucket 's3://" + bucket + "' created");
            return this;
        }

        void upload(String file) {
            System.out.println("  Uploading " + file + " to s3://" + bucket + "/");
            System.out.println("  aws s3 cp " + file + " s3://" + bucket + "/deploy/\n");
        }
    }

    static class RDS {
        String endpoint;

        void create(String dbName) {
            endpoint = dbName + ".abcdef123.us-east-1.rds.amazonaws.com";
            System.out.println("  RDS PostgreSQL '" + dbName + "' created");
            System.out.println("  Endpoint: " + endpoint + ":5432");
            System.out.println("  Connection URL: jdbc:postgresql://" + endpoint + ":5432/" + dbName + "\n");
        }
    }

    static class Lambda {
        String name;

        void create(String name, String runtime, String handler) {
            this.name = name;
            System.out.println("  Lambda function '" + name + "' created");
            System.out.println("  Runtime: " + runtime + ", Handler: " + handler);
            System.out.println("  Trigger: API Gateway -> " + name + "\n");
        }
    }

    public static void main(String[] args) {
        System.out.println("=== AWS Cloud - Full Stack Deployment Demo ===\n");

        // 1. S3 - Store JAR
        System.out.println("1. S3 - STORE ARTIFACT");
        var s3 = new S3().create("myapp-deploy-bucket");
        s3.upload("app.jar");
        System.out.println();

        // 2. RDS - Database
        System.out.println("2. RDS - MANAGED DATABASE");
        var rds = new RDS();
        rds.create("mydb");
        System.out.println();

        // 3. EC2 - Deploy app
        System.out.println("3. EC2 - DEPLOY APP");
        var ec2 = new EC2().launch("t3.medium");
        ec2.deploy("app.jar");
        System.out.println();

        // 4. Lambda - Serverless function
        System.out.println("4. LAMBDA - SERVERLESS");
        var fn = new Lambda();
        fn.create("orderProcessor", "Java17", "com.app.OrderHandler::handleRequest");
        System.out.println();

        // 5. Architecture overview
        System.out.println("5. FULL ARCHITECTURE");
        System.out.println("  User -> Route53 (DNS) -> ELB -> EC2 (Spring Boot)");
        System.out.println("                                          |");
        System.out.println("                                          +-> RDS (PostgreSQL)");
        System.out.println("  User -> API Gateway -> Lambda (serverless)");
        System.out.println("  Static assets -> CloudFront -> S3");
    }
}
