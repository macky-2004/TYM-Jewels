$cssPath = "style.css"
$content = Get-Content $cssPath -Raw

# Remove ISOLATED LUXURY FOOTER block
if ($content -match '\/\* ==========================================================================\s*ISOLATED LUXURY FOOTER\s*========================================================================== \*\/') {
    $content = $content -replace '(?s)\/\* ==========================================================================\s*ISOLATED LUXURY FOOTER\s*========================================================================== \*\/\s*\.tym-lux-footer.*', ''
}

$newCSS = @"

/* ==========================================================================
   ULTRA DETAILED LUXURY FOOTER
   ========================================================================== */
.tym-ultra-footer {
    width: 100%;
    background: #141414; /* Dark Grey, not pure black */
    padding: 100px 10% 40px; /* Spacious breathing space */
    box-sizing: border-box;
    display: flex;
    flex-direction: column;
    gap: 70px; /* Elegant row gaps */
    color: #E8E8E8; /* Soft white */
    font-family: 'Poppins', sans-serif;
}

.tym-ultra-row {
    width: 100%;
    display: grid;
    gap: 60px;
    max-width: 1300px;
    margin: 0 auto;
}

.tym-ultra-row-1, .tym-ultra-row-2 {
    grid-template-columns: repeat(3, 1fr);
}

.tym-ultra-grid {
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.tym-ultra-logo {
    width: 70px; /* SMALL LOGO ONLY */
    height: auto;
    object-fit: contain;
    margin-bottom: 5px; /* Premium spacing below logo */
}

.tym-ultra-footer h3 {
    font-size: 15px;
    letter-spacing: 2px;
    color: #D4AF37; /* Elegant gold */
    margin-bottom: 12px;
    text-transform: uppercase;
    font-family: 'Cinzel', serif;
}

.tym-ultra-footer p {
    font-size: 14px;
    line-height: 1.9; /* Luxurious line spacing */
    color: #C8C8C8; /* Muted soft white */
    margin: 0;
    max-width: 90%; /* Paragraph width controlled */
}

.tym-ultra-footer strong {
    color: #E8E8E8;
    font-size: 15px;
    letter-spacing: 1px;
}

.tym-ultra-footer a {
    color: #C8C8C8;
    text-decoration: none;
    font-size: 14px;
    line-height: 2.2;
    width: fit-content;
    transition: all 0.4s ease; /* Premium luxury hover animation */
    display: block; /* ONE BELOW ANOTHER */
}

.tym-ultra-footer a:hover {
    color: #D4AF37;
    transform: translateX(5px);
    text-shadow: 0px 0px 8px rgba(212, 175, 55, 0.4); /* subtle glow only */
}

.tym-ultra-icon-link {
    display: flex !important;
    align-items: center;
    gap: 12px;
}

.tym-ultra-icon-link svg {
    transition: all 0.4s ease;
}

.tym-ultra-row-3 {
    grid-template-columns: 1fr 1fr;
    border-top: 1px solid rgba(255, 255, 255, 0.08);
    padding-top: 40px;
    align-items: center;
}

.tym-ultra-agency-box {
    display: flex;
    flex-direction: row; /* rectangle shape alignment */
    align-items: center;
    justify-content: flex-end; /* left and right perfectly separated */
    gap: 20px;
}

.tym-ultra-crafted-text {
    font-size: 13px !important;
    font-style: italic;
    color: #A0A0A0 !important;
}

.tym-ultra-agency-logo {
    width: 140px; /* Small Rectangle Logo */
    height: auto;
    object-fit: contain;
    display: block;
}

.tym-ultra-agency-info p {
    font-size: 12px;
    line-height: 1.6;
}

@media (max-width: 992px) {
    .tym-ultra-footer {
        padding: 70px 6% 40px;
        gap: 50px;
    }
    
    .tym-ultra-row {
        grid-template-columns: 1fr;
        text-align: center;
        gap: 40px;
    }
    
    .tym-ultra-grid {
        align-items: center;
    }
    
    .tym-ultra-footer p {
        max-width: 100%;
    }
    
    .tym-ultra-row-3 {
        padding-top: 30px;
        gap: 30px;
    }
    
    .tym-ultra-agency-box {
        flex-direction: column;
        justify-content: center;
        gap: 15px;
    }
}
"@

$content += $newCSS
$content | Out-File -Encoding UTF8 $cssPath
