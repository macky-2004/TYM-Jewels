$newFooter = @"
<footer class="tym-ultra-footer">
    <div class="tym-ultra-row tym-ultra-row-1">
        <div class="tym-ultra-grid">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="tym-ultra-logo">
            <p><strong>TYM JEWELLERY</strong></p>
            <p>Timeless Elegance &bull; Crafted With Grace</p>
            <p><em>Crafted with Grace Since 2012</em></p>
        </div>
        <div class="tym-ultra-grid">
            <h3>VISIT US</h3>
            <p>458/1, madhakoil street,<br>mathur, thanjavur-614206</p>
        </div>
        <div class="tym-ultra-grid">
            <p>Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.</p>
        </div>
    </div>
    
    <div class="tym-ultra-row tym-ultra-row-2">
        <div class="tym-ultra-grid">
            <h3>QUICK LINKS</h3>
            <a href="index.html">Home</a>
            <a href="gallery.html">Gallery</a>
            <a href="contact.html">Contact</a>
            <a href="about.html">About Us</a>
        </div>
        <div class="tym-ultra-grid">
            <h3>FOLLOW US</h3>
            <a href="#" class="tym-ultra-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                WhatsApp
            </a>
            <a href="#" class="tym-ultra-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line></svg>
                Instagram
            </a>
            <a href="#" class="tym-ultra-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                Email
            </a>
        </div>
        <div class="tym-ultra-grid">
            <h3>TERMS AND CONDITIONS</h3>
            <a href="hygiene.html">Hygiene Pledge</a>
            <a href="rental.html">Rental Policy</a>
            <a href="terms.html">Terms of Service</a>
            <a href="privacy.html">Privacy Ethics</a>
        </div>
    </div>
    
    <div class="tym-ultra-row tym-ultra-row-3">
        <div class="tym-ultra-grid">
            <p>&copy; 2026 TYM Jewellery. All Rights Reserved.</p>
        </div>
        <div class="tym-ultra-grid tym-ultra-agency-box">
            <p class="tym-ultra-crafted-text">Crafted by</p>
            <img src="assets/image/tym-agency/tym-logo.jpeg" alt="Agency" class="tym-ultra-agency-logo">
            <div class="tym-ultra-agency-info">
                <p><strong>THE YOUTH MINT</strong> - Empowering the youth, forging the future.</p>
                <p>office.theyouthmint@gmail.com</p>
            </div>
        </div>
    </div>
</footer>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        # Try to replace both tym-lux-footer and tym-footer just in case
        if ($content -match '<footer class="tym-lux-footer".*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer class="tym-lux-footer".*?>.*?</footer>', $newFooter
        } elseif ($content -match '<footer class="tym-footer".*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer class="tym-footer".*?>.*?</footer>', $newFooter
        }
        $content | Out-File -Encoding UTF8 $file
    }
}
