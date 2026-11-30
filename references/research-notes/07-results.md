# Research notes: Chapter 7 (Results)

No external work is cited in Chapter 7. Every claim is about the case, and every number comes from one of the sources
below. Computations made for this chapter (not already in Appendix B) are recorded here so they can be re-run.

## Sources read
- `D:\Projects\MindAttic\docs\portfolio-reset\TRIAGE_BRIEF.md` and `RESULTS.md` (reset, MAT-T319): owner's words,
  per-repository table, "Totals".
- `D:\Projects\MindAttic\docs\portfolio-consolidation\BRIEF.md`, `RESULTS.md` (MAT-T360): brief, per-job rows,
  "Totals", "For the owner"; MAT-T360 description and note (owner's instruction and redirection).
- `D:\Projects\MindAttic\docs\portfolio-consolidation\SOURCE_TO_SEA_BRIEF.md`, `SOURCE_TO_SEA_RESULTS.md` (MAT-T462):
  per-job rows, incidents, missing owner stories; `AUTOSTASH_FORENSICS.md` (MAT-T478).
- This manuscript's `chapters/91-appendix-data.md` (B.1 to B.9), `docs/PREREGISTRATION.md` (measurement notes),
  `docs/measures/` and `docs/measures/m2/`.
- `D:\Projects\MindAttic\docs\waterfall\` (WATERFALL.md, data.js generated 2026-11-30 14:05, LINT-baseline.json,
  LINT-after-mat-t462.json).

## Computations made for Chapter 7
1. **Table 7.1 totals** are sums of the per-job rows of `SOURCE_TO_SEA_RESULTS.md` (MAT-T463..T475): renames
   31+29+29+26+28+23+8+19+27+25+15+9+44 = 313; requires 58+37+12+11+27+34+43+14+77+48+120+7+22 (+1 by T476) = 511, of
   which the rows name 52 as cross-repository (two rows did not separate them); buckets dissolved 14, reworded 10;
   platform re-points 27. Self-reported by the jobs; not independently recounted.
2. **Renames in the ticket history.** `MindAttic.Tickets/data/Tickets.sql` (dump written 2026-11-30 20:10 UTC),
   rows `INSERT INTO ticket_events ... 'name', '<old>', '<new>'` on 2026-11-30 between 18:00Z and 23:59Z with a
   non-empty old name: 287 events on 287 tickets; first at 18:29:47Z; 284 on epics and features (levels from
   `tickets ticket list --json`).
3. **Renames before the C2 baseline.** Baseline `generated` = 2026-11-30 12:34 local = 18:34 UTC. Epic and feature
   renames before 18:34:00Z: 143. Re-scoring the earliest old name of each of those 143 with the lint's name rules
   (`lint-hierarchy.ps1`: code, bucket unless "polish", leading verb): 8 fail; the same tickets failing at the baseline:
   11. Estimated true-before pass rate (names only): (1011 - (8 - 11)) / 1079, i.e. not below the recorded 93.7%.
   Example history rows: MAU-T27 "Bug hunt" -> "Package core without known bugs" (18:30:07Z); M.COMP-T246 "Release
   hygiene" -> "Every release proven" (18:30:20Z); AUT-T54 "3.0 documentation" -> "Polish and release 3.0"; AUT-T57
   "Dataset management" -> "Datasets can be removed".
4. **Specification changes.** For each of the 94 repositories with `docs/SPEC.md`:
   `git log --since 2026-11-29 --format=%h -- docs/SPEC.md` counted 215 commits in total, median 2; 3 repositories with
   one, 68 with two, 23 with three or more; maximum MindAttic.Orchestrator 6, then Gadfly, Prose, MindAttic.Tickets and
   MindAttic.Docs 4. Change-log rows (`^| 2026-` in each SPEC): 215 in total, median 2.
5. **ECOSYSTEM.md history.** `git log -- docs/ECOSYSTEM.md` in the workspace repository: d4276c3 12:25 (created),
   11aefa6 12:34, 1a27d71 13:00; both later commits additive.
6. **Waves and owner steps.** From `docs/waterfall/data.js` (generated 14:05; 1,396 leaves, 29 waves): platform
   repositories as listed in ECOSYSTEM.md section 2.1 (446 leaves, median wave 0, mean 1.44); products (950 leaves,
   median wave 2, mean 4.75). Owner steps = leaf names matching `owner|sign-?off|hands-on|purchase|approve|account|
   keystore` (case-insensitive): 96 leaves, median wave 5; 30 of the 175 leaves in waves 10 and later; in 25 of 94
   repositories the deepest leaf is an owner step; the deepest leaf of all (wave 28) is GGS-T70 "Owner signs off the
   finished Studio". Leaves with at least one prerequisite in another repository: 126. Wave histogram at measurement 2:
   0=543, 1=175, 2=139, 3=84, 4=63, 5=92, then a tail to 28=1.

## Limits
- The owner-step classification is by name pattern and will miss owner steps named otherwise.
- The job-report totals in Table 7.1 are the agents' own counts.
- The ticket-history dump ends at 20:10 UTC; renames after it are not in computations 2 and 3.
