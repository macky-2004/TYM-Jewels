$cssBlock = @"

/* --- EMERGENCY GSD MOBILE FIXES --- */
@media (max-width: 768px) {
    /* 1. HERO FIX - Fix the image visibility */
    .hero { 
        height: 60vh !important; 
        min-height: 400px !important;
        background-position: center !important;
        background-size: cover !important;
    }
    .hero-responsive-img {
        width: 100% !important;
        height: 100% !important;
        object-fit: cover !important;
    }

    /* 2. GALLERY CARDS - Prevent overflow */
    .gallery-grid {
        display: grid !important;
        grid-template-columns: 1fr !important; /* Forces 1 column */
        gap: 15px !important;
        padding: 0 10px !important;
    }
    .item-card {
        width: 100% !important;
        margin: 0 !important;
        padding: 10px !important;
    }
    .item-card img {
        height: 200px !important;
        object-fit: cover !important;
    }

    /* 3. BOXES & SPACING FIX */
    .container {
        padding: 0 15px !important;
        width: 100% !important;
    }
    
    /* 4. NAVBAR OVERLAP FIX */
    .main-header {
        position: fixed !important;
        width: 100% !important;
        background: rgba(255,255,255,0.9) !important;
    }
}
"@

Add-Content -Path "style.css" -Value $cssBlock -Encoding UTF8
Write-Host "Emergency CSS successfully appended to style.css"
