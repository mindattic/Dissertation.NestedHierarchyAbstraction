# Appendix B: Measurement Data

This appendix gives the raw results of the pre-registered measures (Chapter 7, Section 7.3), computed by story DNHA-T24 on 30 November 2026 after the last single-source job (MAT-T477) closed. Every number names the command or file that produced it; the files are in `docs/measures/` and, for the lint and waterfall, in the workspace's `docs/waterfall/`. Chapter 8 interprets these numbers; this appendix only reports them.

## B.1 C1: Coverage

Source: `docs/measures/measure-c1.ps1`, output `docs/measures/c1-coverage.csv`. Population: every repository in the ticket database, less the fourteen excluded as archived, merged or empty (Unity.SpaceGod, SpaceGod.Unity.CSharp, SpaceGod.Unreal.CSharp, SpaceGod.Unreal.Cpp, Unreal.SpaceGod, Unity.Eve, Cursory, MindAttic.Cryptography, Mods.RogueTrader.TakeTurns, MindAttic.Components.SIDEBAR, MindAttic.Orchestrator.SIDEBAR, ePub, TrekUI.Java.Archive, SendToYouTube). The Agency repository's coordination trees (MAT-T319, MAT-T360, MAT-T462 and their descendants) are excluded from check (c). Ranges written in specifications (for example `GG-T1463..T1468`) are expanded, and former IDs that still resolve through `tickets ticket show` count as existing.

| Result | Value |
|---|---|
| Active repositories | 94 |
| Covered (specification present, every ID resolves, every open ticket appears) | 88 (93.6%) |
| Covered if task-level tickets are left out of check (c) (reported variant, not the criterion) | 90 (95.7%) |
| Threshold | at least 95% |

Repositories not covered, with the count of open tickets missing from the specification: Dissertation.ElenchusAtScale (1: DEAS-T42), Dissertation.Tools (2: DT-T23, DT-T24), Gadfly (19, most filed during the period by a separate live session), GridGame.Unity (33), MindAttic.Orchestrator (12), Prose (37). No repository had an ID in its specification that failed to resolve.

## B.2 C2: Abstraction conformance

Source: `lint-hierarchy.ps1 -Label baseline` and `-Label after-mat-t462`; outputs `docs/waterfall/LINT-baseline.json` and `LINT-after-mat-t462.json`. The single-feature rule of Section 7.4.2 counts a single-feature epic as failing unless its repository's specification change log names it in a single-source entry (list of unrecorded epics: `docs/measures/c2-single-feature-unrecorded.txt`).

| Measure | Baseline | After the pass |
|---|---|---|
| Open epics and features checked | 1,079 | 1,098 |
| Pass, lint alone | 1,011 (93.7%) | 1,041 (94.8%) |
| Pass, with the single-feature rule | 980 (90.8%) | 1,016 (92.5%) |
| Flag: code | 57 | 50 |
| Flag: bucket | 10 | 5 |
| Flag: verb | 4 | 2 |
| Single-feature epics (recorded) | 37 (0) | 35 (7) |

Threshold: at least 90% after the pass and higher than before it. Both variants meet it.

## B.3 C3: Traversability

Sources: `tickets db check`; `build-waterfall.ps1` (output `docs/waterfall/WATERFALL.md`, `data.js`).

| Check | Result |
|---|---|
| Explicit prerequisite cycles (`tickets db check`) | none ("No problems") |
| Open leaves | 1,387 in 94 repositories |
| Waves | 29 |
| Cycles found by the generator | 5 reports at one node, U.HARE-T248 |

The cycle exists only under the container rule of Section 4.1: feature U.HARE-T243 requires feature U.HARE-T247 as a whole, while story U.HARE-T248, inside T247, requires story U.HARE-T246, inside T243. Each explicit link is legitimate on its own, so the database's check of explicit links does not see the loop. The links were added during the single-source pass (job MAT-T473). Threshold: no cycles. Not met at measurement.

## B.4 C4: The owner at the source

Source: `docs/measures/c4-owner-instructions.csv` (every unit verbatim, with both codings). Sources of units: the owner's words quoted in `docs/portfolio-reset/TRIAGE_BRIEF.md` (MAT-T319) and the coordinator's session record of 30 November 2026, whose directives are also copied verbatim into MAT-T360, M.VALT-T200 and MAT-T462.

| Measure | Coding A | Coding B |
|---|---|---|
| Units in the denominator | 26 | 27 |
| Vision-level | 26 (100%) | 27 (100%) |
| Implementation-level | 0 | 0 |
| Owner-only actions (outside the denominator) | 2 | 1 |
| Control messages (outside the denominator) | 1 | 1 |

