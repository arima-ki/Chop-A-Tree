# Version 84-derived Backend Foundations Candidate

**Branch:** `gameplay/version-84-backend-foundations-2026-12-31`  
**Baseline:** `baseline/rustudio-version-84-2026-12-31`  
**Place:** `ChopATree_Phase0_Test`, PlaceId `122381743902063`, UniverseId `10787052135`  
**Working place version observed:** 85 (Android / Rustudio Edit)

This candidate carries selected backend repairs for D77. It is separate from `main` and has not been merged or published. Version 84 source protection is archived on the baseline branch. Current source files under this directory reflect the modified implementation candidate.

The current Rustudio working state compiled 48/48 active Lua source containers and passed 96/96 individual MOCK/STUDIO Edit checks. That does not prove real DataStore persistence, Play integration, client transport, multiplayer, mobile performance or LIVE behaviour.

Keep the following gates closed until approved inputs exist:
- tree spawning without templates, markers and approved spawn cap/clearance;
- planting without Branch model/plot bounds and approved reach;
- watering without Watering Pot adapter and approved `WaterReachStuds`;
- converter interaction without the supplied per-plot model and server-side proximity adapter;
- bat/chopping/pickup without their approved geometric ranges.

Do not change the current Master Guide or Field Directory based on this implementation checkpoint; no design decision was changed. See the Backend Foundations Candidate Evidence report under `03 Development/01 Phase 0 - Foundation/08 Evidence and Results/`.
