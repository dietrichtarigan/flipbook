# 🚀 Panduan Upload ke GitHub Repository

## Repository Target
**https://github.com/dietrichtarigan/flipbook**

## 📋 Langkah-langkah Upload

### 1. Persiapan Git (Jika belum install Git)
```bash
# Download Git dari: https://git-scm.com/downloads
# Install Git dengan setting default
```

### 2. Konfigurasi Git (First time setup)
```bash
git config --global user.name "Dietrich Tarigan"
git config --global user.email "your-email@example.com"
```

### 3. Upload ke Repository

#### Opsi A: Command Line (Recommended)
```bash
# 1. Masuk ke folder flipbook
cd "C:\codecanyon-6942587-real3d-flipbook-wordpress-plugin\flipbook"

# 2. Initialize Git repository
git init

# 3. Add remote repository
git remote add origin https://github.com/dietrichtarigan/flipbook.git

# 4. Add all files
git add .

# 5. Commit files
git commit -m "Initial commit: Real3D Flipbook for Netlify deployment"

# 6. Push to GitHub
git branch -M main
git push -u origin main
```

#### Opsi B: GitHub Desktop (GUI)
1. Download dan install GitHub Desktop
2. Login dengan akun GitHub Anda
3. Klik "Add an Existing Repository from your hard drive"
4. Pilih folder flipbook
5. Publish repository ke GitHub

#### Opsi C: VS Code (Jika menggunakan VS Code)
1. Buka folder flipbook di VS Code
2. Buka Source Control panel (Ctrl+Shift+G)
3. Klik "Initialize Repository"
4. Add remote: `https://github.com/dietrichtarigan/flipbook.git`
5. Commit dan push files

### 4. Verifikasi Upload
- Buka https://github.com/dietrichtarigan/flipbook
- Pastikan semua file sudah terupload
- Check file structure sesuai dengan project

## 🌐 Auto Deploy ke Netlify via GitHub

### Setup Netlify dengan GitHub Integration:

1. **Login ke Netlify**
   - Buka https://netlify.com
   - Login dengan akun GitHub

2. **Connect Repository**
   - Klik "New site from Git"
   - Pilih GitHub
   - Pilih repository: `dietrichtarigan/flipbook`

3. **Build Settings**
   ```
   Build command: npm run build
   Publish directory: .
   ```

4. **Deploy**
   - Klik "Deploy site"
   - Netlify akan otomatis build dan deploy
   - Setiap push ke GitHub akan trigger auto-deploy

### Custom Domain (Opsional)
```
Site settings → Domain management → Add custom domain
```

## 📁 File Structure yang Akan Diupload

```
flipbook/
├── .gitignore                  # Git ignore rules
├── README.md                   # Project documentation
├── DEPLOY_GUIDE.md            # Deployment guide (Indonesian)
├── GITHUB_UPLOAD.md           # This file
├── package.json               # NPM configuration
├── netlify.toml              # Netlify configuration
├── build.bat                 # Windows build script
├── index.html                # Main demo page
├── gallery.html              # Gallery page
├── assets/                   # Assets directory
│   ├── demo/                 # Demo configurations
│   ├── images/               # Images
│   ├── mp3/                  # Audio files
│   └── cmaps/                # PDF character maps
├── css/                      # Stylesheets
├── js/                       # JavaScript files
└── includes/                 # PHP files (reference)
```

## 🔧 Update Repository Info

Package.json sudah diupdate dengan:
```json
{
  "repository": {
    "type": "git", 
    "url": "https://github.com/dietrichtarigan/flipbook.git"
  },
  "homepage": "https://dietrichtarigan.github.io/flipbook"
}
```

## ⚡ Quick Commands

### Clone repository (untuk download nanti):
```bash
git clone https://github.com/dietrichtarigan/flipbook.git
```

### Update repository (untuk perubahan di masa depan):
```bash
git add .
git commit -m "Update description"
git push origin main
```

### Create new branch (untuk experimental features):
```bash
git checkout -b feature/new-flipbook-style
git push -u origin feature/new-flipbook-style
```

## 🎯 Next Steps After Upload

1. ✅ Verify files uploaded to GitHub
2. ✅ Setup Netlify auto-deployment  
3. ✅ Test live website functionality
4. ✅ Configure custom domain (if needed)
5. ✅ Setup GitHub Pages (alternative hosting)

## 🆘 Troubleshooting

### Authentication Issues:
```bash
# Use personal access token instead of password
# Generate token: GitHub → Settings → Developer settings → Personal access tokens
```

### Large File Issues:
```bash
# Remove large files from git if needed:
git rm --cached path/to/large/file
echo "path/to/large/file" >> .gitignore
```

### Push Rejected:
```bash
# Force push (use carefully):
git push --force-with-lease origin main
```

---

## 🎉 Selamat!

Setelah upload selesai, repository Anda akan tersedia di:
- **GitHub**: https://github.com/dietrichtarigan/flipbook
- **Netlify** (auto-deploy): Will be provided after setup
- **GitHub Pages**: https://dietrichtarigan.github.io/flipbook

Project Real3D Flipbook Anda siap untuk di-share dan di-deploy! 🚀