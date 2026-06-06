$newFooterAndStyle = @"
<!-- ==========================================================================
     ISOLATED LUXURY FOOTER (HTML + CSS)
     ========================================================================== -->
<style>
.tym-elite-footer {
    width: 100%;
    background: #141414 !important;
    padding: 100px 10% 40px !important;
    box-sizing: border-box !important;
    display: flex !important;
    flex-direction: column !important;
    gap: 70px !important;
    font-family: 'Poppins', sans-serif !important;
    position: relative;
    z-index: 100;
    margin: 0 !important;
    float: none !important;
}

.tym-elite-row {
    width: 100%;
    display: grid !important;
    gap: 60px !important;
    max-width: 1300px !important;
    margin: 0 auto !important;
    align-items: start !important;
}

.tym-elite-row-1, .tym-elite-row-2 {
    grid-template-columns: repeat(3, 1fr) !important;
}

.tym-elite-col {
    display: flex !important;
    flex-direction: column !important;
    gap: 16px !important;
    text-align: left !important;
}

.tym-elite-logo {
    width: 70px !important;
    height: auto !important;
    object-fit: contain !important;
    margin-bottom: 5px !important;
}

.tym-elite-footer h3 {
    font-size: 15px !important;
    letter-spacing: 2px !important;
    color: #D4AF37 !important;
    margin-bottom: 12px !important;
    margin-top: 0 !important;
    text-transform: uppercase !important;
    font-family: 'Cinzel', serif !important;
    text-align: left !important;
}

.tym-elite-text {
    font-size: 14px !important;
    line-height: 1.9 !important;
    color: #C8C8C8 !important;
    margin: 0 !important;
    text-align: left !important;
}

.tym-elite-brand {
    color: #E8E8E8 !important;
    font-size: 15px !important;
    letter-spacing: 1px !important;
    margin: 0 !important;
    text-align: left !important;
}

.tym-elite-link {
    color: #C8C8C8 !important;
    text-decoration: none !important;
    font-size: 14px !important;
    line-height: 2.2 !important;
    width: fit-content !important;
    transition: all 0.4s ease !important;
    display: block !important;
    text-align: left !important;
}

.tym-elite-link:hover {
    color: #D4AF37 !important;
    transform: translateX(5px) !important;
    text-shadow: 0px 0px 8px rgba(212, 175, 55, 0.4) !important;
}

.tym-elite-icon-link {
    display: flex !important;
    align-items: center !important;
    gap: 12px !important;
}

.tym-elite-row-3 {
    grid-template-columns: 1fr 1fr !important;
    border-top: 1px solid rgba(255, 255, 255, 0.08) !important;
    padding-top: 40px !important;
    align-items: center !important;
}

.tym-elite-copyright {
    justify-content: center !important;
}

.tym-elite-agency {
    display: flex !important;
    flex-direction: row !important;
    align-items: center !important;
    justify-content: flex-end !important;
    gap: 20px !important;
}

.tym-elite-agency-title {
    font-size: 13px !important;
    font-style: italic !important;
    color: #A0A0A0 !important;
    margin: 0 !important;
}

.tym-elite-agency-logo {
    width: 140px !important;
    height: auto !important;
    object-fit: contain !important;
    display: block !important;
}

.tym-elite-agency-text {
    display: flex !important;
    flex-direction: column !important;
    gap: 2px !important;
    text-align: left !important;
}

.tym-elite-agency-text .tym-elite-text {
    font-size: 12px !important;
    line-height: 1.6 !important;
}

@media (max-width: 992px) {
    .tym-elite-footer {
        padding: 70px 6% 40px !important;
        gap: 50px !important;
    }
    
    .tym-elite-row {
        grid-template-columns: 1fr !important;
        text-align: center !important;
        gap: 40px !important;
    }
    
    .tym-elite-col, .tym-elite-text, .tym-elite-brand, .tym-elite-link, .tym-elite-footer h3 {
        align-items: center !important;
        text-align: center !important;
    }
    
    .tym-elite-link {
        width: 100% !important;
        justify-content: center !important;
    }
    
    .tym-elite-row-3 {
        padding-top: 30px !important;
        gap: 30px !important;
    }
    
    .tym-elite-agency {
        flex-direction: column !important;
        justify-content: center !important;
        gap: 15px !important;
    }
    
    .tym-elite-agency-text {
        align-items: center !important;
    }
}
</style>

