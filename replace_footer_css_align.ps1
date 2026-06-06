$cssPath = "style.css"
$content = Get-Content $cssPath -Raw

# Remove old Master Footer Fix block if it exists
if ($content -match '\/\* --- Master Footer Fix ---\*\/') {
    $content = $content -replace '(?s)\/\* --- Master Footer Fix ---\*\/.*', ''
}
if ($content -match '\/\* GLOBAL FOOTER LOCK \*\/') {
    $content = $content -replace '(?s)\/\* GLOBAL FOOTER LOCK \*\/\s*\.tym-footer.*?@media \(max-width: 768px\) \{.*?\}', ''
}
if ($content -match '\/\* Premium Footer Overhaul \*\/') {
    $content = $content -replace '(?s)\/\* Premium Footer Overhaul \*\/.*?(?=\/\* ==============================================================)', ''
}


$newCSS = @"

/* --- Master Footer Fix --- */
.tym-footer{
    width:100%;
    background:#0f0f0f;
    color:#f5f5f5;
    padding:70px 8% 30px;
    display:flex;
    flex-direction:column;
    gap:50px;
    box-sizing:border-box;
}

.tym-footer .f-row{
    width:100%;
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:40px;
    align-items:flex-start;
}

.tym-footer .f-grid{
    display:flex;
    flex-direction:column;
    gap:14px;
}

.footer-logo{
    width:120px;
    height:auto;
    object-fit:contain;
}

.agency-logo{
    width:55px;
    height:55px;
    border-radius:50%;
    object-fit:cover;
}

.tym-footer h3{
    font-size:15px;
    letter-spacing:1px;
    color:#d4af37;
    margin-bottom:8px;
}

.tym-footer p,
.tym-footer a{
    font-size:14px;
    line-height:1.8;
    color:#d9d9d9;
    text-decoration:none;
}

.tym-footer a{
    transition:0.3s ease;
    width:fit-content;
}

.tym-footer a:hover{
    color:#d4af37;
    transform:translateX(3px);
}

.row-3{
    border-top:1px solid rgba(255,255,255,0.1);
    padding-top:25px;
    align-items:center !important;
}

.row-3 .f-grid:last-child{
    flex-direction:row;
    align-items:center;
    gap:15px;
}

@media(max-width:992px){

    .tym-footer .f-row{
        grid-template-columns:1fr;
        gap:35px;
    }

    .row-3 .f-grid:last-child{
        justify-content:flex-start;
    }

    .footer-logo{
        width:100px;
    }

}
"@

$content += $newCSS
$content | Out-File -Encoding UTF8 $cssPath
