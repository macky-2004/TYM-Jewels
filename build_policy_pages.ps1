$indexContent = Get-Content -Raw "index.html" -Encoding UTF8

# Extract the final footer block to reuse
if ($indexContent -match '(?s)(<!-- ==========================================================================\s*FINAL PRECISION LUXURY FOOTER.*?</footer>)') {
    $footerBlock = $matches[1]
} else {
    Write-Error "Could not extract footer from index.html"
    exit
}

$templateTop = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TYM Jewellery | {TITLE}</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,600;0,700;1,600&family=Playfair+Display:wght@400;600;700&family=Poppins:wght@300;400;500;600&family=Cinzel:wght@600;700&display=swap" rel="stylesheet">
    <style>
        body {
            background: #111111;
            color: #E8E8E8;
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
        }
        
        .policy-header {
            text-align: center;
            padding: 40px 20px;
            border-bottom: 1px solid rgba(212, 175, 55, 0.15);
            animation: fadeInDown 1s ease-out;
            background: #0d0d0d;
        }
        
        .policy-logo {
            width: 65px;
            height: auto;
            object-fit: contain;
            margin-bottom: 10px;
        }
        
        .policy-header-title {
            font-family: 'Cinzel', serif;
            font-size: 1rem;
            letter-spacing: 4px;
            color: #C5A059;
            margin: 0;
        }
        
        .policy-hero {
            text-align: center;
            padding: 80px 20px 50px;
            animation: fadeInUp 1.2s ease-out;
        }
        
        .policy-title {
            font-family: 'Cinzel', serif;
            font-size: 2.5rem;
            color: #D4AF37;
            letter-spacing: 5px;
            margin: 0 0 15px 0;
            text-transform: uppercase;
        }
        
        .policy-subtitle {
            font-family: 'Cormorant Garamond', serif;
            font-size: 1.4rem;
            color: #C8C8C8;
            font-style: italic;
            letter-spacing: 1px;
            margin: 0;
        }
        
        .policy-content {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 30px 100px;
            line-height: 2.2;
            font-size: 1.05rem;
            color: #C0C0C0;
            animation: fadeIn 1.5s ease-in;
            font-weight: 300;
        }
        
        .policy-content p {
            margin-bottom: 25px;
        }
        
        .policy-content ul {
            list-style-type: none;
            padding-left: 0;
            margin-bottom: 40px;
            background: rgba(255, 255, 255, 0.02);
            padding: 30px;
            border-radius: 8px;
            border: 1px solid rgba(212, 175, 55, 0.05);
        }
        
        .policy-content ul li {
            position: relative;
            padding-left: 30px;
            margin-bottom: 18px;
        }
        
        .policy-content ul li:last-child {
            margin-bottom: 0;
        }
        
        .policy-content ul li::before {
            content: '•';
            position: absolute;
            left: 0;
            color: #D4AF37;
            font-size: 1.2rem;
            line-height: 1.8;
            top: 0;
        }
        
        .policy-content h3 {
            font-family: 'Cinzel', serif;
            font-size: 1.4rem;
            color: #E8E8E8;
            margin: 50px 0 20px;
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding-bottom: 10px;
        }
        
        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @media(max-width: 768px) {
            .policy-title { font-size: 1.8rem; letter-spacing: 3px; }
            .policy-subtitle { font-size: 1.2rem; }
            .policy-content { font-size: 0.95rem; padding: 0 20px 80px; }
            .policy-content ul { padding: 20px; }
        }
    </style>
</head>
<body>

    <div class="policy-header">
        <a href="index.html">
            <img src="assets/image/logo/new-logo.png" alt="TYM Jewellery" class="policy-logo">
        </a>
        <h2 class="policy-header-title">TYM JEWELLERY</h2>
    </div>

    <div class="policy-hero">
        <h1 class="policy-title">{TITLE}</h1>
        <p class="policy-subtitle">{SUBTITLE}</p>
    </div>

    <div class="policy-content">