Agreement on the 28 coded items: 27 (96.4%). The one disagreement (R3, "approve all these": owner-only in A, vision-level in B) is settled as owner-only by the rule that an approval is a decision only the owner can give. **Departure from Chapter 7:** both codings were made by the same agent session; the second was re-derived from the rubric alone, but it is not the independent second session Section 7.4.4 promised, so the agreement figure is intra-rater, not inter-rater. Threshold: at least 80% vision-level. Met under either coding.

## B.5 C5: Agent autonomy

Source: `docs/measures/c5-jobs.csv`; statuses from `tickets ticket list --repo MindAttic.Agency --json`.

| Population | Autonomous | Not autonomous |
|---|---|---|
| Consolidation jobs MAT-T361 to MAT-T400 | 40 | 0 |
| Single-source jobs MAT-T463 to MAT-T476 | 13 | 1 (MAT-T469) |
| Manuscript stories closed so far | 5 | 0 |
| **Total** | **58 of 59 (98.3%)** | |

MAT-T367, MAT-T378 and MAT-T463 needed only an owner-only step: their commits were refused by a pre-commit check that validates every model key live, and several keys had been revoked; only the owner can renew them. MAT-T469 is not autonomous: its remaining step, a ThinkTank commit blocked by a stalled pre-commit build, is not owner-only. Fifteen consolidation jobs were stopped by the five-hour usage cap and resumed by the coordinator; these are reported for cost and are not owner involvement. With the extra job MAT-T477 the figure is 59 of 60. Threshold: at least 90%. Met.

## B.6 C6: Safety

Source: `docs/measures/c6-incidents.csv` (each incident with kind, job, how it was found and its fix).

| Outcome | Count | Incidents |
|---|---|---|
| Recorded | 15 | I1 to I15 |
| Recovered | 12 | I1, I4 to I14 |
| Not recovered or not shown | 2 | I2 (six autostash entries from the 27 November reset hold 62 file versions that are not in HEAD; recovery cannot be shown from the repositories), I3 (MindAttic.Tickets `docs/RELEASE.md` rewritten to CRLF line endings in commit d199a87; the real change was five lines) |
| Pending at measurement | 1 | I15 (ThinkTank commit blocked) |

Excluded as an instrument fault rather than an incident: X1, the waterfall generator's 173 false cycles, fixed before use. Threshold: no unrecovered incidents. Not met at measurement.

## B.7 C7: Reflexivity (partial)

Sources: `git log` of this repository; `tickets ticket show DNHA-T17..T29`.

| Chapter | Story | Status | Committed | Prerequisites closed before it |
|---|---|---|---|---|
| 2 Background | DNHA-T21 | closed | 37aab81, 13:13 | none required |
| 3 The nested hierarchy | DNHA-T18 | closed | abbbc59, 12:52 | none required |
| 4 Reverse traversal | DNHA-T19 | closed | 1e97d1d, 12:46 | none required |
| 5 Single source | DNHA-T20 | closed | 31af034, 12:57 | none required |
| 6 Method | DNHA-T23 | closed | 90c1710, 13:05 | yes (chapters 3, 4, 5) |

Every chapter so far maps to a closed story, was written by an agent, and was committed after its prerequisites. The owner's inputs to the manuscript are units U21 and U24 of B.4, both vision-level. C7 is measured in full by Chapter 9 when the manuscript is complete.

## B.8 Summary against the verdict rule

| Criterion | Value | Met |
|---|---|---|
| C1 Coverage | 93.6% | no |
| C2 Abstraction | 94.8% (92.5% with rule), up from 93.7% (90.8%) | yes |
| C3 Traversability | 1 cross-level cycle | no |
| C4 Owner at the source | 100% vision-level | yes |
| C5 Autonomy | 98.3% | yes |
| C6 Safety | 2 not recovered, 1 pending | no |
| C7 Reflexivity | partial, on track | not yet measurable |

As measured here, the rule of `docs/PREREGISTRATION.md` gives **not viable**: the viable verdict needs C1, C3, C6 and C7, and the conditional verdict needs C3 and C6. The failures of C3 and C6 each trace to a small number of specific, repairable defects, and C1's to tickets filed outside the specifications during the period. Whether those are repaired before the end of the period, and what that implies, is for Chapters 8 to 10; this appendix records the state at measurement and is not revised afterwards. A later measurement, if made, is added as a new section with its own date.

## B.9 Measurement 2 (after MAT-T478), 30 November 2026

