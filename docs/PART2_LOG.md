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

**L5. Moving the plan tools into their owner (Tickets) exposed the joints the plan had not named.** Three agents
worked MindAttic.Tickets at once: the roadmap (M.TIX-T540 to T542), the reasoning commands (`tickets reason`,
`tickets gaps`, M.TIX-T549, T550, closed) and the plan-check commands (`tickets ledger` landed, M.TIX-T552, df5b95a).
Findings, each from the agents' own reports: (a) the two command stories both had to edit one registration file
(`Program.cs`) and one docs page; "commit by path" takes the whole file, so one agent's commit swallowed the other's
lines, main briefly referenced commands with no code, and one commit was absorbed into another's (df5b95a holds both
T552 and T549; registration re-landed as b4fe797). The shared registration point was connective tissue between two
sibling stories, and no story owned it: exactly what a membrane is for, found by collision instead of by planning.
(b) Agents in one session shared one scratch folder and overwrote each other's commit-message files. (c) Hidden
prerequisites: referencing Legion forced a Vault upgrade (6 to 7) that neither story named; model-key health decided
which model answered (xai, because Claude and ChatGPT had no key). (d) `reason` was specified for "a repo's milestone",
but milestones are not tickets and have nowhere to hold a design. (e) `gaps` saw one level of children and proposed a
link that already existed one level down. (f) Test runs of the new ledger overwrote real ledgers (restored from git).
Filed from these: M.TIX-T610 (a milestone's design home), T611 (gaps sees the whole subtree), T612 (reasoning checks
its model), T613 (proposed stories named properly). Refinement R6 (method): when two sibling leaves must edit one shared
file (a registration point, an index, a shared doc), that edit belongs to their container's membrane, not to either
sibling; and each agent writes scratch files only in its own folder.

**L6. Four tensions Chapter 10 found in the method, and the coordinator's decisions (refinements R7 to R10).**
(1) R1 against the debt rule: assigning a multi-story file to its feature makes 100% easier to reach. Decision (R7): a
file may go to the lowest ticket covering all it serves only when everything it serves sits under that one ticket and
the file has one reason to change; a file serving stories in two features, or mixing concerns, is debt, however small.
The pilot's `Plugin.cs` (one feature, one hook) stands; the rule is now checkable. (2) The plan's owner sits near the
end of the order (MindAttic.Tickets, 82 of 89) while the method's own tools belong to it. Decision (R8): pulling forward
covers not only leaves another leaf requires but any story the method itself requires (its tools and views); those are
built first, in their owner repo, whatever its place, and recorded as pulled forward. Today: M.TIX-T540 to T554. This
is the pre-registered counter-finding in its mild form (a simple repo did not wait on a complex one, but the method
did), and Chapter 11 reports it as such. (3) Agents verify by building only, so what proves a membrane? Decision (R9): a
membrane's evidence is the build plus one recorded run of the joined flow that is not a test suite (launch the app, run
the CLI or tool on real input, play the level once where a harness exists, check the published artifact), written in
the membrane's close note; where only the owner can run it, the membrane stays open as an owner step. A membrane closed
with no change and no recorded run is the "empty ceremony" the pre-registration names and is reported as such. (4) The
ledger tool writes into the repos it checks, and test runs overwrote real ledgers. Decision (R10): ledger and plan
check take `--out` / compute in memory; only the repo's own build-up step writes `docs/CODE_LEDGER.md`. Also noted:
R5 (`props|targets` in the source pattern, Agency a057c46) and `htm` (Agency 65884f5) were tool fixes made by the
repos 2 to 5 agent; their log entries come from that agent. The complexity measure (one open leaf weighs as 1,000
lines) ranks MindAttic.Relay 69th with 0.1 KLOC and 60 leaves, and Prose's 1.8 million lines include generated code;
both are reported as limits of the measure, not corrected, since the order was fixed before the pilot.
