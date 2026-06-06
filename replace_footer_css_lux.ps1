$cssPath = "style.css"
$content = Get-Content $cssPath -Raw

# Remove old Master Footer Fix block
if ($content -match '\/\* --- Master Footer Fix ---\*\/') {
    $content = $content -replace '(?s)\/\* --- Master Footer Fix ---\*\/.*', ''
}

# Remove old GLOBAL FOOTER LOCK blocks
if ($content -match '\/\* GLOBAL FOOTER LOCK \*\/') {
    $content = $content -replace '(?s)\/\* GLOBAL FOOTER LOCK \*\/\s*\.tym-footer.*?@media \(max-width: 768px\) \{.*?\}', ''
}

# Remove old Premium Footer Overhaul blocks
if ($content -match '\/\* Premium Footer Overhaul \*\/') {
    $content = $content -replace '(?s)\/\* Premium Footer Overhaul \*\/.*?(?=\/\* ==============================================================)', ''
}


$newCSS = @"

/* ==========================================================================
   ISOLATED LUXURY FOOTER
   ========================================================================== */
.tym-lux-footer{
    width:100%;
    background:#0f0f0f;
    padding:70px 8% 30px;
    box-sizing:border-box;

    display:flex;
    flex-direction:column;
    gap:50px;

    color:#f5f5f5;
}

.tym-lux-row{
    width:100%;

    display:grid;
    grid-template-columns:repeat(3,1fr);

    gap:45px;
}

.tym-lux-col{
    display:flex;
    flex-direction:column;

    gap:14px;
}

.tym-footer-logo{
    width:120px;
    height:auto;
    object-fit:contain;
}

.tym-agency-logo{
    width:55px;
    height:55px;
    border-radius:50%;
    object-fit:cover;
}

.tym-lux-footer h3{
    font-size:15px;
    letter-spacing:1px;
    color:#d4af37;
    margin-bottom: 0;
}

.tym-lux-footer p,
.tym-lux-footer a{
    color:#d9d9d9;
    text-decoration:none;
    line-height:1.8;
    font-size:14px;
    margin: 0;
}

.tym-lux-footer a{
    width:fit-content;
    transition:0.3s ease;
}

.tym-lux-footer a:hover{
    color:#d4af37;
    transform:translateX(3px);
}

.tym-lux-row3{
    border-top:1px solid rgba(255,255,255,0.1);
    padding-top:25px;

    align-items:center;
}

.tym-agency-box{
    display:flex;
    flex-direction:row;
    align-items:center;
    gap:15px;
}

@media(max-width:992px){

    .tym-lux-row{
        grid-template-columns:1fr;
    }

}
"@

$content += $newCSS
$content | Out-File -Encoding UTF8 $cssPath
