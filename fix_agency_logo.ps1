$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        
        # Replace the HTML part for the image
        $content = $content -replace '<img src="assets/image/tym-agency/tym-image.jpeg" alt="Agency" class="tym-final-agency-logo">', '<img src="assets/image/tym-agency/tym-image.jpeg" alt="THE YOUTH MINT" class="tym-agency-logo">'
        
        # Replace the CSS class block
        $oldCSS = '(?s)\.tym-final-agency-logo\s*\{.*?\}'
        $newCSS = @'
.tym-agency-logo {
    width: 90px !important;
    height: auto !important;
    object-fit: contain !important;
    border-radius: 6px !important;
    display: block !important;
}
'@
        $content = $content -replace $oldCSS, $newCSS
        
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Agency Logo Fix Complete!"
