#!/bin/bash

# Build script untuk Real3D Flipbook Netlify deployment
echo "🚀 Building Real3D Flipbook for Netlify..."

# Create build info
echo "Build Time: $(date)" > build-info.txt
echo "Version: 1.0.0" >> build-info.txt

# Verify required files exist
echo "📋 Checking required files..."

required_files=(
    "index.html"
    "gallery.html" 
    "package.json"
    "netlify.toml"
    "README.md"
    "css/flipbook.min.css"
    "js/flipbook.min.js"
)

for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file exists"
    else
        echo "❌ $file missing"
        exit 1
    fi
done

# Check if demo assets exist
if [ -d "assets/demo" ]; then
    echo "✅ Demo assets directory exists"
else
    echo "⚠️  Demo assets directory missing - creating..."
    mkdir -p assets/demo
fi

# Validate HTML files
echo "🔍 Validating HTML files..."
if command -v tidy &> /dev/null; then
    for html_file in *.html; do
        if tidy -q -e "$html_file"; then
            echo "✅ $html_file is valid"
        else
            echo "⚠️  $html_file has validation warnings"
        fi
    done
else
    echo "⚠️  HTML Tidy not available, skipping validation"
fi

# Create .gitignore if it doesn't exist
if [ ! -f ".gitignore" ]; then
    echo "📝 Creating .gitignore..."
    cat > .gitignore << EOL
# Dependencies
node_modules/
npm-debug.log*

# Build outputs  
build/
dist/

# Environment files
.env
.env.local
.env.production

# Editor files
.vscode/
.idea/
*.swp
*.swo

# OS files
.DS_Store
Thumbs.db

# Temporary files
*.tmp
*.temp

# Logs
*.log
EOL
    echo "✅ .gitignore created"
fi

echo "🎉 Build completed successfully!"
echo "📁 Ready for Netlify deployment"
echo ""
echo "Next steps:"
echo "1. Upload folder to Netlify"
echo "2. Or push to Git and connect repository"
echo "3. Your flipbook will be live!"