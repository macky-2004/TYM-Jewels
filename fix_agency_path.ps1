$files = @("index.html", "gallery.html", "contact.html", "about.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw $file -Encoding UTF8
        
        # Replace the filename
        $content = $content -replace 'assets/image/tym-agency/tym-image\.jpeg', 'assets/image/tym-agency/tym-logo.jpeg'
        
        # Ensure the CSS has the forced visibility
        $oldCSS = '(?s)\.tym-agency-logo\s*\{.*?\}'
        $newCSS = @'
.tym-agency-logo {
    display: block !important;
    width: 90px !important;
    height: auto !important;
    object-fit: contain !important;
    border-radius: 6px !important;
    visibility: visible !important;
    opacity: 1 !important;
}
'@
        $content = $content -replace $oldCSS, $newCSS
        
        $content | Out-File -Encoding UTF8 $file
    }
}
Write-Host "Image Path Debug and Fix Complete!"
