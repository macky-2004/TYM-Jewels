$cssBlock = @"
<style id="master-responsive-rebuild">
/* 1. GLOBAL RESPONSIVE RESET */
* { margin: 0; padding: 0; box-sizing: border-box !important; }
html, body { width: 100%; max-width: 100vw; overflow-x: hidden !important; scroll-behavior: smooth; }

/* 14. RESPONSIVE SAFETY RULES & 12. IMAGE RESPONSIVENESS */
img { max-width: 100% !important; height: auto !important; display: block; }
section, main, header, footer { width: 100% !important; max-width: 100vw !important; }
p, a, h1, h2, h3, h4, span, li { word-wrap: break-word !important; overflow-wrap: break-word !important; }

/* 4. RESPONSIVE TYPOGRAPHY SYSTEM */
h1, .hero h1, .contact-header h1, .policy-title { font-size: clamp(2rem, 5vw, 4rem) !important; line-height: 1.2 !important; }
h2, .section-header h2 { font-size: clamp(1.8rem, 4vw, 2.8rem) !important; line-height: 1.3 !important; }
h3, .concierge-card h3 { font-size: clamp(1.2rem, 3vw, 1.6rem) !important; }
p, .policy-content, .item-title, .concierge-card p { font-size: clamp(0.95rem, 1.5vw, 1.1rem) !important; line-height: 1.8 !important; }

/* 3. HERO SECTION REBUILD */
.hero {
    min-height: auto !important; height: auto !important;
    padding: clamp(120px, 15vw, 180px) 5% clamp(60px, 10vw, 100px) !important;
    display: flex !important; flex-direction: column !important; justify-content: center !important; align-items: center !important; text-align: center !important;
}
.hero::before { width: 100% !important; height: 100% !important; }

/* 5. RESPONSIVE GRID SYSTEM & 6. CARD RESPONSIVENESS */
.concierge-grid, .gallery-grid, .collection-items-grid, .principles-grid, .steps-grid, .testimonial-grid {
    display: grid !important; width: 100% !important; gap: clamp(20px, 4vw, 40px) !important;
    grid-template-columns: 1fr !important; /* Mobile First Stacking */
}
.concierge-card, .item-card, .inner-item-card, .principle-card, .step-card, .testimonial-card {
    width: 100% !important; height: auto !important; min-height: 100% !important;
    display: flex !important; flex-direction: column !important; justify-content: center !important;
}

@media (min-width: 768px) {
    /* Tablet: 2 Columns */
    .gallery-grid, .collection-items-grid, .principles-grid, .steps-grid, .testimonial-grid { grid-template-columns: repeat(2, 1fr) !important; }
}
@media (min-width: 1024px) {
    /* Desktop: Multi Columns */
    .gallery-grid, .collection-items-grid, .principles-grid, .testimonial-grid { grid-template-columns: repeat(3, 1fr) !important; }
    .steps-grid { grid-template-columns: repeat(4, 1fr) !important; }
    .concierge-grid { align-items: center !important; }
    .concierge-card { max-width: 700px !important; margin: 0 auto !important; }
}

/* 7. GALLERY SECTION FIX */
.item-card img, .inner-item-img { width: 100% !important; height: auto !important; aspect-ratio: 4/5 !important; object-fit: cover !important; }

/* 8. HEADER & NAVIGATION FIX */
@media (max-width: 768px) {
    .main-header { padding: 15px 5% !important; }
    .brand-text { font-size: clamp(1.2rem, 4vw, 1.5rem) !important; }
    .header-logo-img { width: 40px !important; height: 40px !important; }
}

/* 9. SECTION SPACING SYSTEM */
section { padding: clamp(60px, 8vw, 120px) 5% !important; }

/* 10. FOOTER RESPONSIVENESS (Mobile First) */
.tym-final-footer { padding: clamp(40px, 6vw, 80px) 5% clamp(20px, 4vw, 40px) !important; }
.tym-final-row-1, .tym-final-row-2 { grid-template-columns: 1fr !important; gap: 30px !important; }
.tym-final-col { padding: 0 !important; align-items: center !important; text-align: center !important; }
.tym-final-col-divider { border-right: none !important; border-bottom: 1px solid rgba(212, 175, 55, 0.2) !important; padding-bottom: 30px !important; }
.tym-final-row-3 { grid-template-columns: 1fr !important; gap: 20px !important; text-align: center !important; }
.tym-final-agency { flex-direction: column !important; justify-content: center !important; }

@media (min-width: 992px) {
    .tym-final-row-1, .tym-final-row-2 { grid-template-columns: repeat(3, 1fr) !important; }
    .tym-final-col { align-items: flex-start !important; text-align: left !important; padding: 0 40px !important; }
    .tym-final-col-divider { border-bottom: none !important; border-right: 1px solid rgba(212, 175, 55, 0.2) !important; padding-bottom: 0 !important; }
    .tym-final-row-1 .tym-final-col:first-child, .tym-final-row-2 .tym-final-col:first-child { padding-left: 0 !important; }
    .tym-final-row-1 .tym-final-col:last-child, .tym-final-row-2 .tym-final-col:last-child { padding-right: 0 !important; }
    .tym-final-row-3 { grid-template-columns: 1fr 1fr !important; text-align: left !important; }
    .tym-final-agency { flex-direction: row !important; justify-content: flex-end !important; }
}

/* 11. FAQ RESPONSIVENESS */
.faq-item { width: 100% !important; margin-bottom: 15px !important; }

/* 8. BUTTON RESPONSIVENESS */
.book-btn, .whatsapp-btn { display: inline-block !important; width: fit-content !important; padding: clamp(10px, 2vw, 15px) clamp(20px, 4vw, 30px) !important; font-size: clamp(0.85rem, 1.2vw, 1rem) !important; margin: 0 auto !important; }

/* POLICY PAGES FIX */
.policy-content { max-width: 800px !important; margin: 0 auto !important; padding: 0 5% clamp(60px, 8vw, 100px) !important; }
.policy-hero { padding: clamp(60px, 8vw, 100px) 5% clamp(30px, 5vw, 50px) !important; }
</style>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html", "hygiene.html", "rental.html", "terms.html", "privacy.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        
        # Remove old ultra-responsive-safety if it exists
        if ($content -match '(?s)<style id="ultra-responsive-safety">.*?</style>\s*') {
            $content = $content -replace '(?s)<style id="ultra-responsive-safety">.*?</style>\s*', ''
        }
        
        # Remove old master-responsive-rebuild if it exists
        if ($content -match '(?s)<style id="master-responsive-rebuild">.*?</style>\s*') {
            $content = $content -replace '(?s)<style id="master-responsive-rebuild">.*?</style>\s*', ''
        }
        
        # Inject the new master block right before </head>
        $content = $content -replace '(?i)</head>', "$cssBlock`n</head>"
        
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Master Responsive Rebuild Complete!"
