<#
  Exercise 5: Clean Up & Push
  - Check repository state
  - List all branches
  - Pull latest changes from remote
  - Push pending commits
#>

Write-Host "=== Exercise 5: Clean Up & Push ===" -ForegroundColor Cyan

$projectDir = "CleanupDemo"

# Setup
Write-Host "`n[Setup] Creating a project with some history..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "$projectDir" -Force | Out-Null
Set-Location -Path "$projectDir"

git init
"# Cleanup Demo" | Out-File -FilePath "README.md" -Encoding utf8
git add README.md
git commit -m "Initial commit"

# Create extra branch to demonstrate cleanup
git checkout -b old-feature
"stale content" | Out-File -FilePath "stale.txt" -Encoding utf8
git add stale.txt
git commit -m "Add stale.txt on old-feature"
git checkout main

# Step 1: Check repository state
Write-Host "`n[Step 1] Checking repo state..." -ForegroundColor Yellow
Write-Host "Command: git status"
git status
Write-Host "  --> Should show 'nothing to commit, working tree clean'"

# Step 2: List all branches
Write-Host "`n[Step 2] Listing all branches..." -ForegroundColor Yellow
Write-Host "Command: git branch -a"
git branch -a
Write-Host "  --> Shows all local branches. * marks the current branch."

# Step 3: Simulate adding a remote
Write-Host "`n[Step 3] Setting up remote..." -ForegroundColor Yellow
Write-Host "Command: git remote add origin https://github.com/janedoe/cleanup-demo.git"
git remote add origin https://github.com/janedoe/cleanup-demo.git

Write-Host "Command: git remote -v"
git remote -v
Write-Host "  --> Shows fetch/push URLs for origin"

# Step 4: Pull latest (simulated)
Write-Host "`n[Step 4] Pulling latest from remote..." -ForegroundColor Yellow
Write-Host "Command: git pull origin main --allow-unrelated-histories"
Write-Host "  (Skipping - no remote repo to pull from)"
Write-Host "  --> In practice: git pull origin main"

# Step 5: Push pending changes
Write-Host "`n[Step 5] Pushing to remote..." -ForegroundColor Yellow
Write-Host "Command: git push -u origin main"
Write-Host "  (Skipping - no remote repo to push to)"
Write-Host "  --> In practice: git push -u origin main"

# Step 6: Clean up merged branches
Write-Host "`n[Step 6] Cleaning up branches..." -ForegroundColor Yellow
Write-Host "Command: git branch -d old-feature"
git branch -d old-feature

Write-Host "Command: git branch"
git branch
Write-Host "  --> Only main branch remains, clean state"

# Step 7: Final verification
Write-Host "`n[Step 7] Final verification..." -ForegroundColor Yellow
Write-Host "Command: git status"
git status
Write-Host "Command: git log --oneline"
git log --oneline
Write-Host "  --> Clean working tree, one commit, one branch"

Set-Location -Path ".."

Write-Host "`n=== Exercise 5 Complete ===" -ForegroundColor Green
Write-Host "`nAll exercises finished! Repo is clean and ready to push." -ForegroundColor Cyan
