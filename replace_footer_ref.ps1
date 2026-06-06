$newFooterAndStyle = @"
<!-- ==========================================================================
     REFERENCE MATCH LUXURY FOOTER
     ========================================================================== -->
<style>
.tym-ref-footer {
    width: 100%;
    background: #111111 !important;
    padding: 120px 8% 50px !important;
    box-sizing: border-box !important;
    display: flex !important;
    flex-direction: column !important;
    gap: 80px !important;
    font-family: 'Poppins', sans-serif !important;
    position: relative;
    z-index: 100;
    margin: 0 !important;
}

.tym-ref-row {
    width: 100%;
    display: grid !important;
    max-width: 1400px !important;
    margin: 0 auto !important;
    align-items: start !important;
}

.tym-ref-row-1, .tym-ref-row-2 {
    grid-template-columns: repeat(3, 1fr) !important;
    gap: 0 !important;
}

.tym-ref-col-divider {
    border-right: 1px solid rgba(212, 175, 55, 0.15) !important;
}

.tym-ref-col {
    display: flex !important;
    flex-direction: column !important;
    gap: 20px !important;
    text-align: left !important;
    padding: 0 50px !important;
}

.tym-ref-row-1 .tym-ref-col:first-child, .tym-ref-row-2 .tym-ref-col:first-child {
    padding-left: 0 !important;
}
.tym-ref-row-1 .tym-ref-col:last-child, .tym-ref-row-2 .tym-ref-col:last-child {
    padding-right: 0 !important;
}

.tym-ref-logo {
    width: 55px !important;
    height: auto !important;
    object-fit: contain !important;
    margin-bottom: 10px !important;
}

.tym-ref-heading {
    font-size: 14px !important;
    letter-spacing: 2px !important;
    color: #C5A059 !important;
    margin-bottom: 15px !important;
    margin-top: 0 !important;
    text-transform: uppercase !important;
    font-family: 'Cinzel', serif !important;
    text-align: left !important;
    font-weight: 600 !important;
}

.tym-ref-text {
    font-size: 13px !important;
    line-height: 2 !important;
    color: #B0B0B0 !important;
    margin: 0 !important;
    text-align: left !important;
    max-width: 90% !important;
}

.tym-ref-brand {
    color: #E8E8E8 !important;
    font-size: 15px !important;
    letter-spacing: 2px !important;
    margin: 0 !important;
    text-align: left !important;
    font-family: 'Cinzel', serif !important;
}

.tym-ref-link {
    color: #B0B0B0 !important;
    text-decoration: none !important;
    font-size: 13px !important;
    line-height: 2.5 !important;
    width: fit-content !important;
    transition: all 0.5s ease !important;
    display: block !important;
    text-align: left !important;
}

.tym-ref-link:hover {
    color: #D4AF37 !important;
    transform: translateX(4px) !important;
    text-shadow: 0px 0px 10px rgba(212, 175, 55, 0.3) !important;
}

.tym-ref-icon-link {
    display: flex !important;
    align-items: center !important;
    gap: 15px !important;
}

.tym-ref-row-3 {
    grid-template-columns: 1fr 1fr !important;
    border-top: 1px solid rgba(255, 255, 255, 0.05) !important;
    padding-top: 50px !important;
    align-items: center !important;
}

.tym-ref-copyright {
    justify-content: flex-start !important;
    padding: 0 !important;
}

.tym-ref-agency {
    display: flex !important;
    flex-direction: row !important;
    align-items: center !important;
    justify-content: flex-end !important;
    gap: 25px !important;
    padding: 0 !important;
}

.tym-ref-agency-title {
    font-size: 12px !important;
    font-style: italic !important;
    color: #888888 !important;
    margin: 0 !important;
}

.tym-ref-agency-logo {
    width: 120px !important;
    height: auto !important;
    object-fit: contain !important;
    display: block !important;
}

.tym-ref-agency-text {
    display: flex !important;
    flex-direction: column !important;
    gap: 4px !important;
    text-align: left !important;
}

.tym-ref-agency-text .tym-ref-text {
    font-size: 11px !important;
    line-height: 1.6 !important;
    color: #888888 !important;
}

