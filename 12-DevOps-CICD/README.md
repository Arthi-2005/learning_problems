# Module 12: DevOps & CI/CD

**Status:** ✅ Successful

## Topics Covered
✓ GitHub Actions Pipeline
✓ YAML Configuration
✓ Build → Test → Deploy Stages
✓ Environment Variables
✓ Artifact Publishing

## Sample Pipeline
```yaml
name: CI/CD Pipeline
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - run: mvn clean package
      - run: mvn test
```
