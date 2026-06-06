$cssStyles = @"
<style id="premium-list-styles">
/* Policy Premium List Styles */
.policy-content ul {
    list-style-type: none !important;
    padding-left: 0 !important;
    margin: 40px 0 !important;
    background: transparent !important;
    border: none !important;
}

/* Numbered Policy Cards (Rental & Terms) */
.policy-list-numbered li {
    display: flex !important;
    align-items: flex-start !important;
    gap: 20px !important;
    padding: 25px !important;
    margin-bottom: 20px !important;
    background: rgba(255, 255, 255, 0.02) !important;
    border: 1px solid rgba(212, 175, 55, 0.1) !important;
    border-radius: 8px !important;
    transition: all 0.4s ease !important;
}

.policy-list-numbered li:hover {
    background: rgba(212, 175, 55, 0.05) !important;
    border-color: rgba(212, 175, 55, 0.3) !important;
    transform: translateY(-2px) !important;
}

.policy-num-badge {
    flex-shrink: 0 !important;
    width: 40px !important;
    height: 40px !important;
    display: flex !important;
    align-items: center !important;
    justify-content: center !important;
    font-family: 'Cinzel', serif !important;
    font-size: 1.1rem !important;
    color: #D4AF37 !important;
    border: 1px solid rgba(212, 175, 55, 0.3) !important;
    border-radius: 4px !important; /* Soft square */
    background: rgba(0, 0, 0, 0.4) !important;
    box-shadow: 0 0 10px rgba(212, 175, 55, 0.1) !important;
}

.policy-list-text {
    flex-grow: 1 !important;
    margin: 0 !important;
    line-height: 1.8 !important;
    color: #C0C0C0 !important;
    font-size: 1rem !important;
    padding-top: 5px !important;
}

/* Icon Checklist Blocks (Hygiene) */
.policy-list-checklist li {
    display: flex !important;
    align-items: center !important;
    gap: 20px !important;
    padding: 20px 0 !important;
    margin-bottom: 0 !important;
    border-bottom: 1px solid rgba(255, 255, 255, 0.05) !important;
}

.policy-list-checklist li:last-child {
    border-bottom: none !important;
}

.policy-list-checklist li::before, .policy-list-numbered li::before, .policy-list-icons li::before {
    content: none !important; /* Hide old pseudo elements */
}

.policy-icon-badge {
    flex-shrink: 0 !important;
    width: 30px !important;
    height: 30px !important;
    display: flex !important;
    align-items: center !important;
    justify-content: center !important;
    color: #D4AF37 !important;
    font-size: 1.2rem !important;
}

/* Icon Supported Lists (Privacy) */
.policy-list-icons li {
    display: flex !important;
    align-items: flex-start !important;
    gap: 15px !important;
    padding: 15px 0 !important;
    margin-bottom: 0 !important;
}

.policy-small-icon {
    flex-shrink: 0 !important;
    color: #C5A059 !important;
    font-size: 1.2rem !important;
    line-height: 1.4 !important;
    padding-top: 2px !important;
}

@media (max-width: 576px) {
    .policy-list-numbered li {
        padding: 20px 15px !important;
        gap: 15px !important;
    }
    .policy-num-badge {
        width: 35px !important;
        height: 35px !important;
        font-size: 1rem !important;
    }
    .policy-list-text {
        font-size: 0.95rem !important;
    }
    .policy-list-checklist li {
        gap: 15px !important;
    }
}
</style>
"@