@media (max-width: 992px) {
    .tym-ref-footer {
        padding: 80px 6% 50px !important;
        gap: 60px !important;
    }
    
    .tym-ref-row {
        grid-template-columns: 1fr !important;
        gap: 0 !important;
    }
    
    .tym-ref-col {
        align-items: center !important;
        text-align: center !important;
        padding: 40px 0 !important;
    }

    .tym-ref-col-divider {
        border-right: none !important;
        border-bottom: 1px solid rgba(212, 175, 55, 0.15) !important;
    }
    
    .tym-ref-row-1 .tym-ref-col:first-child, .tym-ref-row-2 .tym-ref-col:first-child {
        padding-top: 0 !important;
    }
    .tym-ref-row-1 .tym-ref-col:last-child, .tym-ref-row-2 .tym-ref-col:last-child {
        padding-bottom: 0 !important;
    }
    
    .tym-ref-text, .tym-ref-brand, .tym-ref-heading, .tym-ref-agency-text {
        text-align: center !important;
        max-width: 100% !important;
    }
    
    .tym-ref-link {
        width: 100% !important;
        justify-content: center !important;
        text-align: center !important;
    }
    
    .tym-ref-row-3 {
        padding-top: 40px !important;
        gap: 30px !important;
    }
    
    .tym-ref-agency {
        flex-direction: column !important;
        justify-content: center !important;
        gap: 20px !important;
    }
}
</style>

<footer class="tym-ref-footer">
    <div class="tym-ref-row tym-ref-row-1">
        <div class="tym-ref-col tym-ref-col-divider">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="tym-ref-logo">
            <p class="tym-ref-brand">TYM JEWELLERY</p>
            <p class="tym-ref-text">Timeless Elegance &bull; Crafted With Grace</p>
            <p class="tym-ref-text"><em>Crafted with Grace Since 2012</em></p>
        </div>
        <div class="tym-ref-col tym-ref-col-divider">
            <h3 class="tym-ref-heading">VISIT US</h3>
            <p class="tym-ref-text">458/1, madhakoil street,<br>mathur, thanjavur-614206</p>
        </div>
        <div class="tym-ref-col">
            <p class="tym-ref-text">Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.</p>
        </div>
    </div>
    
    <div class="tym-ref-row tym-ref-row-2">
        <div class="tym-ref-col tym-ref-col-divider">
            <h3 class="tym-ref-heading">QUICK LINKS</h3>
            <a href="index.html" class="tym-ref-link">Home</a>
            <a href="gallery.html" class="tym-ref-link">Gallery</a>
            <a href="contact.html" class="tym-ref-link">Contact</a>
            <a href="about.html" class="tym-ref-link">About Us</a>
        </div>
        <div class="tym-ref-col tym-ref-col-divider">
            <h3 class="tym-ref-heading">FOLLOW US</h3>
            <a href="#" class="tym-ref-link tym-ref-icon-link">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                WhatsApp
            </a>
            <a href="#" class="tym-ref-link tym-ref-icon-link">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line></svg>
                Instagram
            </a>
            <a href="#" class="tym-ref-link tym-ref-icon-link">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                Email
            </a>
        </div>
        <div class="tym-ref-col">
            <h3 class="tym-ref-heading">TERMS AND CONDITIONS</h3>
            <a href="hygiene.html" class="tym-ref-link">Hygiene Pledge</a>
            <a href="rental.html" class="tym-ref-link">Rental Policy</a>
            <a href="terms.html" class="tym-ref-link">Terms of Service</a>
            <a href="privacy.html" class="tym-ref-link">Privacy Ethics</a>
        </div>
    </div>
    
    <div class="tym-ref-row tym-ref-row-3">
        <div class="tym-ref-col tym-ref-copyright">
            <p class="tym-ref-text">&copy; 2026 TYM Jewellery. All Rights Reserved.</p>
        </div>
        <div class="tym-ref-col tym-ref-agency">
            <p class="tym-ref-text tym-ref-agency-title">Crafted by</p>
            <img src="assets/image/tym-agency/tym-logo.jpeg" alt="Agency" class="tym-ref-agency-logo">
            <div class="tym-ref-agency-text">
                <p class="tym-ref-text"><strong>THE YOUTH MINT</strong> - Empowering the youth, forging the future.</p>
                <a href="mailto:office.theyouthmint@gmail.com" class="tym-ref-link">office.theyouthmint@gmail.com</a>
            </div>
        </div>
    </div>
</footer>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        # Remove the previous elite footer
        if ($content -match '(?s)<!-- ==========================================================================\s*ISOLATED LUXURY FOOTER \(HTML \+ CSS\)\s*========================================================================== -->.*?</style>\s*<footer class="tym-elite-footer">.*?</footer>') {
            $content = $content -replace '(?s)<!-- ==========================================================================\s*ISOLATED LUXURY FOOTER \(HTML \+ CSS\)\s*========================================================================== -->.*?</style>\s*<footer class="tym-elite-footer">.*?</footer>', $newFooterAndStyle
        } elseif ($content -match '(?s)<footer.*?>.*?</footer>') {
            # Strip previous footers (if missed) and replace with new block
            $content = $content -replace '(?s)<footer.*?>.*?</footer>', $newFooterAndStyle
        }
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Reference Match Footer Rebuild Complete!"
