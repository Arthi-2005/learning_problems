<#
  Exercise 2: Git Ignore
  - Create .log files and a log folder
  - Add .gitignore to ignore .log and log/ folders
  - Verify ignored files don't get staged
#>

Write-Host "=== Exercise 2: Git Ignore ===" -ForegroundColor Cyan

$projectDir = "MyProject"

# Make sure we have a repo to work with
if (-not (Test-Path "$projectDir\.git")) {
    Write-Host "Creating fresh project for gitignore demo..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path "$projectDir" -Force | Out-Null
    Set-Location -Path "$projectDir"
    git init
    "console.log('app started');" | Out-File -FilePath "app.js" -Encoding utf8
    git add app.js
    git commit -m "Initial commit with app.js"
} else {
    Set-Location -Path "$projectDir"
}

# Step 1: Create files that should be ignored
Write-Host "`n[Step 1] Creating .log files and log folder..." -ForegroundColor Yellow
Write-Host "Command: New-Item -ItemType File -Path ""debug.log"" -Force"
"Debug output here" | Out-File -FilePath "debug.log" -Encoding utf8

Write-Host "Command: New-Item -ItemType File -Path ""error.log"" -Force"
"Error output here" | Out-File -FilePath "error.log" -Encoding utf8

Write-Host "Command: New-Item -ItemType Directory -Path ""logs"" -Force"
New-Item -ItemType Directory -Path "logs" -Force | Out-Null

Write-Host "Command: New-Item -ItemType File -Path ""logs\server.log"" -Force"
"Server log entry" | Out-File -FilePath "logs\server.log" -Encoding utf8

Write-Host "Command: New-Item -ItemType File -Path ""logs\access.log"" -Force"
"Access log entry" | Out-File -FilePath "logs\access.log" -Encoding utf8

# Step 2: Create .gitignore
Write-Host "`n[Step 2] Creating .gitignore..." -ForegroundColor Yellow
Write-Host "Command: New-Item -ItemType File -Path "".gitignore"" -Force"
@"
# Ignore log files
*.log

# Ignore entire log directory
logs/

# Ignore OS files
.DS_Store
Thumbs.db
"@ | Out-File -FilePath ".gitignore" -Encoding utf8

# Step 3: Check status - ignored files should not show
Write-Host "`n[Step 3] Checking git status..." -ForegroundColor Yellow
Write-Host "Command: git status"
git status
Write-Host "  --> .log files and logs/ folder should NOT appear"
Write-Host "  --> Only .gitignore should be untracked"

# Step 4: Stage only what we want
Write-Host "`n[Step 4] Staging .gitignore..." -ForegroundColor Yellow
Write-Host "Command: git add .gitignore"
git add .gitignore

Write-Host "Command: git status"
git status
Write-Host "  --> .gitignore staged, log files still ignored"

# Step 5: Commit
Write-Host "`n[Step 5] Committing .gitignore..." -ForegroundColor Yellow
Write-Host "Command: git commit -m ""Add .gitignore to exclude log files"""
git commit -m "Add .gitignore to exclude log files"

# Step 6: Show what would happen if we tried to force-add ignored files
Write-Host "`n[Step 6] Demo: Force-adding ignored file..." -ForegroundColor Yellow
Write-Host "Command: git add -f debug.log"
git add -f debug.log
Write-Host "  --> Force-add works but is NOT recommended for logs"
Write-Host "Command: git reset debug.log"
git reset debug.log
Write-Host "  --> Unstaged debug.log"

# Show log
Write-Host "`n[Verify] Commit log..." -ForegroundColor Yellow
Write-Host "Command: git log --oneline"
git log --oneline

Set-Location -Path ".."

Write-Host "`n=== Exercise 2 Complete ===" -ForegroundColor Green