<footer class="tym-elite-footer">
    <div class="tym-elite-row tym-elite-row-1">
        <div class="tym-elite-col">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="tym-elite-logo">
            <p class="tym-elite-brand"><strong>TYM JEWELLERY</strong></p>
            <p class="tym-elite-text">Timeless Elegance &bull; Crafted With Grace</p>
            <p class="tym-elite-text"><em>Crafted with Grace Since 2012</em></p>
        </div>
        <div class="tym-elite-col">
            <h3 class="tj-f-heading">VISIT US</h3>
            <p class="tym-elite-text">458/1, madhakoil street,<br>mathur, thanjavur-614206</p>
        </div>
        <div class="tym-elite-col">
            <p class="tym-elite-text">Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.</p>
        </div>
    </div>
    
    <div class="tym-elite-row tym-elite-row-2">
        <div class="tym-elite-col">
            <h3 class="tj-f-heading">QUICK LINKS</h3>
            <a href="index.html" class="tym-elite-link">Home</a>
            <a href="gallery.html" class="tym-elite-link">Gallery</a>
            <a href="contact.html" class="tym-elite-link">Contact</a>
            <a href="about.html" class="tym-elite-link">About Us</a>
        </div>
        <div class="tym-elite-col">
            <h3 class="tj-f-heading">FOLLOW US</h3>
            <a href="#" class="tym-elite-link tym-elite-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                WhatsApp
            </a>
            <a href="#" class="tym-elite-link tym-elite-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line></svg>
                Instagram
            </a>
            <a href="#" class="tym-elite-link tym-elite-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                Email
            </a>
        </div>
        <div class="tym-elite-col">
            <h3 class="tj-f-heading">TERMS AND CONDITIONS</h3>
            <a href="hygiene.html" class="tym-elite-link">Hygiene Pledge</a>
            <a href="rental.html" class="tym-elite-link">Rental Policy</a>
            <a href="terms.html" class="tym-elite-link">Terms of Service</a>
            <a href="privacy.html" class="tym-elite-link">Privacy Ethics</a>
        </div>
    </div>
    
    <div class="tym-elite-row tym-elite-row-3">
        <div class="tym-elite-col tym-elite-copyright">
            <p class="tym-elite-text">&copy; 2026 TYM Jewellery. All Rights Reserved.</p>
        </div>
        <div class="tym-elite-col tym-elite-agency">
            <p class="tym-elite-text tym-elite-agency-title">Crafted by</p>
            <img src="assets/image/tym-agency/tym-logo.jpeg" alt="Agency" class="tym-elite-agency-logo">
            <div class="tym-elite-agency-text">
                <p class="tym-elite-text"><strong>THE YOUTH MINT</strong> - Empowering the youth, forging the future.</p>
                <a href="mailto:office.theyouthmint@gmail.com" class="tym-elite-link">office.theyouthmint@gmail.com</a>
            </div>
        </div>
    </div>
</footer>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        # Remove any existing inline style block that we added before if any
        if ($content -match '(?s)<!-- ==========================================================================\s*ISOLATED LUXURY FOOTER \(HTML \+ CSS\)\s*========================================================================== --><style>.*?</style>\s*<footer class="tym-elite-footer">.*?</footer>') {
            $content = $content -replace '(?s)<!-- ==========================================================================\s*ISOLATED LUXURY FOOTER \(HTML \+ CSS\)\s*========================================================================== --><style>.*?</style>\s*<footer class="tym-elite-footer">.*?</footer>', $newFooterAndStyle
        } elseif ($content -match '(?s)<footer.*?>.*?</footer>') {
            # Strip previous footers (tj-footer, tym-ultra-footer, etc) and replace with new block
            $content = $content -replace '(?s)<footer.*?>.*?</footer>', $newFooterAndStyle
        }
        
        # Cleanup old footer styles from the inline <style> tag
        $content = $content -replace '(?s)\/\*\s*Ensure Footer looks high-end\s*\*\/.*?\.footer-bottom-bar p\s*\{.*?\}', ''
        $content = $content -replace '(?s)\/\*\s*Footer Centering\s*\*\/.*?\/\*\s*Mobile Specifics\s*\*\/', '/* Mobile Specifics */'
        $content = $content -replace '(?s)\.footer-grid\s*\{.*?\}', ''
        $content = $content -replace '(?s)\.footer-container\s*\{.*?\}', ''
        
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Audit and Rebuild Complete!"