"@

$templateBottom = @"
    </div>
    
    $footerBlock
    
</body>
</html>
"@

$pages = @(
    @{
        File = "hygiene.html"
        Title = "HYGIENE PLEDGE"
        Subtitle = "Crafted With Care. Delivered With Trust."
        Content = @"
        <p>At TYM Jewellery, every piece is handled with the highest standards of cleanliness, care, and quality assurance before it reaches you.</p>
        
        <h3>To ensure a safe and premium experience:</h3>
        <ul>
            <li>All jewellery pieces are carefully inspected before dispatch</li>
            <li>Products are securely packed using hygienic handling practices</li>
            <li>Quality checks are performed on finishing, detailing, and packaging</li>
            <li>Returned products undergo strict inspection before approval</li>
        </ul>
        
        <p>We are committed to maintaining a refined shopping experience built on trust, elegance, and customer confidence.</p>
"@
    },
    @{
        File = "rental.html"
        Title = "RENTAL POLICY"
        Subtitle = "Elegant Jewellery For Meaningful Occasions"
        Content = @"
        <p>Selected jewellery pieces may be available for rental services based on availability and collection type.</p>
        
        <h3>Rental Guidelines</h3>
        <ul>
            <li>Rental duration and pricing may vary depending on the jewellery selected</li>
            <li>Customers are responsible for maintaining the jewellery in its original condition during the rental period</li>
            <li>Any severe damage, loss, or alterations may result in additional charges</li>
            <li>Valid identification may be required for rental confirmation</li>
            <li>Late returns may include additional extension charges</li>
        </ul>
        
        <p>TYM Jewellery reserves the right to decline rental requests based on availability, verification, or policy concerns.</p>
"@
    },
    @{
        File = "terms.html"
        Title = "TERMS OF SERVICE"
        Subtitle = "Please Read Carefully Before Using Our Services"
        Content = @"
        <p>By accessing or purchasing from TYM Jewellery, you agree to comply with our terms, policies, and service conditions.</p>
        
        <h3>General Terms</h3>
        <ul>
            <li>Product availability may change without prior notice</li>
            <li>Pricing, offers, and collections are subject to updates at any time</li>
            <li>Minor variations in colour, texture, or finish may occur due to photography and craftsmanship</li>
            <li>Unauthorized reproduction of website content, branding, or designs is prohibited</li>
            <li>Misuse of services, fraudulent activity, or policy violations may result in order cancellation or restricted access</li>
        </ul>
        
        <p>TYM Jewellery aims to provide accurate product information and a secure shopping experience while maintaining transparency and customer trust.</p>
"@
    },
    @{
        File = "privacy.html"
        Title = "PRIVACY ETHICS"
        Subtitle = "Your Privacy Matters To Us"
        Content = @"
        <p>TYM Jewellery values the trust you place in us and is committed to protecting your personal information responsibly and securely.</p>
        
        <h3>Information We Collect</h3>
        <p>We may collect limited customer information such as:</p>
        <ul>
            <li>Name and contact details</li>
            <li>Delivery and billing information</li>
            <li>Order and purchase history</li>
            <li>Communication preferences</li>
        </ul>
        
        <h3>Our Commitment</h3>
        <ul>
            <li>Customer information is never sold or misused</li>
            <li>Secure systems are used to protect personal data</li>
            <li>Information is used only to improve customer experience, order processing, and support services</li>
            <li>Customers may request updates or removal of stored information where applicable</li>
        </ul>
        
        <p>Your trust is an important part of the TYM experience, and we are dedicated to maintaining privacy with honesty, transparency, and care.</p>
"@
    }
)

foreach ($page in $pages) {
    $html = $templateTop -replace '\{TITLE\}', $page.Title -replace '\{SUBTITLE\}', $page.Subtitle
    $html += $page.Content
    $html += $templateBottom
    
    $html | Out-File -Encoding UTF8 $page.File
}

Write-Host "Policy pages created successfully!"
