$newFooterAndStyle = @"
<!-- ==========================================================================
     FINAL PRECISION LUXURY FOOTER
     ========================================================================== -->
<style>
.tym-final-footer {
    width: 100%;
    background: #111111 !important;
    padding: 70px 6% 30px !important;
    box-sizing: border-box !important;
    display: flex !important;
    flex-direction: column !important;
    gap: 0 !important;
    font-family: 'Poppins', sans-serif !important;
    position: relative;
    z-index: 100;
    margin: 0 !important;
}

.tym-final-row {
    width: 100%;
    display: grid !important;
    max-width: 1300px !important;
    margin: 0 auto !important;
    align-items: stretch !important; /* Ensure equal height for vertical dividers */
}

.tym-final-row-1, .tym-final-row-2 {
    grid-template-columns: repeat(3, 1fr) !important;
    border-bottom: 1px solid rgba(212, 175, 55, 0.2) !important;
}

.tym-final-row-1 {
    padding-bottom: 40px !important;
}

.tym-final-row-2 {
    padding: 40px 0 !important;
}

.tym-final-row-3 {
    grid-template-columns: 1fr 1fr !important;
    padding-top: 30px !important;
    align-items: center !important;
}

.tym-final-col {
    display: flex !important;
    flex-direction: column !important;
    gap: 15px !important;
    text-align: left !important;
    padding: 0 40px !important;
}

.tym-final-col-divider {
    border-right: 1px solid rgba(212, 175, 55, 0.2) !important;
}

.tym-final-row-1 .tym-final-col:first-child, .tym-final-row-2 .tym-final-col:first-child {
    padding-left: 0 !important;
}
.tym-final-row-1 .tym-final-col:last-child, .tym-final-row-2 .tym-final-col:last-child {
    padding-right: 0 !important;
}

.tym-final-logo {
    width: 60px !important;
    height: auto !important;
    object-fit: contain !important;
    margin-bottom: 10px !important;
}

.tym-final-heading {
    font-size: 15px !important;
    letter-spacing: 2px !important;
    color: #C5A059 !important;
    margin-bottom: 15px !important;
    margin-top: 0 !important;
    text-transform: uppercase !important;
    font-family: 'Cinzel', serif !important;
    text-align: left !important;
    font-weight: 600 !important;
}

.tym-final-text {
    font-size: 14.5px !important;
    line-height: 1.9 !important;
    color: #D0D0D0 !important;
    margin: 0 !important;
    text-align: left !important;
    max-width: 95% !important;
}

.tym-final-brand {
    color: #F0F0F0 !important;
    font-size: 16px !important;
    letter-spacing: 2px !important;
    margin: 0 !important;
    text-align: left !important;
    font-family: 'Cinzel', serif !important;
}

.tym-final-link {
    color: #D0D0D0 !important;
    text-decoration: none !important;
    font-size: 14.5px !important;
    line-height: 2 !important;
    width: fit-content !important;
    transition: all 0.4s ease !important;
    display: block !important;
    text-align: left !important;
}

.tym-final-link:hover {
    color: #D4AF37 !important;
    transform: translateX(4px) !important;
    text-shadow: 0px 0px 8px rgba(212, 175, 55, 0.4) !important;
}

.tym-final-icon-link {
    display: flex !important;
    align-items: center !important;
    gap: 12px !important;
}

.tym-final-copyright {
    justify-content: flex-start !important;
    padding: 0 !important;
}

.tym-final-agency {
    display: flex !important;
    flex-direction: row !important;
    align-items: center !important;
    justify-content: flex-end !important;
    gap: 20px !important;
    padding: 0 !important;
}

.tym-final-agency-title {
    font-size: 13px !important;
    font-style: italic !important;
    color: #A0A0A0 !important;
    margin: 0 !important;
}

.tym-final-agency-logo {
    width: 110px !important;
    height: auto !important;
    object-fit: contain !important;
    display: block !important;
}

.tym-final-agency-text {
    display: flex !important;
    flex-direction: column !important;
    gap: 4px !important;
    text-align: left !important;
}

.tym-final-agency-text .tym-final-text {
    font-size: 12px !important;
    line-height: 1.6 !important;
    color: #A0A0A0 !important;
}

