$newFooter = @"
<footer class="tym-lux-footer">

    <div class="tym-lux-row tym-lux-row1">

        <div class="tym-lux-col">
            <img src="assets/image/logo/new-logo.png" alt="Logo" class="tym-footer-logo">

            <p><strong>TYM JEWELLERY</strong></p>

            <p>Timeless Elegance &bull; Crafted With Grace</p>

            <p><em>Crafted with Grace Since 2012</em></p>
        </div>

        <div class="tym-lux-col">
            <h3>VISIT US</h3>

            <p>
                458/1, madhakoil street,
                <br>
                mathur, thanjavur-614206
            </p>
        </div>

        <div class="tym-lux-col">
            <p>
                Crafting timeless elegance since 2012 &mdash; TYM Jewellery is known for graceful traditional collections, refined luxury designs, and jewellery curated to celebrate every meaningful moment.
            </p>
        </div>

    </div>

    <div class="tym-lux-row tym-lux-row2">

        <div class="tym-lux-col">
            <h3>QUICK LINKS</h3>

            <a href="index.html">Home</a>
            <a href="gallery.html">Gallery</a>
            <a href="contact.html">Contact</a>
            <a href="about.html">About Us</a>
        </div>

        <div class="tym-lux-col">
            <h3>FOLLOW US</h3>

            <a href="#">WhatsApp</a>
            <a href="#">Instagram</a>
            <a href="#">Email</a>
        </div>

        <div class="tym-lux-col">
            <h3>TERMS AND CONDITIONS</h3>

            <a href="hygiene.html">Hygiene Pledge</a>
            <a href="rental.html">Rental Policy</a>
            <a href="terms.html">Terms of Service</a>
            <a href="privacy.html">Privacy Ethics</a>
        </div>

    </div>

    <div class="tym-lux-row tym-lux-row3">

        <div class="tym-lux-col">
            <p>&copy; 2026 TYM Jewellery. All Rights Reserved.</p>
        </div>

        <div class="tym-lux-col tym-agency-box">

            <img src="assets/image/tym-agency/tym-logo.jpeg" alt="Agency" class="tym-agency-logo">

            <div>
                <p><strong>THE YOUTH MINT</strong></p>
                <p>office.theyouthmint@gmail.com</p>
            </div>

        </div>

    </div>

</footer>
"@

$files = @("index.html", "about.html", "contact.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        $content = $content -replace '(?s)<footer class="tym-footer".*?>.*?</footer>', $newFooter
        $content | Out-File -Encoding UTF8 $file
    }
}
