$sourceFile = "gallery.html"
$targetFiles = @("index.html", "about.html", "contact.html", "hygiene.html", "privacy.html", "rental.html", "terms.html")

# Copy the exact footer from Gallery
$sourceContent = Get-Content $sourceFile -Raw
$footerMatch = [regex]::Match($sourceContent, '<footer class="tym-footer">[\s\S]*?</footer>')

if ($footerMatch.Success) {
    $footerCode = $footerMatch.Value
    
    foreach ($file in $targetFiles) {
        if (Test-Path $file) {
            $content = Get-Content $file -Raw
            # Replace old footer with Gallery footer
            $newContent = $content -replace '<footer class="tym-footer">[\s\S]*?</footer>', $footerCode
            $newContent | Set-Content $file
            Write-Host "Updated footer in $file" -ForegroundColor Green
        }
    }
}
Write-Host "Sync Complete! All footers are now identical." -ForegroundColor Green
