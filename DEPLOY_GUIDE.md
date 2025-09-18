# Panduan Deploy ke Netlify - Real3D Flipbook

## 🚀 Cara Deploy Cepat

### Metode 1: Drag & Drop (Paling Mudah)
1. **Persiapan File**
   ```bash
   # Masuk ke folder flipbook
   cd flipbook
   
   # Install dependencies (opsional untuk testing lokal)
   npm install
   ```

2. **Deploy ke Netlify**
   - Buka [netlify.com](https://netlify.com)
   - Login atau daftar akun gratis
   - Drag & drop seluruh folder `flipbook` ke area deploy
   - Website langsung live! 🎉

### Metode 2: Git Integration
1. **Upload ke GitHub**
   ```bash
   git init
   git add .
   git commit -m "Real3D Flipbook initial commit"
   git branch -M main
   git remote add origin https://github.com/username/flipbook-demo.git
   git push -u origin main
   ```

2. **Connect ke Netlify**
   - Login ke Netlify
   - Klik "New site from Git"
   - Pilih repository GitHub
   - Build command: `npm run build`
   - Publish directory: `.`
   - Deploy!

### Metode 3: Netlify CLI
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Login
netlify login

# Deploy
netlify deploy --prod --dir=.
```

## ⚙️ Konfigurasi

### Environment Variables
Tidak ada environment variables wajib, tetapi bisa menambahkan:
- `NODE_VERSION=18`
- `NPM_VERSION=latest`

### Domain Kustom
1. Beli domain (Namecheap, GoDaddy, dll)
2. Di Netlify Dashboard → Domain management
3. Add custom domain
4. Update DNS settings sesuai instruksi

## 📁 Struktur File

```
flipbook/
├── index.html              # Halaman utama
├── gallery.html            # Galeri demo
├── package.json            # Dependencies
├── netlify.toml            # Konfigurasi Netlify
├── README.md               # Dokumentasi
├── DEPLOY_GUIDE.md         # Panduan ini
├── assets/
│   ├── demo/               # File demo
│   ├── images/             # Gambar
│   └── mp3/                # Audio
├── css/                    # Stylesheet
├── js/                     # JavaScript
└── includes/               # File PHP (referensi)
```

## 🔧 Customization

### Mengganti Konten
1. **Gambar Halaman**
   ```javascript
   // Di index.html, update bagian ini:
   pages: [
       {src: 'assets/images/halaman1.jpg', title: 'Halaman 1'},
       {src: 'assets/images/halaman2.jpg', title: 'Halaman 2'}
   ]
   ```

2. **PDF Files**
   ```javascript
   // Untuk PDF viewer:
   pdfUrl: 'assets/dokumen-saya.pdf'
   ```

3. **Styling**
   - Edit `index.html` untuk layout
   - Modifikasi `css/flipbook.css` untuk styling flipbook
   - Tambah CSS kustom di `assets/demo/demo-styles.css`

### Menambah Fitur
```javascript
// Contoh fitur tambahan
const flipbook = new Real3DFlipbook({
    container: document.getElementById('flipbook'),
    pages: [...],
    // Opsi tambahan:
    toolbar: true,              // Tampilkan toolbar
    downloadBtn: true,          // Tombol download
    printBtn: true,             // Tombol print
    shareBtn: true,             // Tombol share
    fullscreenBtn: true,        // Tombol fullscreen
    zoomBtn: true,              // Tombol zoom
    autoPlay: true,             // Auto flip pages
    autoPlaySpeed: 3000,        // 3 detik per halaman
    sound: 'assets/mp3/flip.mp3' // Suara flip
});
```

## 📱 Mobile Optimization

Website sudah responsive, tetapi bisa dioptimalkan lebih lanjut:

### PWA (Progressive Web App)
1. Tambah `manifest.json`:
```json
{
    "name": "Real3D Flipbook",
    "short_name": "Flipbook",
    "start_url": "/",
    "display": "standalone",
    "background_color": "#ffffff",
    "theme_color": "#007cba",
    "icons": [
        {
            "src": "icon-192.png",
            "sizes": "192x192",
            "type": "image/png"
        }
    ]
}
```

2. Tambah Service Worker untuk offline support

### Touch Gestures
```javascript
// Sudah ada di flipbook.swipe.js
// Gesture untuk mobile:
// - Swipe left/right: Ganti halaman
// - Pinch to zoom: Zoom in/out
// - Double tap: Toggle zoom
```

## 🎯 Performance Tips

### Optimasi Gambar
```bash
# Compress images sebelum upload
# Tools online: TinyPNG, ImageOptim
# Atau gunakan command line:
imagemin assets/images/*.jpg --out-dir=assets/images/optimized
```

### Lazy Loading
```javascript
// Update konfigurasi flipbook:
{
    lazyLoad: true,           // Load halaman saat dibutuhkan
    preloadPages: 2,          // Preload 2 halaman sebelumnya
    maxTextureSize: 2048      // Batasi ukuran texture
}
```

### CDN Setup
Di `netlify.toml`:
```toml
[[headers]]
  for = "*.jpg"
  [headers.values]
    Cache-Control = "public, max-age=31536000"
    
[[headers]]
  for = "*.js"
  [headers.values]
    Cache-Control = "public, max-age=31536000"
```

## 🐛 Troubleshooting

### PDF Tidak Muncul
```javascript
// Pastikan PDF.js worker tersedia:
pdfjsLib.GlobalWorkerOptions.workerSrc = 'js/libs/pdf.worker.min.js';
```

### WebGL Error
```javascript
// Fallback untuk browser tanpa WebGL:
if (!gl || gl.isContextLost()) {
    // Gunakan mode 2D
    webgl: false
}
```

### CORS Issues
Di `netlify.toml`:
```toml
[[headers]]
  for = "/*"
  [headers.values]
    Access-Control-Allow-Origin = "*"
```

## 📊 Analytics

### Google Analytics
```html
<!-- Tambah di <head> -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_MEASUREMENT_ID');
</script>
```

### Netlify Analytics
- Aktifkan di Netlify Dashboard
- Lihat statistik pengunjung
- Monitor performance

## 🔒 Security

### HTTPS
- Netlify otomatis mengaktifkan HTTPS
- Sertifikat SSL gratis dari Let's Encrypt

### Content Security Policy
Di `netlify.toml`:
```toml
[[headers]]
  for = "/*"
  [headers.values]
    Content-Security-Policy = "default-src 'self'; img-src 'self' data: https:; script-src 'self' 'unsafe-inline' 'unsafe-eval'"
```

## 💰 Upgrade Options

### Netlify Pro Features
- Form handling
- Identity/authentication
- Functions
- Analytics
- Branch previews

### Custom Integrations
- Database integration (Airtable, Notion)
- E-commerce (Stripe, PayPal)
- CMS integration (Contentful, Sanity)

## 📞 Support

- **Netlify Issues**: [docs.netlify.com](https://docs.netlify.com)
- **Plugin Issues**: Contact plugin author
- **Custom Development**: Hire developer

---

✅ **Checklist Deploy:**
- [ ] File sudah di folder flipbook
- [ ] package.json exists
- [ ] netlify.toml configured  
- [ ] Assets optimized
- [ ] Testing lokal berhasil
- [ ] Deploy ke Netlify
- [ ] Domain setup (opsional)
- [ ] Analytics setup (opsional)

🎉 **Selamat! Website flipbook Anda sudah live di Netlify!**