# 1. System Architecture

**How the front and back of your app connect:**
- **Architecture Type:** Serverless Static Single Page Application (SPA).
- **Tech Stack:** 100% Pure HTML5, CSS3, and Vanilla JavaScript. ZERO FRAMEWORKS ALLOWED.
- **Directory & Asset Mapping:**
  - Root: `index.html`, `style.css`, `app.js`
  - UI Assets: `/assets/brand-logo.png`, `/assets/tym-agency-signature-logo.svg`
  - 14 Master Category Folders (e.g., `/assets/attigai/`, `/assets/jimikki/`, `/assets/valayal/`) mapping to exactly 6 items each (`attigai-1.jpg` to `attigai-6.jpg`).
- **State Management (Vanilla JS):**
  - **Infinite Feedback Slider:** CSS Keyframes handling a continuous horizontal loop, combined with JS event listeners (`mouseenter`, `mouseleave`, `touchstart`, `touchend`) to trigger `animation-play-state: paused;`.
  - **FAQ Accordions:** DOM manipulation for the sliding expansion of the 5 Q&A nodes.
  - **Hidden Portal:** Tier 1 (14 master categories) to Tier 2 (isolated product cards) transition rendering logic inside the side-drawer.
  - **Policy Modal:** Trigger logic for the "VIEW OUR CARE POLICY →" sheet overlay.
