// Demo Configuration for Real3D Flipbook
const DemoConfig = {
    // Sample flipbook configurations
    basic: {
        container: null,
        pages: [
            { src: 'https://via.placeholder.com/400x600/FF6B6B/FFFFFF?text=Page+1', title: 'Page 1' },
            { src: 'https://via.placeholder.com/400x600/4ECDC4/FFFFFF?text=Page+2', title: 'Page 2' },
            { src: 'https://via.placeholder.com/400x600/45B7D1/FFFFFF?text=Page+3', title: 'Page 3' },
            { src: 'https://via.placeholder.com/400x600/96CEB4/FFFFFF?text=Page+4', title: 'Page 4' }
        ],
        width: 800,
        height: 600,
        autoPlay: false,
        backgroundColor: '#ffffff',
        pageMode: 'auto'
    },

    webgl: {
        container: null,
        pages: [
            { src: 'https://via.placeholder.com/400x600/FF9999/FFFFFF?text=Cover', title: 'Cover' },
            { src: 'https://via.placeholder.com/400x600/99CCFF/FFFFFF?text=Chapter+1', title: 'Chapter 1' },
            { src: 'https://via.placeholder.com/400x600/99FF99/FFFFFF?text=Chapter+2', title: 'Chapter 2' },
            { src: 'https://via.placeholder.com/400x600/FFCC99/FFFFFF?text=Back+Cover', title: 'Back Cover' }
        ],
        width: 800,
        height: 600,
        webgl: true,
        mode3d: true,
        backgroundColor: '#333333',
        lighting: true
    },

    pdf: {
        container: null,
        pdfUrl: 'https://mozilla.github.io/pdf.js/web/compressed.tracemonkey-pldi-09.pdf',
        width: 800,
        height: 600,
        enablePDF: true,
        backgroundColor: '#f0f0f0',
        toolbarButtons: ['fullscreen', 'download', 'print']
    }
};

// Demo initialization functions
const DemoMethods = {
    initBasicFlipbook: function (containerId) {
        const config = { ...DemoConfig.basic };
        config.container = document.getElementById(containerId);
        return new Real3DFlipbook(config);
    },

    initWebGLFlipbook: function (containerId) {
        const config = { ...DemoConfig.webgl };
        config.container = document.getElementById(containerId);
        return new Real3DFlipbook(config);
    },

    initPDFViewer: function (containerId) {
        const config = { ...DemoConfig.pdf };
        config.container = document.getElementById(containerId);
        return new Real3DFlipbook(config);
    },

    createCustomPages: function (count = 4) {
        const pages = [];
        const colors = ['FF6B6B', '4ECDC4', '45B7D1', '96CEB4', 'FECA57', 'FF9FF3', '54A0FF', '5F27CD'];

        for (let i = 1; i <= count; i++) {
            const color = colors[(i - 1) % colors.length];
            pages.push({
                src: `https://via.placeholder.com/400x600/${color}/FFFFFF?text=Page+${i}`,
                title: `Page ${i}`
            });
        }

        return pages;
    }
};

// Export for use in other files
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { DemoConfig, DemoMethods };
}