$responsiveCSS = @"
<style id="ultra-responsive-safety">
/* ==========================================================================
   ULTRA RESPONSIVE & OVERFLOW SAFETY OVERRIDE
   ========================================================================== */
html, body {
    max-width: 100vw !important;
    overflow-x: hidden !important;
    width: 100%;
}

* {
    box-sizing: border-box !important;
    word-wrap: break-word !important;
    overflow-wrap: break-word !important;
}

/* Protect generic images from breaking out */
img {
    max-width: 100%;
    height: auto;
}

/* Typography Line Height Safety */
p, a, span, li, h1, h2, h3, h4, h5, h6 {
    max-width: 100%;
}

/* ==========================================================================
   FOOTER RESPONSIVE BREAKPOINTS (tym-final-footer)
   ========================================================================== */
@media (max-width: 992px) {
    .tym-final-row-3 { 
        grid-template-columns: 1fr !important; 
        text-align: center !important; 
    }
    .tym-final-copyright { 
        justify-content: center !important; 
        text-align: center !important;
    }
    .tym-final-copyright .tym-final-text {
        text-align: center !important;
    }
    .tym-final-agency { 
        flex-direction: column !important; 
        justify-content: center !important; 
    }
}

@media (max-width: 768px) {
    .tym-final-footer { padding: 60px 6% 30px !important; }
    .tym-final-col { padding: 30px 0 !important; }
    .tym-final-text, .tym-final-link { font-size: 14px !important; line-height: 1.8 !important; }
}

@media (max-width: 576px) {
    .tym-final-footer { padding: 50px 5% 30px !important; }
    .tym-final-logo { width: 50px !important; }
    .tym-final-heading { font-size: 14px !important; letter-spacing: 1px !important; }
    .tym-final-text, .tym-final-link { font-size: 13.5px !important; line-height: 1.7 !important; }
}

@media (max-width: 425px) {
    .tym-final-footer { padding: 40px 5% 20px !important; }
    .tym-final-col { gap: 12px !important; padding: 25px 0 !important; }
    .tym-final-heading { margin-bottom: 10px !important; }
}

@media (max-width: 375px) {
    .tym-final-heading { font-size: 13px !important; }
    .tym-final-text, .tym-final-link { font-size: 13px !important; }
    .tym-final-agency-logo { width: 90px !important; }
}

/* ==========================================================================
   POLICY PAGES RESPONSIVE BREAKPOINTS
   ========================================================================== */
@media (max-width: 1200px) {
    .policy-title { font-size: 2.2rem !important; }
}

@media (max-width: 992px) {
    .policy-title { font-size: 2rem !important; letter-spacing: 3px !important; }
    .policy-content { padding: 0 5% 80px !important; }
}

@media (max-width: 768px) {
    .policy-hero { padding: 60px 20px 40px !important; }
    .policy-title { font-size: 1.8rem !important; letter-spacing: 2px !important; }
    .policy-subtitle { font-size: 1.2rem !important; }
    .policy-content { font-size: 1rem !important; padding: 0 5% 60px !important; }
    .policy-content ul { padding: 20px !important; }
}

@media (max-width: 576px) {
    .policy-header { padding: 20px 15px !important; }
    .policy-logo { width: 50px !important; }
    .policy-hero { padding: 50px 15px 30px !important; }
    .policy-title { font-size: 1.5rem !important; letter-spacing: 1px !important; }
    .policy-subtitle { font-size: 1.1rem !important; }
    .policy-content { font-size: 0.95rem !important; }
}

@media (max-width: 425px) {
    .policy-title { font-size: 1.3rem !important; letter-spacing: 0px !important; }
    .policy-subtitle { font-size: 1rem !important; }
    .policy-content ul li { font-size: 0.9rem !important; padding-left: 20px !important; }
    .policy-content ul li::before { font-size: 1rem !important; }
}
</style>
</head>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html", "hygiene.html", "rental.html", "terms.html", "privacy.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        
        # Remove old injection if it exists so we don't duplicate
        if ($content -match '(?s)<style id="ultra-responsive-safety">.*?</style>\s*</head>') {
            $content = $content -replace '(?s)<style id="ultra-responsive-safety">.*?</style>\s*</head>', '</head>'
        }
        
        # Inject the responsive block right before </head>
        $content = $content -replace '(?i)</head>', $responsiveCSS
        
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Responsive Overhaul Complete!"
