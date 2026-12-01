# Part II log: building up (raw record for chapters 10 and 11)

Dated entries, written as things happen, before any Part II measurement. Each names its evidence. Chapters 10 and 11
cite this file; it is not edited after the fact except to add entries.

## 2026-11-30

**L1. The method and its tools were written before any repo was built.** `mindattic-agent-standard/docs/build-up.md`
(root 6234973); `MindAttic.Agency/shared/buildup/` build-order, code-ledger, membranes (5ded6c0); pre-registration
`docs/PREREGISTRATION-PART2.md` (aeec7e2). Build order: 89 numbered repos; repo 1 Mods.GTFO.SkipDrop; Prose, Gadfly,
GridGame, SpaceGod and satellites pinned 83 to 89. Nine folders on disk carry code with no open plan (archived on
GitHub, or no open work) and are listed apart, unnumbered.

**L2. The pilot, repo 1, Mods.GTFO.SkipDrop.** Ledger before: 0 of 3 source files accounted. The code was real and
planned, yet no file reached a seated ticket: the consolidation (MAT-T399) had filed the product's built stories
(G.SD-T36 to T40) without commits, and the commits named older fix tickets that were never seated in the tree. Comb:
`src/` and `tests/` assigned to feature G.SD-T35 (one file implements all five of its stories); `build.ps1`, which no
story covered, got a built story S1.2.2 (G.SD-T42) in the tree and the SPEC. Ledger after: 3 of 3 (f5be6b8). Membranes:
none needed (the one open epic had one feature with one story). Build: the one open leaf, G.SD-T30, closed (a898eaf),
rolling up its feature and epic. Owner step left: the milestone check (the skip works on the current game build).

**L3. Refinements from the pilot.** (R1) A file that serves several stories of one feature is assigned to the lowest
ticket that covers all of it, here the feature. (R2) The ledger credited every file touched by the repo's first
commit to the ticket whose `ref` named that commit; a ticket ID in a commit subject now wins, and a ref match counts
only when nothing else does. (R3) The ledger was written with CRLF line endings, so agents' assignments failed to
parse; fixed. (R4) The pilot could not test membranes; the first repo with a container of two or more parts
(Mods.RogueTrader.Shared, epic RTS-T16) is the first test.

**L4. The transfer of the roadmap (an ownership correction found by the owner).** The owner, viewing the roadmap
page (a drill-down of repos, epics, features and stories with progress), said it "belongs in Tickets not the
Orchestrator", and that Tickets "should be more than a dumping ground of tickets it need to actually go through and
test and architecture and think about what needs to be built and why and to reason out what stories are needed between
the stories". The record bears the first point out: Tickets' own specification already held the roadmap as F8.1
"Milestone tree view" (M.TIX-T396, MS-15), but Orchestrator built it (M.ORCH-T2392, T2394, T2399), a second owner for
the plan's view, which the single-source rule forbids and none of the three planning passes caught. Filed: the
roadmap model, page and cross-app opening under M.TIX-T396 (M.TIX-T540 to T542), Orchestrator's removal after them
(M.ORCH-T2525), and a new Tickets epic, "The plan reasons about itself" (M.TIX-T543): every story says why (T548), an
architecture pass before building (T549), reasoning out the stories between stories (T550, T551, the membranes tool
moving into Tickets), and the plan tested before it is built on (T552 code ledger, T553 build order, T554 plan check).
The build-up tools written in MindAttic.Agency are therefore a stopgap: their owner, by the source's own table, is
Tickets. This is the second ownership correction made by the owner rather than by the system (the first was the
credential case, Chapter 5), and it bears on R6 and on the human's role: the visionary caught what the rubric did not.
