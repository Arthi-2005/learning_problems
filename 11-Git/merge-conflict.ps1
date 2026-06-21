<#
  Exercise 4: Merge Conflict
  - Create a branch
  - Modify the same file differently on two branches
  - Merge and trigger a conflict
  - Resolve the conflict and commit
#>

Write-Host "=== Exercise 4: Merge Conflict ===" -ForegroundColor Cyan

$projectDir = "ConflictDemo"

# Setup
Write-Host "`n[Setup] Creating fresh project..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "$projectDir" -Force | Out-Null
Set-Location -Path "$projectDir"

git init

# Create a base file that both branches will modify
@"
Team Members:
- Alice
"@ | Out-File -FilePath "team.txt" -Encoding utf8

git add team.txt
git commit -m "Initial team.txt with Alice"

# Step 1: Create feature branch
Write-Host "`n[Step 1] Creating branch feature/add-members..." -ForegroundColor Yellow
Write-Host "Command: git checkout -b feature/add-members"
git checkout -b feature/add-members

# Modify on feature branch
@"
Team Members:
- Alice
- Bob (added by feature branch)
"@ | Out-File -FilePath "team.txt" -Encoding utf8

git add team.txt
git commit -m "Add Bob to team"

# Step 2: Switch back to main and modify SAME file differently
Write-Host "`n[Step 2] Modifying team.txt on main..." -ForegroundColor Yellow
Write-Host "Command: git checkout main"
git checkout main

@"
Team Members:
- Alice
- Charlie (added on main branch)
"@ | Out-File -FilePath "team.txt" -Encoding utf8

git add team.txt
git commit -m "Add Charlie to team"

# Step 3: Attempt merge - this will cause conflict
Write-Host "`n[Step 3] Merging feature/add-members (CONFLICT EXPECTED)..." -ForegroundColor Yellow
Write-Host "Command: git merge feature/add-members"
git merge feature/add-members

Write-Host "`n  --> CONFLICT! Git can't auto-merge team.txt"
Write-Host "  --> Both branches changed the same lines"

# Step 4: Show the conflicted file
Write-Host "`n[Step 4] Viewing conflicted file..." -ForegroundColor Yellow
Write-Host "Command: Get-Content team.txt"
Get-Content team.txt
Write-Host "  --> Shows <<<<<<<, =======, >>>>>>> markers"

# Step 5: Resolve the conflict manually
Write-Host "`n[Step 5] Resolving conflict..." -ForegroundColor Yellow
Write-Host "  --> Edit team.txt to keep both additions"
@"
Team Members:
- Alice
- Bob (added by feature branch)
- Charlie (added on main branch)
"@ | Out-File -FilePath "team.txt" -Encoding utf8

Write-Host "Command: git add team.txt"
git add team.txt

Write-Host "Command: git status"
git status
Write-Host "  --> All conflicts resolved, ready to commit"

# Step 6: Commit the resolution
Write-Host "`n[Step 6] Committing merge resolution..." -ForegroundColor Yellow
Write-Host "Command: git commit -m ""Merge feature/add-members: resolve conflict in team.txt"""
git commit -m "Merge feature/add-members: resolve conflict in team.txt"

# Step 7: Show results
Write-Host "`n[Verify] Final state..." -ForegroundColor Yellow
Write-Host "Command: git log --oneline --graph"
git log --oneline --graph

Write-Host "Command: Get-Content team.txt"
Get-Content team.txt
Write-Host "  --> Conflict resolved, both Bob and Charlie present"

# Clean up
git branch -d feature/add-members

Set-Location -Path ".."

Write-Host "`n=== Exercise 4 Complete ===" -ForegroundColor Green