$pages = @(
    @{
        File = "hygiene.html"
        Content = @"
<div class="policy-content">
    <p>At TYM Jewellery, every piece is handled with the highest standards of cleanliness, care, and quality assurance before it reaches you.</p>
    
    <h3>To ensure a safe and premium experience:</h3>
    <ul class="policy-list-checklist">
        <li>
            <div class="policy-icon-badge">✦</div>
            <p class="policy-list-text">All jewellery pieces are carefully inspected before dispatch</p>
        </li>
        <li>
            <div class="policy-icon-badge">✦</div>
            <p class="policy-list-text">Products are securely packed using hygienic handling practices</p>
        </li>
        <li>
            <div class="policy-icon-badge">✦</div>
            <p class="policy-list-text">Quality checks are performed on finishing, detailing, and packaging</p>
        </li>
        <li>
            <div class="policy-icon-badge">✦</div>
            <p class="policy-list-text">Returned products undergo strict inspection before approval</p>
        </li>
    </ul>
    
    <p>We are committed to maintaining a refined shopping experience built on trust, elegance, and customer confidence.</p>
</div>
"@
    },
    @{
        File = "rental.html"
        Content = @"
<div class="policy-content">
    <p>Selected jewellery pieces may be available for rental services based on availability and collection type.</p>
    
    <h3>Rental Guidelines</h3>
    <ul class="policy-list-numbered">
        <li>
            <div class="policy-num-badge">01</div>
            <p class="policy-list-text">Rental duration and pricing may vary depending on the jewellery selected</p>
        </li>
        <li>
            <div class="policy-num-badge">02</div>
            <p class="policy-list-text">Customers are responsible for maintaining the jewellery in its original condition during the rental period</p>
        </li>
        <li>
            <div class="policy-num-badge">03</div>
            <p class="policy-list-text">Any severe damage, loss, or alterations may result in additional charges</p>
        </li>
        <li>
            <div class="policy-num-badge">04</div>
            <p class="policy-list-text">Valid identification may be required for rental confirmation</p>
        </li>
        <li>
            <div class="policy-num-badge">05</div>
            <p class="policy-list-text">Late returns may include additional extension charges</p>
        </li>
    </ul>
    
    <p>TYM Jewellery reserves the right to decline rental requests based on availability, verification, or policy concerns.</p>
</div>
"@
    },
    @{
        File = "terms.html"
        Content = @"
<div class="policy-content">
    <p>By accessing or purchasing from TYM Jewellery, you agree to comply with our terms, policies, and service conditions.</p>
    
    <h3>General Terms</h3>
    <ul class="policy-list-numbered">
        <li>
            <div class="policy-num-badge">01</div>
            <p class="policy-list-text">Product availability may change without prior notice</p>
        </li>
        <li>
            <div class="policy-num-badge">02</div>
            <p class="policy-list-text">Pricing, offers, and collections are subject to updates at any time</p>
        </li>
        <li>
            <div class="policy-num-badge">03</div>
            <p class="policy-list-text">Minor variations in colour, texture, or finish may occur due to photography and craftsmanship</p>
        </li>
        <li>
            <div class="policy-num-badge">04</div>
            <p class="policy-list-text">Unauthorized reproduction of website content, branding, or designs is prohibited</p>
        </li>
        <li>
            <div class="policy-num-badge">05</div>
            <p class="policy-list-text">Misuse of services, fraudulent activity, or policy violations may result in order cancellation or restricted access</p>
        </li>
    </ul>
    
    <p>TYM Jewellery aims to provide accurate product information and a secure shopping experience while maintaining transparency and customer trust.</p>
</div>
"@
    },
    @{
        File = "privacy.html"
        Content = @"
<div class="policy-content">
    <p>TYM Jewellery values the trust you place in us and is committed to protecting your personal information responsibly and securely.</p>
    
    <h3>Information We Collect</h3>
    <p>We may collect limited customer information such as:</p>
    <ul class="policy-list-icons">
        <li>
            <div class="policy-small-icon">✧</div>
            <p class="policy-list-text">Name and contact details</p>
        </li>
        <li>
            <div class="policy-small-icon">✧</div>
            <p class="policy-list-text">Delivery and billing information</p>
        </li>
        <li>
            <div class="policy-small-icon">✧</div>
            <p class="policy-list-text">Order and purchase history</p>
        </li>
        <li>
            <div class="policy-small-icon">✧</div>
            <p class="policy-list-text">Communication preferences</p>
        </li>
    </ul>
    
    <h3>Our Commitment</h3>
    <ul class="policy-list-icons">
        <li>
            <div class="policy-small-icon">❖</div>
            <p class="policy-list-text">Customer information is never sold or misused</p>
        </li>
        <li>
            <div class="policy-small-icon">❖</div>
            <p class="policy-list-text">Secure systems are used to protect personal data</p>
        </li>
        <li>
            <div class="policy-small-icon">❖</div>
            <p class="policy-list-text">Information is used only to improve customer experience, order processing, and support services</p>
        </li>
        <li>
            <div class="policy-small-icon">❖</div>
            <p class="policy-list-text">Customers may request updates or removal of stored information where applicable</p>
        </li>
    </ul>
    
    <p>Your trust is an important part of the TYM experience, and we are dedicated to maintaining privacy with honesty, transparency, and care.</p>
</div>
"@
    }
)

foreach ($page in $pages) {
    if (Test-Path $page.File) {
        $content = Get-Content -Raw $page.File -Encoding UTF8
        
        # Inject CSS
        if ($content -notmatch '<style id="premium-list-styles">') {
            $content = $content -replace '(?i)</head>', "`n$cssStyles`n</head>"
        } else {
            $content = $content -replace '(?s)<style id="premium-list-styles">.*?</style>', $cssStyles
        }
        
        # Remove old basic list styling if it exists
        $content = $content -replace '(?s)\.policy-content ul\s*\{.*?\}', ''
        $content = $content -replace '(?s)\.policy-content ul li\s*\{.*?\}', ''
        $content = $content -replace '(?s)\.policy-content ul li:last-child\s*\{.*?\}', ''
        $content = $content -replace '(?s)\.policy-content ul li::before\s*\{.*?\}', ''
        
        # Replace the content div
        $content = $content -replace '(?s)<div class="policy-content">.*?</div>(?=\s*<style id="ultra-responsive-safety">|\s*<!-- ==========================================================================|\s*<footer)', $page.Content
        
        $content | Out-File -Encoding UTF8 $page.File
    }
}
Write-Host "Premium Content Styling Complete!"
