# 4. Discovery Phase

**A reality check for impossible ideas or budget issues:**

- **Budget Limits:** STRICTLY ZERO. Project must be purely static to allow immediate free-tier hosting.

- **Performance Risk 1 (DOM & Image Heavy):** Loading 84 high-res items (14 categories x 6 items) simultaneously will crash mobile browsers. 
  - *Mitigation Plan:* Implement strict `loading="lazy"` attributes on all images and conditionally inject Tier 2 product cards into the DOM using Vanilla JS only when a Tier 1 category is clicked.

- **Performance Risk 2 (CSS Animations):** The 20-card infinite slider running constantly could cause battery drain or lag on budget devices. 
  - *Mitigation Plan:* Force hardware acceleration using `transform: translate3d` alongside the `animation-play-state: paused` interaction.

- **Workflow Feasibility Check:** Enforcing "Zero Advance Booking" and "Physical Government ID checks" purely via text requires the business logic to rely entirely on the manual WhatsApp chat flow. This is feasible, highly professional, and perfectly aligned with the zero-budget limits while maintaining Sabesh-level premium trust.
