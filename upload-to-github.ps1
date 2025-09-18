# PowerShell script untuk upload ke GitHub
# Real3D Flipbook Repository Upload Script

Write-Host "🚀 Real3D Flipbook GitHub Upload Script" -ForegroundColor Green
Write-Host "Repository: https://github.com/dietrichtarigan/flipbook" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
try {
    $gitVersion = git --version
    Write-Host "✅ Git detected: $gitVersion" -ForegroundColor Green
}
catch {
    Write-Host "❌ Git not found! Please install Git first:" -ForegroundColor Red
    Write-Host "   Download from: https://git-scm.com/downloads" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if we're in the right directory
if (!(Test-Path "package.json")) {
    Write-Host "❌ package.json not found!" -ForegroundColor Red
    Write-Host "   Please run this script from the flipbook directory" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "📁 Current directory: $(Get-Location)" -ForegroundColor Yellow
Write-Host ""

# Ask for confirmation
$confirm = Read-Host "Do you want to upload to GitHub? (y/N)"
if ($confirm -ne "y" -and $confirm -ne "Y") {
    Write-Host "Upload cancelled." -ForegroundColor Yellow
    exit 0
}

Write-Host ""
Write-Host "🔧 Starting Git operations..." -ForegroundColor Green

# Initialize Git repository
Write-Host "1. Initializing Git repository..."
git init

# Add remote origin
Write-Host "2. Adding remote repository..."
git remote remove origin 2>$null  # Remove if exists
git remote add origin https://github.com/dietrichtarigan/flipbook.git

# Add all files
Write-Host "3. Adding files to Git..."
git add .

# Check git status
Write-Host "4. Git status:"
git status --short

# Commit files
Write-Host "5. Committing files..."
$commitMessage = "Initial commit: Real3D Flipbook for Netlify deployment - $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
git commit -m $commitMessage

# Set main branch
Write-Host "6. Setting main branch..."
git branch -M main

# Push to GitHub
Write-Host "7. Pushing to GitHub..."
Write-Host "   You may need to enter GitHub credentials..." -ForegroundColor Yellow

try {
    git push -u origin main
    Write-Host ""
    Write-Host "🎉 SUCCESS! Files uploaded to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📁 Repository URL: https://github.com/dietrichtarigan/flipbook" -ForegroundColor Cyan
    Write-Host "🌐 GitHub Pages: https://dietrichtarigan.github.io/flipbook" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Setup Netlify auto-deployment" -ForegroundColor White
    Write-Host "2. Configure custom domain (optional)" -ForegroundColor White
    Write-Host "3. Enable GitHub Pages (optional)" -ForegroundColor White
}
catch {
    Write-Host ""
    Write-Host "❌ Upload failed!" -ForegroundColor Red
    Write-Host "Common solutions:" -ForegroundColor Yellow
    Write-Host "1. Check internet connection" -ForegroundColor White
    Write-Host "2. Verify GitHub credentials" -ForegroundColor White
    Write-Host "3. Try: git push --set-upstream origin main" -ForegroundColor White
    Write-Host ""
    Write-Host "Error details:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}

Write-Host ""
Read-Host "Press Enter to exit"