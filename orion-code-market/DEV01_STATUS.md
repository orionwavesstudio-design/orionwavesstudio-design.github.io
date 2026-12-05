# Orion Code Market — DEV-05 status (2026-12-05)

Phase 0 V5.2 is approved for development; public deployment remains unapproved.

## DEV-05 release candidate (local ZIP)
The conversation artifact `Orion_Code_Market_DEV05_SITE_COMPLET_QA.zip` contains:
- 12 independent FR/EN pages, one shared `assets/site.css`, one shared `assets/site.js`.
- QA report and reference screenshots.
- Direct French home launcher and safe PowerShell synchronization instructions.
- Noindex rules and placeholder legal copy, since publication is blocked.

Local QA: **48/48 browser render cases** passed using HTML with styles/scripts injected because direct HTTP access was blocked by the test sandbox. Link validation, component parity and mobile menu tests passed. A real Windows browser check of the exact synchronized files is still required. Actual mail-client dispatch was not tested.

## GitHub source parity
**Not synchronized.** This branch still contains the legacy staged single-page site and companion English page. Do not merge it as a final release. The ZIP is the newer file bundle, not this branch content.

Next: synchronize the complete `orion-code-market/` subtree via `SYNC_TO_GITHUB.ps1` or an equivalent controlled Git workflow; validate hashes and rerun browser QA on that exact commit.

No public site change, no merge to main, no promise of commercial availability.