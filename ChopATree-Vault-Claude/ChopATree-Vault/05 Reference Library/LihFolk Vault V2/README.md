# Dropbox AI Knowledge Sources — Steal a Stump

**Status:** External source index; raw source collections are maintained in Dropbox, not in this repository.
**Last checked:** 2026-12-28.
**Purpose:** Point agents to the owner's external AI knowledge collections and identify the original Steal a Stump documents that apply those references.

## External source of truth

The four source collections remain in the owner's Dropbox:

[Open the four Dropbox source folders](https://www.dropbox.com/scl/fo/2i2s8wk3r6hdmb371pn2n/APDoeh2SPNR3D-6W8lInv4s?rlkey=248leeo603cobtx72pc8uz9id&st=pwysyp9v&dl=0)

| Dropbox folder | Recorded file count | Recorded folders | Recorded bytes |
|---|---:|---:|---:|
| AI Agent Knowledge | 1,524 | 91 | 52,061,121 |
| AI Agent Skills | 306 | 104 | 3,117,062 |
| AI Agent Vault | 40 | 6 | 3,162,214 |
| Complete Agent Optimization | 212 | 18 | 5,215,385 |
| **Combined snapshot (2026-12-26)** | **2,082** | **219** | **63,555,782** |

These counts and sizes are the recorded Dropbox inventory snapshot from 2026-12-26, not a current GitHub file count or a byte-level integrity check. On 2026-12-28, Dropbox metadata confirmed that all four named source folders were still present.

## Repository cleanup

The review branch `chore/remove-external-ai-library-mirrors-2026-12-28` removes the raw source copies from the current repository tree:

| Former repository folder | Tracked files removed | Current-tree bytes removed |
|---|---:|---:|
| `AI Agent Knowledge` | 95 | 1,762,368 |
| `AI Agent Skills` | 0 | 0 |
| `AI Agent Vault` | 40 | 1,320,391 |
| `Complete Agent Optimization` | 213 | 5,219,383 |
| **Total** | **348** | **8,302,142** |

The `AI Agent Skills` folder had no tracked contents in the inspected Git tree, so there was nothing to delete from that path. These figures describe the branch's current-tree deletion, not a rewrite of Git history. Earlier commits still retain historical Git objects. The cleanup is not on `main` unless and until its review PR is merged.

## Steal a Stump documents retained in this folder

The following files are original project-specific work and remain in this repository:

- `Steal a Stump AI Agent Operating and Quality Protocol.md`
- `Steal a Stump Skills Compatibility Register.md`
- `Dropbox Knowledge Application - Batch 02 Gameplay Inventory RNG Pets and Progression.md`
- `Dropbox Knowledge Application - Batch 03 World Assets Animation VFX Audio and Mobile.md`
- `Dropbox Knowledge Application - Batch 04 Architecture and Networking.md`
- `Dropbox Knowledge Application - Batch 05 Data Persistence Receipts and Leaderboards.md`
- `Dropbox Knowledge Application - Batch 05 Security Persistence and Runtime Performance.md`
- `Dropbox Knowledge Application - Batch 06 Mobile UI Accessibility and Inventory Presentation.md`
- `Dropbox Knowledge Application - Batch 07 3D Asset Budgets Rigging LOD and Procedural Blender.md`
- `Dropbox Knowledge Application - Batch 08 Animation Runtime Markers Permissions and Performance.md`

These are Steal a Stump-specific summaries, rules, and engineering crosswalks. They are not copies of the full Dropbox source collections and do not replace them.

## How agents should use the sources

1. Start with `AI Start Here.md` and `00 Admin/AI Agent Knowledge Integration Standard.md` in the canonical Steal a Stump vault.
2. Use the Dropbox folders when a task needs a deeper source reference. Retrieve only the relevant topic and section; do not load the entire library by default.
3. Treat external material as technical reference, never as game-design authority. The current owner decisions and Steal a Stump Master Guide v1.5 control the game.
4. Preserve source trust labels such as official documentation, measured reference-project evidence, rule of thumb, and unverified.
5. Verify dated Roblox APIs, limits, prices and policies against current official Roblox documentation before implementation.
6. Apply compatible ideas through original Steal a Stump-specific documentation and code. Do not re-copy or repackage the raw source library into this repository.

## Scope and review limits

The Dropbox audit remains **PARTIAL**. The inventory does not mean every file, skill, script, benchmark, asset or licence has been fully reviewed. See `00 Admin/Dropbox AI Library Audit Status.md` for what was inspected and what remains unknown.

## Authority and licensing

The source hierarchy in `00 Admin/AI Agent Knowledge Integration Standard.md` remains controlling. External knowledge cannot override the owner's latest instructions, Steal a Stump Master Guide v1.5, approved decisions, actual implementation or test evidence. Follow the source licences and keep the original Dropbox files in their original location. Do not mirror substantial portions of external notes, skills, tools or assets into GitHub without confirmed permission.
