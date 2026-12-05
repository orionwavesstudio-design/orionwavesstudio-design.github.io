# Orion Code Market — DEV-01 (2026-12-05)

Phase 0 V5.2 explicitly approved for **development**, not for publication.

## Repository staging
This isolated branch currently contains:
- `orion-code-market/index.html`: self-contained French development baseline
- `orion-code-market/en.html`: standalone English development page
- `orion-code-market/preview-v52.html`: archive of Phase 0 concept
- `/index.html`: scoped PRO/B2B menu link and professional homepage panel, changed **only on this branch**

## Local optimized build
A separate **12-page HTML build**, with independent SEO-friendly FR/EN routes, shared CSS/JS and a 93/93 static-check report, has been packaged as `Orion_Code_Market_DEV01_Complet.zip` in the ChatGPT conversation. It is not yet synchronized to GitHub. Do not mix the staged SPA and the standalone build in a release.

## Windows QA
`OWS-TEST-WIN11` cloned this branch. Real Microsoft Edge headless screenshots were generated for French desktop, English desktop and a narrow viewport. Desktop renders were visually reviewed. The narrow screenshot remains inconclusive due to clipping / headless viewport constraints. No actual emails were sent.

## Blockers to release
- Synchronize the final multi-page package and re-run tests on the exact branch version.
- Complete and validate legal notices and GDPR privacy information.
- Confirm authentic Business Suite screenshots, current feature/version status, third-party rights, and sale/licence terms.
- Validate mailto interactions and narrow/mobile devices.
- Obtain separate authorization to merge and publish.

**Never merge this branch into main or publish it without final review.**
