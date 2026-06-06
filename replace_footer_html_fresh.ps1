$newFooter = @"
<footer class="tj-footer">
    <div class="tj-f-row tj-f-row-1">
        <div class="tj-f-col">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="tj-f-logo">
            <p class="tj-f-brand"><strong>TYM JEWELLERY</strong></p>
            <p class="tj-f-text">Timeless Elegance &bull; Crafted With Grace</p>
            <p class="tj-f-text"><em>Crafted with Grace Since 2012</em></p>
        </div>
        <div class="tj-f-col">
            <h3 class="tj-f-heading">VISIT US</h3>
            <p class="tj-f-text">458/1, madhakoil street,<br>mathur, thanjavur-614206</p>
        </div>
        <div class="tj-f-col">
            <p class="tj-f-text">Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.</p>
        </div>
    </div>
    
    <div class="tj-f-row tj-f-row-2">
        <div class="tj-f-col">
            <h3 class="tj-f-heading">QUICK LINKS</h3>
            <a href="index.html" class="tj-f-link">Home</a>
            <a href="gallery.html" class="tj-f-link">Gallery</a>
            <a href="contact.html" class="tj-f-link">Contact</a>
            <a href="about.html" class="tj-f-link">About Us</a>
        </div>
        <div class="tj-f-col">
            <h3 class="tj-f-heading">FOLLOW US</h3>
            <a href="#" class="tj-f-link tj-f-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                WhatsApp
            </a>
            <a href="#" class="tj-f-link tj-f-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line></svg>
                Instagram
            </a>
            <a href="#" class="tj-f-link tj-f-icon-link">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                Email
            </a>
        </div>
        <div class="tj-f-col">
            <h3 class="tj-f-heading">TERMS AND CONDITIONS</h3>
            <a href="hygiene.html" class="tj-f-link">Hygiene Pledge</a>
            <a href="rental.html" class="tj-f-link">Rental Policy</a>
            <a href="terms.html" class="tj-f-link">Terms of Service</a>
            <a href="privacy.html" class="tj-f-link">Privacy Ethics</a>
        </div>
    </div>
    
    <div class="tj-f-row tj-f-row-3">
        <div class="tj-f-col tj-f-copyright">
            <p class="tj-f-text">&copy; 2026 TYM Jewellery. All Rights Reserved.</p>
        </div>
        <div class="tj-f-col tj-f-agency">
            <p class="tj-f-text tj-f-agency-title">Crafted by</p>
            <img src="assets/image/tym-agency/tym-logo.jpeg" alt="Agency" class="tj-f-agency-logo">
            <div class="tj-f-agency-text">
                <p class="tj-f-text"><strong>THE YOUTH MINT</strong> - Empowering the youth, forging the future.</p>
                <a href="mailto:office.theyouthmint@gmail.com" class="tj-f-link tj-f-email">office.theyouthmint@gmail.com</a>
            </div>
        </div>
    </div>
</footer>
"@

$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        # Remove any existing footer
        if ($content -match '<footer class="tym-ultra-footer".*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer class="tym-ultra-footer".*?>.*?</footer>', $newFooter
        } elseif ($content -match '<footer class="tym-lux-footer".*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer class="tym-lux-footer".*?>.*?</footer>', $newFooter
        } elseif ($content -match '<footer class="tym-footer".*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer class="tym-footer".*?>.*?</footer>', $newFooter
        } elseif ($content -match '<footer.*?>.*?</footer>') {
            $content = $content -replace '(?s)<footer.*?>.*?</footer>', $newFooter
        }
        $content | Out-File -Encoding UTF8 $file
    }
}
