$cssBlock = @"

/* MOBILE OVERFLOW FIX & ALIGNMENT STABILIZATION */
@media (max-width: 768px) {
    body, html { width: 100%; overflow-x: hidden !important; }
    .hero { height: 70vh !important; background-size: cover !important; }
    .hero-content-wrapper { padding: 10px !important; align-items: center !important; text-align: center !important; }
    .hero-title { font-size: 2rem !important; }
    .gallery-grid { grid-template-columns: 1fr !important; gap: 15px !important; }
    .item-card { width: 90% !important; margin: 0 auto !important; }
    .container { width: 90% !important; margin: 0 auto !important; }
}

/* IMAGE SCALING */
img { max-width: 100% !important; height: auto !important; }
"@

Add-Content -Path "style.css" -Value $cssBlock -Encoding UTF8
Write-Host "CSS successfully appended to style.css"
