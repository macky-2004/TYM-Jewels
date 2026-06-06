# 1. Update CSS
$cssPath = "style.css"
$cssContent = Get-Content $cssPath -Raw
$newCss = ".tym-footer { background: #1A1A1A; color: #FFFFFF; padding: 60px 5%; text-align: left !important; width: 100%; }"
if ($cssContent -match ".tym-footer") {
    $cssContent = $cssContent -replace ".tym-footer \{.*?}", $newCss
} else {
    $cssContent += "`n" + $newCss
}
$cssContent | Set-Content $cssPath

# 2. Update HTML Footer Classes
$htmlFiles = Get-ChildItem "*.html"
foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw
    # Force the class to be tym-footer
    $content = $content -replace '<footer.*?>', '<footer class="tym-footer">'
    $content | Set-Content $file.FullName
}
Write-Host "Footer Sync Complete! All pages are now aligned." -ForegroundColor Green
