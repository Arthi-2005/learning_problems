# Module 12: DevOps & CI/CD

## Exercise: CI/CD Pipeline with GitHub Actions

### GitHub Actions Workflow (.github/workflows/ci.yml)
```yaml
name: Java CI/CD

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4
      
      - name: Set up JDK 17
        uses: actions/setup-java@v4
        with:
          java-version: '17'
          distribution: 'temurin'
      
      - name: Build with Maven
        run: mvn clean package
      
      - name: Run Tests
        run: mvn test
      
      - name: Upload Artifact
        uses: actions/upload-artifact@v4
        with:
          name: app-jar
          path: target/*.jar
```

### CI/CD Concepts
| Concept | Description |
|---------|-------------|
| Continuous Integration | Automatically build & test on every push |
| Continuous Delivery | Auto-deploy to staging after tests pass |
| Continuous Deployment | Auto-deploy to production after staging |

### Popular Tools
- Jenkins
- GitHub Actions
- GitLab CI/CD
- CircleCI