@media (max-width: 992px) {
    .tym-final-footer {
        padding: 60px 5% 30px !important;
    }
    
    .tym-final-row {
        grid-template-columns: 1fr !important;
    }
    
    .tym-final-col {
        align-items: center !important;
        text-align: center !important;
        padding: 40px 0 !important;
    }

    .tym-final-col-divider {
        border-right: none !important;
        border-bottom: 1px solid rgba(212, 175, 55, 0.2) !important;
    }
    
    .tym-final-row-1 .tym-final-col:first-child, .tym-final-row-2 .tym-final-col:first-child {
        padding-top: 0 !important;
    }
    .tym-final-row-1 .tym-final-col:last-child, .tym-final-row-2 .tym-final-col:last-child {
        padding-bottom: 0 !important;
    }
    
    .tym-final-text, .tym-final-brand, .tym-final-heading, .tym-final-agency-text {
        text-align: center !important;
        max-width: 100% !important;
    }
    
    .tym-final-link {
        width: 100% !important;
        justify-content: center !important;
        text-align: center !important;
    }
    
    .tym-final-row-3 {
        padding-top: 30px !important;
        gap: 30px !important;
    }
    
    .tym-final-agency {
        flex-direction: column !important;
        justify-content: center !important;
        gap: 15px !important;
    }
}
</style>

<footer class="tym-final-footer">
    <div class="tym-final-row tym-final-row-1">
        <div class="tym-final-col tym-final-col-divider">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="tym-final-logo">
            <p class="tym-final-brand">TYM JEWELLERY</p>
            <p class="tym-final-text">Timeless Elegance &bull; Crafted With Grace</p>
            <p class="tym-final-text"><em>Crafted with Grace Since 2012</em></p>
        </div>
        <div class="tym-final-col tym-final-col-divider">
            <h3 class="tym-final-heading">VISIT US</h3>
            <p class="tym-final-text">458/1, madhakoil street,<br>mathur, thanjavur-614206</p>
        </div>
        <div class="tym-final-col">
            <p class="tym-final-text">Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.</p>
        </div>
    </div>
    
    <div class="tym-final-row tym-final-row-2">
        <div class="tym-final-col tym-final-col-divider">
            <h3 class="tym-final-heading">QUICK LINKS</h3>
            <a href="index.html" class="tym-final-link">Home</a>
            <a href="gallery.html" class="tym-final-link">Gallery</a>
            <a href="contact.html" class="tym-final-link">Contact</a>
            <a href="about.html" class="tym-final-link">About Us</a>
        </div>
        <div class="tym-final-col tym-final-col-divider">
            <h3 class="tym-final-heading">FOLLOW US</h3>
            <a href="#" class="tym-final-link tym-final-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                WhatsApp
            </a>
            <a href="#" class="tym-final-link tym-final-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line></svg>
                Instagram
            </a>
            <a href="#" class="tym-final-link tym-final-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                Email
            </a>
        </div>
        <div class="tym-final-col">
            <h3 class="tym-final-heading">TERMS AND CONDITIONS</h3>
            <a href="hygiene.html" class="tym-final-link">Hygiene Pledge</a>
            <a href="rental.html" class="tym-final-link">Rental Policy</a>
            <a href="terms.html" class="tym-final-link">Terms of Service</a>
            <a href="privacy.html" class="tym-final-link">Privacy Ethics</a>
        </div>
    </div>
    
    <div class="tym-final-row tym-final-row-3">
        <div class="tym-final-col tym-final-copyright">
            <p class="tym-final-text">&copy; 2026 TYM Jewellery. All Rights Reserved.</p>
        </div>
        <div class="tym-final-col tym-final-agency">
            <p class="tym-final-text tym-final-agency-title">Crafted by</p>
            <img src="assets/image/tym-agency/tym-image.jpeg" alt="Agency" class="tym-final-agency-logo">
            <div class="tym-final-agency-text">
                <p class="tym-final-text"><strong>THE YOUTH MINT</strong> - Empowering the youth, forging the future.</p>
                <a href="mailto:office.theyouthmint@gmail.com" class="tym-final-link">office.theyouthmint@gmail.com</a>
            </div>
        </div>
    </div>
</footer>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        # Remove previous ref footer
        if ($content -match '(?s)<!-- ==========================================================================\s*REFERENCE MATCH LUXURY FOOTER\s*========================================================================== -->.*?</style>\s*<footer class="tym-ref-footer">.*?</footer>') {
            $content = $content -replace '(?s)<!-- ==========================================================================\s*REFERENCE MATCH LUXURY FOOTER\s*========================================================================== -->.*?</style>\s*<footer class="tym-ref-footer">.*?</footer>', $newFooterAndStyle
        } elseif ($content -match '(?s)<footer.*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer.*?>.*?</footer>', $newFooterAndStyle
        }
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Precision Refinement Complete!"
