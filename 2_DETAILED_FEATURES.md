# 2. Detailed Features

**A specific list of what the app does:**
- **Dynamic 14-Category Menu (Hidden Drawer):** A side-drawer portal. Tier 1 shows 14 master category cards. Clicking one reveals Tier 2 (up to 6 individual product cards named `attigai-1` to `attigai-6`).
- **Automated WhatsApp API Routing:** Action buttons ("BOOK ON WHATSAPP", "CHAT WITH US", "BOOK INSTANT INQUIRY") redirect to `https://wa.me/916381649243` with a pre-filled payload string: "Hello TYM Jewellery ... I’m interested in this collection. Could you please share more details and pricing?"
- **Care Policy Modal:** A button `VIEW OUR CARE POLICY →` that opens a slide-out sheet detailing 100% BIS Hallmarking, Zero-Advance local desk handover, and Medical-Grade Ultrasonic Sanitization (chemical-free) protocols.
- **Infinite Feedback Slider:** A continuous horizontal scrolling CSS animation track. Explicit rule: The animation must pause immediately (`animation-play-state: paused`) when the user hovers with a mouse or touches on mobile.
- **Interactive FAQ Accordion:** 5 specific question blocks that smoothly slide down to reveal answers using Vanilla JS and CSS transitions.
