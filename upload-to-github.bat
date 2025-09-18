@echo off
REM Batch script untuk upload ke GitHub Repository
REM Real3D Flipbook Upload Script

title Real3D Flipbook - GitHub Upload

echo.
echo ========================================
echo   Real3D Flipbook GitHub Upload
echo ========================================
echo Repository: https://github.com/dietrichtarigan/flipbook
echo.

REM Check if Git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git tidak ditemukan!
    echo    Silakan install Git terlebih dahulu:
    echo    Download dari: https://git-scm.com/downloads
    echo.
    pause
    exit /b 1
)

echo ✅ Git terdeteksi
echo.

REM Check if we're in the right directory
if not exist "package.json" (
    echo ❌ package.json tidak ditemukan!
    echo    Pastikan script ini dijalankan dari folder flipbook
    echo.
    pause
    exit /b 1
)

echo 📁 Directory saat ini: %CD%
echo.

REM Ask for confirmation
set /p confirm="Apakah Anda ingin upload ke GitHub? (y/N): "
if /i not "%confirm%"=="y" (
    echo Upload dibatalkan.
    pause
    exit /b 0
)

echo.
echo 🔧 Memulai operasi Git...
echo.

REM Initialize Git repository
echo 1. Menginisialisasi Git repository...
git init

REM Add remote origin (remove if exists first)
echo 2. Menambahkan remote repository...
git remote remove origin 2>nul
git remote add origin https://github.com/dietrichtarigan/flipbook.git

REM Add all files
echo 3. Menambahkan files ke Git...
git add .

REM Show status
echo 4. Status Git:
git status --short

REM Commit files
echo 5. Melakukan commit...
for /f "tokens=2-4 delims=/ " %%a in ("%date%") do set mydate=%%c-%%a-%%b
for /f "tokens=1-3 delims=: " %%a in ("%time%") do set mytime=%%a:%%b
git commit -m "Initial commit: Real3D Flipbook for Netlify deployment - %mydate% %mytime%"

REM Set main branch
echo 6. Setting main branch...
git branch -M main

REM Push to GitHub
echo 7. Pushing ke GitHub...
echo    Anda mungkin perlu memasukkan kredensial GitHub...
echo.

git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo   🎉 SUCCESS! Upload ke GitHub berhasil!
    echo ========================================
    echo.
    echo 📁 Repository URL: https://github.com/dietrichtarigan/flipbook
    echo 🌐 GitHub Pages: https://dietrichtarigan.github.io/flipbook
    echo.
    echo Langkah selanjutnya:
    echo 1. Setup Netlify auto-deployment
    echo 2. Konfigurasi custom domain ^(opsional^)
    echo 3. Aktifkan GitHub Pages ^(opsional^)
    echo.
) else (
    echo.
    echo ❌ Upload gagal!
    echo.
    echo Solusi umum:
    echo 1. Periksa koneksi internet
    echo 2. Verifikasi kredensial GitHub
    echo 3. Coba: git push --set-upstream origin main
    echo.
)

echo.
pause