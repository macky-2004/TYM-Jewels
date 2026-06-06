$cssPath = "style.css"
$content = Get-Content $cssPath -Raw

# Remove ALL previous footer blocks to start completely fresh
if ($content -match '\/\* ==========================================================================\s*ISOLATED LUXURY FOOTER\s*========================================================================== \*\/') {
    $content = $content -replace '(?s)\/\* ==========================================================================\s*ISOLATED LUXURY FOOTER\s*========================================================================== \*\/\s*\.tym-lux-footer.*?(?=\Z|\/\*)', ''
}
if ($content -match '\/\* ==========================================================================\s*ULTRA DETAILED LUXURY FOOTER\s*========================================================================== \*\/') {
    $content = $content -replace '(?s)\/\* ==========================================================================\s*ULTRA DETAILED LUXURY FOOTER\s*========================================================================== \*\/\s*\.tym-ultra-footer.*?(?=\Z|\/\*)', ''
}

$newCSS = @"

/* ==========================================================================
   BRAND NEW LUXURY FOOTER (ISOLATED ARCHITECTURE)
   ========================================================================== */
.tj-footer {
    width: 100%;
    background: #141414;
    padding: 100px 10% 40px;
    box-sizing: border-box;
    display: flex;
    flex-direction: column;
    gap: 70px;
    font-family: 'Poppins', sans-serif;
}

.tj-f-row {
    width: 100%;
    display: grid;
    gap: 60px;
    max-width: 1300px;
    margin: 0 auto;
}

.tj-f-row-1, .tj-f-row-2 {
    grid-template-columns: repeat(3, 1fr);
}

.tj-f-col {
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.tj-f-logo {
    width: 70px;
    height: auto;
    object-fit: contain;
    margin-bottom: 5px;
}

.tj-f-heading {
    font-size: 15px;
    letter-spacing: 2px;
    color: #D4AF37;
    margin-bottom: 12px;
    margin-top: 0;
    text-transform: uppercase;
    font-family: 'Cinzel', serif;
}

.tj-f-text {
    font-size: 14px;
    line-height: 1.9;
    color: #C8C8C8;
    margin: 0;
}

.tj-f-brand {
    color: #E8E8E8;
    font-size: 15px;
    letter-spacing: 1px;
    margin: 0;
}

.tj-f-link {
    color: #C8C8C8;
    text-decoration: none;
    font-size: 14px;
    line-height: 2.2;
    width: fit-content;
    transition: all 0.4s ease;
    display: block;
}

.tj-f-link:hover {
    color: #D4AF37;
    transform: translateX(5px);
    text-shadow: 0px 0px 8px rgba(212, 175, 55, 0.4);
}

.tj-f-icon-link {
    display: flex !important;
    align-items: center;
    gap: 12px;
}

.tj-f-icon-link svg {
    transition: all 0.4s ease;
}

.tj-f-row-3 {
    grid-template-columns: 1fr 1fr;
    border-top: 1px solid rgba(255, 255, 255, 0.08);
    padding-top: 40px;
    align-items: center;
}

.tj-f-copyright {
    justify-content: center;
}

.tj-f-agency {
    display: flex;
    flex-direction: row;
    align-items: center;
    justify-content: flex-end;
    gap: 20px;
}

.tj-f-agency-title {
    font-size: 13px;
    font-style: italic;
    color: #A0A0A0;
    margin: 0;
}

.tj-f-agency-logo {
    width: 140px;
    height: auto;
    object-fit: contain;
    display: block;
}

.tj-f-agency-text {
    display: flex;
    flex-direction: column;
    gap: 2px;
}

.tj-f-agency-text .tj-f-text {
    font-size: 12px;
    line-height: 1.6;
}

.tj-f-email {
    font-size: 12px;
    line-height: 1.6;
}

@media (max-width: 992px) {
    .tj-footer {
        padding: 70px 6% 40px;
        gap: 50px;
    }
    
    .tj-f-row {
        grid-template-columns: 1fr;
        text-align: center;
        gap: 40px;
    }
    
    .tj-f-col {
        align-items: center;
    }
    
    .tj-f-row-3 {
        padding-top: 30px;
        gap: 30px;
    }
    
    .tj-f-agency {
        flex-direction: column;
        justify-content: center;
        gap: 15px;
    }
    
    .tj-f-agency-text {
        align-items: center;
    }
}
"@

$content += $newCSS
$content | Out-File -Encoding UTF8 $cssPath
