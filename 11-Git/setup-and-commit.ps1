<#
  Exercise 1: Git Setup & First Commit
  - Configure user name and email
  - Create a project folder, init repo
  - Add files, commit, push
#>

Write-Host "=== Exercise 1: Git Setup & First Commit ===" -ForegroundColor Cyan

# Step 1: Configure Git user
Write-Host "`n[Step 1] Setting up Git identity..." -ForegroundColor Yellow
Write-Host "Command: git config --global user.name ""Jane Doe"""
git config --global user.name "Jane Doe"
Write-Host "Command: git config --global user.email ""jane.doe@example.com"""
git config --global user.email "jane.doe@example.com"

# Verify config
Write-Host "`n[Verify] Checking Git config..." -ForegroundColor Yellow
Write-Host "Command: git config --global --list"
git config --global --list
Write-Host "  --> user.name and user.email should show above"

# Step 2: Create project folder and init repo
Write-Host "`n[Step 2] Creating project and initializing repo..." -ForegroundColor Yellow
$projectDir = "MyProject"
Write-Host "Command: New-Item -ItemType Directory -Path ""$projectDir"""
New-Item -ItemType Directory -Path "$projectDir" -Force

Write-Host "Command: Set-Location -Path ""$projectDir"""
Set-Location -Path "$projectDir"

Write-Host "Command: git init"
git init
Write-Host "  --> Initialized empty Git repository"

# Step 3: Create files
Write-Host "`n[Step 3] Creating project files..." -ForegroundColor Yellow
Write-Host "Command: New-Item -ItemType File -Path ""index.html"" -Force"
@"
<!DOCTYPE html>
<html>
<head><title>My Project</title></head>
<body><h1>Hello World!</h1></body>
</html>
"@ | Out-File -FilePath "index.html" -Encoding utf8

Write-Host "Command: New-Item -ItemType File -Path ""README.md"" -Force"
"# My Project" | Out-File -FilePath "README.md" -Encoding utf8

# Step 4: Stage files
Write-Host "`n[Step 4] Staging files..." -ForegroundColor Yellow
Write-Host "Command: git add index.html README.md"
git add index.html README.md

Write-Host "Command: git status"
git status
Write-Host "  --> Files should be green (staged)"

# Step 5: Commit
Write-Host "`n[Step 5] Making first commit..." -ForegroundColor Yellow
Write-Host "Command: git commit -m ""Initial commit: add index.html and README"""
git commit -m "Initial commit: add index.html and README"

# Step 6: Push to remote
Write-Host "`n[Step 6] Pushing to remote..." -ForegroundColor Yellow
Write-Host "Command: git remote add origin https://github.com/janedoe/my-project.git"
git remote add origin https://github.com/janedoe/my-project.git

Write-Host "Command: git push -u origin main"
Write-Host "  (Skipping actual push - remote not configured)"
Write-Host "  --> git push -u origin main  (run this when remote is ready)"

# Show log
Write-Host "`n[Verify] Commit log..." -ForegroundColor Yellow
Write-Host "Command: git log --oneline"
git log --oneline
Write-Host "  --> Shows 1 commit"

# Go back to original directory
Set-Location -Path ".."

Write-Host "`n=== Exercise 1 Complete ===" -ForegroundColor Green
