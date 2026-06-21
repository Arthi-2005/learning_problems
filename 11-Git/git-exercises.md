# Module 11: Version Control - GIT

## Exercise: Git Workflow Practice

### 1. Initialize Repository
```bash
git init my-project
cd my-project
```

### 2. Basic Workflow
```bash
# Create a file
echo "public class Hello { }" > Hello.java

# Stage and commit
git add Hello.java
git commit -m "Initial commit with Hello.java"

# Check status
git status
git log --oneline
```

### 3. Branching & Merging
```bash
# Create feature branch
git checkout -b feature/add-greeting

# Make changes
echo "public void greet() { }" >> Hello.java
git add .
git commit -m "Add greet method"

# Switch back and merge
git checkout main
git merge feature/add-greeting

# Delete branch
git branch -d feature/add-greeting
```

### 4. Remote Repository
```bash
git remote add origin https://github.com/username/repo.git
git push -u origin main
git pull origin main
```

### 5. Handling Merge Conflicts
```bash
# When conflict occurs, edit file to resolve
git add resolved-file.java
git commit -m "Resolved merge conflict"
```
