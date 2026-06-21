<#
  Exercise 3: Branching & Merging
  - Create a feature branch
  - Add files on the branch, commit
  - Merge back to main/master
  - Delete the feature branch
#>

Write-Host "=== Exercise 3: Branching & Merging ===" -ForegroundColor Cyan

$projectDir = "BranchDemo"

# Setup: fresh project
Write-Host "`n[Setup] Creating fresh project..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "$projectDir" -Force | Out-Null
Set-Location -Path "$projectDir"

git init

# Create a main file
"# Branching Demo" | Out-File -FilePath "README.md" -Encoding utf8
git add README.md
git commit -m "Initial commit on main branch"

# Step 1: View current branches
Write-Host "`n[Step 1] Listing branches..." -ForegroundColor Yellow
Write-Host "Command: git branch"
git branch
Write-Host "  --> Shows * main (asterisk = current branch)"

# Step 2: Create and switch to a new branch
Write-Host "`n[Step 2] Creating and switching to feature branch..." -ForegroundColor Yellow
Write-Host "Command: git checkout -b feature/contact-form"
git checkout -b feature/contact-form
Write-Host "  --> Created and switched to 'feature/contact-form'"

# Step 3: Add files on the feature branch
Write-Host "`n[Step 3] Adding files on feature branch..." -ForegroundColor Yellow
@"
<form>
  <label>Name: <input type='text' name='name'></label><br>
  <label>Email: <input type='email' name='email'></label><br>
  <button>Submit</button>
</form>
"@ | Out-File -FilePath "contact.html" -Encoding utf8

"Contact form styles" | Out-File -FilePath "style.css" -Encoding utf8

Write-Host "Command: git add contact.html style.css"
git add contact.html style.css

Write-Host "Command: git commit -m ""Add contact form with styles"""
git commit -m "Add contact form with styles"

# Step 4: Switch back to main
Write-Host "`n[Step 4] Switching back to main..." -ForegroundColor Yellow
Write-Host "Command: git checkout main"
git checkout main
Write-Host "  --> contact.html and style.css should be gone (they're on the branch)"

Write-Host "Command: ls"
Get-ChildItem
Write-Host "  --> Only README.md in main"

# Step 5: Merge feature branch into main
Write-Host "`n[Step 5] Merging feature/contact-form into main..." -ForegroundColor Yellow
Write-Host "Command: git merge feature/contact-form"
git merge feature/contact-form

Write-Host "Command: git log --oneline"
git log --oneline
Write-Host "  --> Shows both commits now on main"

Write-Host "Command: ls"
Get-ChildItem
Write-Host "  --> contact.html and style.css now present in main"

# Step 6: Delete the feature branch
Write-Host "`n[Step 6] Deleting feature branch..." -ForegroundColor Yellow
Write-Host "Command: git branch -d feature/contact-form"
git branch -d feature/contact-form

Write-Host "Command: git branch"
git branch
Write-Host "  --> Only main branch remains"

Set-Location -Path ".."

Write-Host "`n=== Exercise 3 Complete ===" -ForegroundColor Green
