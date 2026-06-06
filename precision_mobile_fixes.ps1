$cssBlock = @"
<style id="mobile-only-fixes">
/* ==========================================================================
   PRECISION RESPONSIVENESS FIX MODE (NO DESKTOP ALTERATIONS)
   ========================================================================== */

/* GLOBAL SAFETY */
html, body {
    max-width: 100vw;
    overflow-x: hidden !important;
}
img {
    max-width: 100%;
    height: auto;
}
* {
    word-wrap: break-word;
    overflow-wrap: break-word;
}

/* ==========================================================================
   MOBILE & TABLET FIXES ONLY (Max 992px)
   ========================================================================== */
@media (max-width: 992px) {
    /* FOOTER STACKING FIX */
    .tym-final-row-1, .tym-final-row-2, .tym-final-row-3 {
        grid-template-columns: 1fr !important;
        text-align: center !important;
        gap: 30px !important;
    }
    .tym-final-col {
        align-items: center !important;
        padding: 0 15px !important;
        text-align: center !important;
    }
    .tym-final-col-divider {
        border-right: none !important;
        border-bottom: 1px solid rgba(212, 175, 55, 0.2) !important;
        padding-bottom: 30px !important;
    }
    .tym-final-agency {
        flex-direction: column !important;
        justify-content: center !important;
    }
    .tym-final-copyright {
        justify-content: center !important;
    }
}

@media (max-width: 768px) {
    /* HERO MOBILE VISIBILITY FIX */
    .hero {
        height: auto !important;
        min-height: 100vh !important;
        padding: 120px 20px 80px !important;
        display: flex !important;
        flex-direction: column !important;
        justify-content: center !important;
    }
    .hero::before, .hero::after {
        height: 100% !important; /* Ensure overlays do not crop */
    }
    
    /* PREVENT HEADING COLLISION */
    .hero h1 {
        font-size: 2.5rem !important; 
        line-height: 1.2 !important;
    }
    .section-header h2 {
        font-size: 2rem !important;
    }
    
    /* GALLERY & CARD STACKING FIX */
    .concierge-grid, .gallery-grid, .collection-items-grid, .principles-grid, .steps-grid, .testimonial-grid {
        grid-template-columns: 1fr !important; 
        gap: 30px !important;
    }
    .item-card, .inner-item-card, .concierge-card, .principle-card, .step-card {
        width: 100% !important;
        height: auto !important;
    }
    
    /* PREVENT HEADER OVERLAP */
    .main-header {
        padding: 15px 20px !important;
    }
    
    /* POLICY PAGES COMPRESSION FIX */
    .policy-content {
        padding: 0 20px 60px !important;
    }
    .policy-hero {
        padding: 80px 20px 40px !important;
    }
    .policy-title {
        font-size: 1.8rem !important;
    }
}

@media (max-width: 425px) {
    /* EXTREME SMALL SCREEN SAFETY */
    .hero h1 { font-size: 2rem !important; }
    .tym-final-footer { padding: 40px 5% 20px !important; }
    .policy-title { font-size: 1.5rem !important; }
}
</style>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html", "hygiene.html", "rental.html", "terms.html", "privacy.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        
        # Strip out the previous overly aggressive master block
        if ($content -match '(?s)<style id="master-responsive-rebuild">.*?</style>\s*') {
            $content = $content -replace '(?s)<style id="master-responsive-rebuild">.*?</style>\s*', ''
        }
        
        # Inject the precision mobile-only block
        $content = $content -replace '(?i)</head>', "`n$cssBlock`n</head>"
        
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Precision Responsiveness Fix Applied (Desktop Protected)!"
