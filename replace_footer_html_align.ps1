$newFooter = @"
<footer class="tym-footer">
    <div class="f-row row-1">
        <div class="f-grid">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="footer-logo">
            <p><strong>TYM JEWELLERY</strong></p>
            <p>Timeless Elegance &bull; Crafted With Grace</p>
            <p><em>Crafted with Grace Since 2012</em></p>
        </div>
        <div class="f-grid">
            <h3>VISIT US</h3>
            <p>458/1, madhakoil street,<br>mathur, thanjavur-614206</p>
        </div>
        <div class="f-grid">
            <p>Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.</p>
        </div>
    </div>
    <div class="f-row row-2">
        <div class="f-grid">
            <h3>QUICK LINKS</h3>
            <a href="index.html">Home</a>
            <a href="gallery.html">Gallery</a>
            <a href="contact.html">Contact</a>
            <a href="about.html">About Us</a>
        </div>
        <div class="f-grid">
            <h3>FOLLOW US</h3>
            <a href="#">WhatsApp</a>
            <a href="#">Instagram</a>
            <a href="#">Email</a>
        </div>
        <div class="f-grid">
            <h3>TERMS AND CONDITIONS</h3>
            <a href="hygiene.html">Hygiene Pledge</a>
            <a href="rental.html">Rental Policy</a>
            <a href="terms.html">Terms of Service</a>
            <a href="privacy.html">Privacy Ethics</a>
        </div>
    </div>
    <div class="f-row row-3">
        <div class="f-grid">&copy; 2026 TYM Jewellery. All Rights Reserved.</div>
        <div class="f-grid">
            <p>Crafted by</p>
            <img src="assets/image/tym-agency/tym-logo.jpeg" alt="Agency" class="agency-logo">
            <p><strong>THE YOUTH MINT</strong><br>office.theyouthmint@gmail.com</p>
        </div>
    </div>
</footer>
"@

$files = @("index.html", "about.html", "contact.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        $content = $content -replace '(?s)<footer.*?>.*?</footer>', $newFooter
        $content | Out-File -Encoding UTF8 $file
    }
}