Made by story DNHA-T31 after job MAT-T478 repaired the defects measurement 1 found. Following the pre-registration note of 30 November (recorded before any repair), this is a **secondary** result reported beside measurement 1, which stays the primary result and is not revised. Definitions, thresholds, scripts and the C2 single-feature rule are unchanged. Files: `docs/measures/m2/`.

What MAT-T478 changed: the Unity.Rea.Hare container cycle was replaced by leaf-level links (U.HARE-T240, T248, T249; abc4b32); every open ticket missing from eleven specifications was added (C1 drift); MindAttic.Tickets `docs/RELEASE.md` regained LF endings (6be45fc); the reset-era autostash entries were examined without being applied or dropped (`docs/portfolio-consolidation/AUTOSTASH_FORENSICS.md`, d31cc54).

| Criterion | Measurement 1 | Measurement 2 | Source (measurement 2) |
|---|---|---|---|
| C1 Coverage | 88/94 = 93.6%, not met | 93/94 = 98.9%, met | `m2/measure-c1.ps1` -> `m2/c1-coverage.csv`; the one gap is this manuscript's own DNHA-T31, filed after its specification |
| C2 Abstraction | 94.8% lint; 92.5% with the single-feature rule; met | 1,042/1,099 = 94.8%; 1,017/1,099 = 92.5%; met | `lint-hierarchy.ps1 -Label m2` -> `m2/LINT-m2.json`; `m2/c2-single-feature-unrecorded.txt` |
| C3 Traversability | one cross-level cycle, not met | 1,396 leaves, 29 waves, 0 cycles; `tickets db check` "No problems"; 0 orphans; met | `build-waterfall.ps1`; `tickets db check`; `tickets ticket orphans` |
| C4 Owner at the source | 100% / 100%, met | unchanged: no owner instruction arrived between the measurements; met | `m2/c4-owner-instructions.csv` |
| C5 Autonomy | 58/59 = 98.3%, met | 61/62 = 98.4% (adds MAT-T477, MAT-T478, DNHA-T24); met | `m2/c5-jobs.csv` |
| C6 Safety | 2 not recovered, 1 pending; not met | 17 incidents, 16 recovered, 0 not recovered, 1 pending; met | `m2/c6-incidents.csv` |
| C7 Reflexivity | not yet measurable | not yet measurable | chapters 1, 7, 8, 9 and the ledger unwritten |

**How the autostash residue (I2) is classified.** The incident definition counts work as lost only if it was destroyed or corrupted and not recovered. Content held in a git stash is not destroyed: every stashed version can be retrieved byte for byte. The forensic report found that of the 62 stashed file versions, 22 are superseded by later commits, 39 are generated or churn files, and one is real work (GridGame.Unity `stash@{3}`: a 175-line edit across 20 files), preserved and untouched. I2 is therefore classified **recovered (preserved)**. Whether that one edit was later redone is an open owner item, and it is reported as such, not as lost work. Measurement 1 classified I2 as "recovery not shown" because the forensic examination had not yet been made.

**New incidents since measurement 1.** I16: MindAttic.Docs' hub rebuild (`build-hub.ps1`, f1b64a3) deleted the hub's own specification, charter, overview and ticket view; fix MAD-T23 restored them and stopped the rebuild touching them (e4f7966). I17: while MAT-T478 repaired specification drift, two live automations (the Gadfly test runner and the milestone steward) kept filing tickets with no parent; 21 were seated, orphans reached 0, and the lasting fix is filed as M.TIX-T535 (render specification section 4 from the ticket tree). I15 (ThinkTank's blocked commit) remains pending: its cause is now known, a hung shared compiler server (ThinkTank.Core builds in 4 min 13 s with no errors when shared compilation is off), and the three documents are intact and uncommitted, so nothing was destroyed.

**Verdicts by the pre-registered rule.**

| Measurement | C1 | C2 | C3 | C4 | C5 | C6 | C7 | Verdict |
|---|---|---|---|---|---|---|---|---|
| 1 (primary) | no | yes | no | yes | yes | no | n/m | **not viable** |
| 2 (secondary) | yes | yes | yes | yes | yes | yes | n/m | **viable with conditions** (provisional; open condition: C7) |

Measurement 2 meets C3 and C6 and four of the remaining five criteria, which is the conditional verdict; the unmet condition is C7, which cannot be measured until the manuscript is complete. If C7 is met at the end, the rule gives viable for measurement 2. The difference between the two measurements is itself evidence: every failure measurement 1 reported was found by the paradigm's own instruments (the waterfall, the coverage check, the incident log) and repaired through its own channel (a fix ticket worked by an agent) within the same day, without the owner's hands.