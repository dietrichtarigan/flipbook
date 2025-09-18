# Real3D Flipbook - Netlify Deployment

A static version of the Real3D Flipbook WordPress plugin, optimized for deployment on Netlify.

## Features

- 📖 Interactive 3D flipbook viewer
- 📄 PDF document support
- 🎮 WebGL-powered 3D effects
- 📱 Responsive design
- ⚡ Optimized for static hosting

## Quick Start

### Local Development

1. Install dependencies:
```bash
npm install
```

2. Start development server:
```bash
npm run dev
```

3. Open http://localhost:3000 in your browser

### Netlify Deployment

#### Option 1: Drag & Drop
1. Build the project: `npm run build`
2. Drag the entire folder to Netlify's deploy interface
3. Your site will be live instantly!

#### Option 2: Git Integration
1. Push this folder to a Git repository
2. Connect the repository to Netlify
3. Set build command: `npm run build`
4. Set publish directory: `.` (root)
5. Deploy!

#### Option 3: Netlify CLI
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Login to Netlify
netlify login

# Deploy to Netlify
netlify deploy --prod --dir=.
```

## Configuration

### Environment Variables (Optional)
You can set these in Netlify's environment variables:

- `NODE_VERSION`: Node.js version (default: 18)
- `NPM_VERSION`: npm version (optional)

### Custom Domain
1. Go to your Netlify site dashboard
2. Navigate to Domain management
3. Add your custom domain
4. Configure DNS settings

## File Structure

```
flipbook/
├── index.html          # Main demo page
├── package.json        # Dependencies and scripts
├── netlify.toml        # Netlify configuration
├── assets/             # Images, PDFs, and other assets
├── css/                # Stylesheets
├── js/                 # JavaScript files
└── includes/           # PHP files (for reference only)
```

## Usage

### Basic Flipbook
```javascript
const flipbook = new Real3DFlipbook({
    container: document.getElementById('flipbook'),
    pages: [
        {src: 'assets/images/page1.jpg', title: 'Page 1'},
        {src: 'assets/images/page2.jpg', title: 'Page 2'}
    ],
    width: 800,
    height: 600
});
```

### PDF Viewer
```javascript
const pdfViewer = new Real3DFlipbook({
    container: document.getElementById('pdf-viewer'),
    pdfUrl: 'assets/document.pdf',
    enablePDF: true
});
```

### WebGL 3D Mode
```javascript
const flipbook3D = new Real3DFlipbook({
    container: document.getElementById('flipbook-3d'),
    pages: [...],
    webgl: true,
    mode3d: true
});
```

## Customization

### Adding Your Content
1. Replace images in `assets/images/`
2. Add PDF files to `assets/`
3. Update page configurations in `index.html`

### Styling
- Modify `css/flipbook.css` for flipbook styling
- Update styles in `index.html` for page layout

### Adding Features
- Include additional JavaScript files from `js/` folder
- Reference `includes/Real3DFlipbook.php` for available options

## Performance Optimization

- All CSS and JS files are minified
- Images are optimized for web
- Caching headers configured in `netlify.toml`
- Lazy loading implemented for large PDFs

## Browser Support

- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+
- Mobile browsers with WebGL support

## Troubleshooting

### PDF Not Loading
- Ensure PDF files are in `assets/` folder
- Check browser console for CORS errors
- Verify PDF file permissions

### 3D Mode Issues
- Check WebGL support: `chrome://gpu/`
- Ensure hardware acceleration is enabled
- Try fallback to 2D mode

### Performance Issues
- Reduce image sizes
- Enable gzip compression in Netlify
- Use CDN for large assets

## License

This is a commercial WordPress plugin. Ensure you have proper licensing for deployment.

## Support

For technical issues with the original plugin, contact the plugin authors.
For Netlify deployment issues, check Netlify documentation or open an issue in this repository.

## Version

Current version: 4.9.5 (based on WordPress plugin version)