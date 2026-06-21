/* CI/CD = Continuous Integration / Continuous Deployment
   Automate build, test, and deploy */

public class CICDDemo {
    public static void main(String[] args) {
        System.out.println("=== CI/CD Pipeline ===");
        System.out.println();
        System.out.println("Stages:");
        System.out.println("  1. Build   -> mvn clean install");
        System.out.println("  2. Test    -> mvn test (unit + integration)");
        System.out.println("  3. Analyze -> SonarQube scan");
        System.out.println("  4. Package -> mvn package (create JAR)");
        System.out.println("  5. Deploy  -> Deploy JAR to server");
        System.out.println();
        System.out.println("Tools:");
        System.out.println("  Jenkins  - Build server");
        System.out.println("  GitHub Actions - Cloud CI/CD");
        System.out.println("  GitLab CI/CD - Integrated with GitLab");
        System.out.println();
        System.out.println("Pipeline as Code (Jenkinsfile):");
        System.out.println("  pipeline {");
        System.out.println("      stages {");
        System.out.println("          stage('Build') { steps { sh 'mvn compile' } }");
        System.out.println("          stage('Test')  { steps { sh 'mvn test' } }");
        System.out.println("          stage('Deploy'){ steps { sh 'scp target/*.jar server:/app' } }");
        System.out.println("      }");
        System.out.println("  }");
    }
}