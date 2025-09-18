@echo off
REM Build script untuk Real3D Flipbook Netlify deployment (Windows)
echo 🚀 Building Real3D Flipbook for Netlify...

REM Create build info
echo Build Time: %date% %time% > build-info.txt
echo Version: 1.0.0 >> build-info.txt

REM Verify required files exist
echo 📋 Checking required files...

set "required_files=index.html gallery.html package.json netlify.toml README.md css\flipbook.min.css js\flipbook.min.js"

for %%f in (%required_files%) do (
    if exist "%%f" (
        echo ✅ %%f exists
    ) else (
        echo ❌ %%f missing
        exit /b 1
    )
)

REM Check if demo assets exist
if exist "assets\demo" (
    echo ✅ Demo assets directory exists
) else (
    echo ⚠️  Demo assets directory missing - creating...
    mkdir assets\demo
)

REM Create .gitignore if it doesn't exist
if not exist ".gitignore" (
    echo 📝 Creating .gitignore...
    (
        echo # Dependencies
        echo node_modules/
        echo npm-debug.log*
        echo.
        echo # Build outputs  
        echo build/
        echo dist/
        echo.
        echo # Environment files
        echo .env
        echo .env.local
        echo .env.production
        echo.
        echo # Editor files
        echo .vscode/
        echo .idea/
        echo *.swp
        echo *.swo
        echo.
        echo # OS files
        echo .DS_Store
        echo Thumbs.db
        echo.
        echo # Temporary files
        echo *.tmp
        echo *.temp
        echo.
        echo # Logs
        echo *.log
    ) > .gitignore
    echo ✅ .gitignore created
)

echo 🎉 Build completed successfully!
echo 📁 Ready for Netlify deployment
echo.
echo Next steps:
echo 1. Upload folder to Netlify
echo 2. Or push to Git and connect repository  
echo 3. Your flipbook will be live!

pause