$pages = @(
    @{
        File = "hygiene.html"
        Content = @"
<div class="policy-content">
    <p>At TYM Jewellery, every piece is handled with the highest standards of cleanliness, care, and quality assurance before it reaches you.</p>
    
    <h3>To ensure a safe and premium experience:</h3>
    <ul class="policy-list-numbered">
        <li>
            <div class="policy-num-badge">01</div>
            <p class="policy-list-text">All jewellery pieces are carefully inspected before dispatch</p>
        </li>
        <li>
            <div class="policy-num-badge">02</div>
            <p class="policy-list-text">Products are securely packed using hygienic handling practices</p>
        </li>
        <li>
            <div class="policy-num-badge">03</div>
            <p class="policy-list-text">Quality checks are performed on finishing, detailing, and packaging</p>
        </li>
        <li>
            <div class="policy-num-badge">04</div>
            <p class="policy-list-text">Returned products undergo strict inspection before approval</p>
        </li>
    </ul>
    
    <p>We are committed to maintaining a refined shopping experience built on trust, elegance, and customer confidence.</p>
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
    <ul class="policy-list-numbered">
        <li>
            <div class="policy-num-badge">01</div>
            <p class="policy-list-text">Name and contact details</p>
        </li>
        <li>
            <div class="policy-num-badge">02</div>
            <p class="policy-list-text">Delivery and billing information</p>
        </li>
        <li>
            <div class="policy-num-badge">03</div>
            <p class="policy-list-text">Order and purchase history</p>
        </li>
        <li>
            <div class="policy-num-badge">04</div>
            <p class="policy-list-text">Communication preferences</p>
        </li>
    </ul>
    
    <h3>Our Commitment</h3>
    <ul class="policy-list-numbered">
        <li>
            <div class="policy-num-badge">01</div>
            <p class="policy-list-text">Customer information is never sold or misused</p>
        </li>
        <li>
            <div class="policy-num-badge">02</div>
            <p class="policy-list-text">Secure systems are used to protect personal data</p>
        </li>
        <li>
            <div class="policy-num-badge">03</div>
            <p class="policy-list-text">Information is used only to improve customer experience, order processing, and support services</p>
        </li>
        <li>
            <div class="policy-num-badge">04</div>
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
        
        # Replace the policy content div completely
        $content = $content -replace '(?s)<div class="policy-content">.*?</div>(?=\s*<style id="ultra-responsive-safety">|\s*<!-- ==========================================================================|\s*<footer)', $page.Content
        
        $content | Out-File -Encoding UTF8 $page.File
    }
}
Write-Host "Unified Numbered Badges Applied to Hygiene & Privacy!"
