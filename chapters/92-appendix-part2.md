# Appendix C: Part II Data and the Refinement Index

This appendix summarises the Part II measurements and maps every refinement of the build-up to the principle of Chapter 5 that absorbs it. The full measurement reports are supplementary data S2 (P1) and S3 (P2 and its re-measure); the raw log is S1. Nothing here adds a value not in those sources.

## C.1 Part II measurements

**Table C.1.** P1, P2 and the re-measure (S2; S3).

| Criterion | P1 (repository 1) | P2 (repositories 1 to 10) | Re-measure | Bar |
|---|---|---|---|---|
| B1 Comb completeness | 1 of 1; 3 of 3 files | 10 of 10; 141 of 141 files | 10 of 10; 141 of 141; installed tool agrees | ≥ 95% |
| B2 Debt resolved | 0 filed (vacuous) | 12 of 15, 80.0% | 12 of 15, 80.0% | ≥ 90% |
| B3 Membrane coverage | 0 of 0 (vacuous) | 10 of 11, 90.9% (P1 reading) | 11 of 11, 100% | 100% |
| B4 Pyramid order | 0 (vacuous) | 2 intended / 9 literal | 4 intended / 11 literal | 0 |
| B5 Autonomy | 2 of 2, by proxy | 60 of 60, by inference | 62 of 62, by inference | ≥ 90% |
| B6 Safety | 0 | 0 unrecovered in 63 commits | 0 unrecovered in 65 commits | 0 |
| B7 Refinement | R1 to R4 | 19 attributed, 1 shared, 5 between repositories | (R104 added) | none |
| Verdict | none drawn | not viable | not viable | |

**Ledger rows per repository at P2** (committed ledger; S3, B1): 3, 9, 20, 16, 6, 33, 14, 7, 24 and 9 files for repositories 1 to 10 in build order, 141 in all, every row hand-assigned. **Debt tickets** (S3, B2): 15 filed in seven repositories; the open three are C2SD-T101 (an owner step), RTB-T294 (requires an unapproved story, M.LEGN-T145) and GAM-T101 (requires the pin move G.EZ-T165). **Membranes** (S3, B4): 16 in the sample at P2, 11 closed, of which six closed on a recorded run and five were filed closed as built membranes. **Early roll-ups** (S3): UNRE-T6 and GES-T39 at P2; GAM-T74 and GES-T29 added at the re-measure once their membranes (GAM-T102, GES-T44) existed.

**The readings used** (Section 6.4): B3 counts containers open at the start of the build-up with two or more parts, as at P1; B4's primary figure counts containers that were open during the build and closed before their membrane; the literal figure adds epics filed closed whose built membranes were recorded afterwards. B4 is held strict: a repaired violation still counts (S1, L49).

## C.2 Refinement index

Each refinement R1 to R104 of the build-up log (S1) is listed with a one-line gist, the log entry that records it, and the section of Chapter 5 whose principle absorbs it. Gists paraphrase the log; the log's wording governs.

**Table C.2.** Refinements by principle.

| Section | Principle | Count | Refinements |
|---|---|---|---|
| 5.1 | Claims are not evidence | 30 | R1, R2, R5, R7, R11, R12, R16, R20, R22, R23, R27, R29, R34, R38, R39, R43, R44, R50, R53, R54, R57, R68, R69, R70, R72, R73, R82, R98, R99, R100 |
| 5.2 | The joint is a first-class unit of work | 13 | R4, R6, R13, R17, R41, R52, R71, R76, R80, R87, R88, R91, R92 |
| 5.3 | Proof is a recorded run of the behaviour claimed | 15 | R9, R15, R31, R32, R58, R64, R66, R67, R81, R85, R86, R90, R94, R96, R97 |
| 5.4 | Scope binds agents, not priority | 5 | R25, R28, R42, R62, R65 |
| 5.5 | A fix counts only once installed and observed | 7 | R3, R10, R21, R33, R37, R49, R103 |
| 5.6 | The machine is part of the build | 11 | R45, R46, R47, R55, R74, R75, R77, R78, R79, R84, R89 |
| 5.7 | Every concern has one owner, and work moves to it | 12 | R8, R14, R19, R35, R36, R40, R48, R60, R61, R83, R95, R101 |
| 5.8 | What only the Visionary can decide is routed | 10 | R18, R24, R26, R30, R51, R56, R59, R63, R93, R102 |
| 5.9 | Repair can expose what a miss masked (measurement) | 1 | R104 |

**Table C.3.** Every refinement.

| # | Refinement (gist) | Log entry | Principle |
|---|---|---|---|
| R1 | A file serving several stories of one feature goes to the lowest ticket covering all of it | L3 | 5.1 |
| R2 | A ticket ID in a commit subject beats a reference-hash match | L3 | 5.1 |
| R3 | The ledger tool wrote CRLF and broke its own parsing; output is LF | L3 | 5.5 |
| R4 | The pilot could not test membranes; the first container of two parts is the first test | L3 | 5.2 |
| R5 | Build-kit property and target files are source | L7, L11 | 5.1 |
| R6 | An edit two siblings must both make belongs to their membrane; scratch files only in one's own folder | L5 | 5.2 |
| R7 | A file is assigned upward only if it has one reason to change; otherwise it is debt | L6 | 5.1 |
| R8 | Pull forward covers the method's own tools, built first in their owner | L6 | 5.7 |
| R9 | A membrane closes on the build plus one recorded joined run | L6 | 5.3 |
| R10 | Measurement and plan checks write to a scratch file; only the unit's own step writes its ledger | L6 | 5.5 |
| R11 | Static pages are source | L10 | 5.1 |
| R12 | A history credit is a claim, not an account; the comb reads the file | L11 | 5.1 |
| R13 | Debt under a closed container does not reopen it; an entry point is the built membrane | L11 | 5.2 |
| R14 | Duplication across siblings is built in the owner product, pulled forward | L11 | 5.7 |
| R15 | Where no build exists, the build is a measured render | L11 | 5.3 |
| R16 | A game's install layout, its script files and extensionless hooks are source | L12 | 5.1 |
| R17 | A composition root joining several epics is a built membrane under the core epic | L12 | 5.2 |
| R18 | Debt whose only build is the game's own compiler is an owner step, never edited blind | L12 | 5.8 |
| R19 | Shared-product code with one consumer moves to that consumer | L13 | 5.7 |
| R20 | An engine plug-in's own source is product, not vendor | L16 | 5.1 |
| R21 | A close regenerates the unit's ticket view in the same commit | L15 | 5.5 |
| R22 | Credits from repository-wide sweep tasks are discounted | L17 | 5.1 |
| R23 | Tickets under a unit's old prefix are recognised by content | L17 | 5.1 |
| R24 | A leaf blocked by another unit's pending work is recorded as "blocked by", not as an owner step | L17 | 5.8 |
| R25 | A building agent passes the standing rules into every sub-agent prompt | L18 | 5.4 |
| R26 | A won't-do proposed addition should not block a milestone | L18 | 5.8 |
| R27 | A tool that drops an input row must say so | L19 | 5.1 |
| R28 | Leaves with disjoint files and links set before dispatch run in parallel without collision | L19 | 5.4 |
| R29 | A closed container's "built" note is a credit the ledger should read | L20 | 5.1 |
| R30 | Where the environment cannot show the app honestly, the capture stays an owner step and good evidence is kept | L20 | 5.8 |
| R31 | A smoke run on fake input judges the path, not the skill | L22 | 5.3 |
| R32 | Harness failures are separated from product failures before product code is touched | L22 | 5.3 |
| R33 | A close whose reference is its own commit cannot carry the regenerated view | L23 | 5.5 |
| R34 | A design pass reads the tree's existing links and the specification's owner line first | L23 | 5.1 |
| R35 | Copies with no owner helper are reported by the sibling and filed in the owner | L24 | 5.7 |
| R36 | Consuming an existing helper is a reading of its semantics, not a diff | L24 | 5.7 |
| R37 | A close made before its commit lets the view ride in the ticket's own commit (workaround) | L24 | 5.5 |
| R38 | A milestone check read a URL target as a repository path | L25 | 5.1 |
| R39 | Site configuration files are source in a site repository | L25 | 5.1 |
| R40 | A shared asset can hide one product inside another's site | L25 | 5.7 |
| R41 | A story naming edits in several units is narrowed to this unit; the cross-unit join goes in the membrane | L25 | 5.2 |
| R42 | The commit gate attributed an agent's edits to the last ticket it looked at | L25 | 5.4 |
| R43 | A design pass without a dry run makes a second model call; the reviewed design is the one written | L26 | 5.1 |
| R44 | History credits are unstable between runs as well as unverified | L26 | 5.1 |
| R45 | A long local job runs in resumable chunks | L26 | 5.6 |
| R46 | Under memory pressure a unit splits into a plan phase and a build phase | L27 | 5.6 |
| R47 | Finished agent sessions are ended; launches are capped by free memory | L27 | 5.6 |
| R48 | A shared type with a consumer's own type name compiles silently; the consumer's debt deletes its copy | L28 | 5.7 |
| R49 | A fix is effective only once installed | L28 | 5.5 |
| R50 | Planned removal is not new debt | L29 | 5.1 |
| R51 | A membrane must not require the sign-off; the sign-off requires the membrane | L29 | 5.8 |
| R52 | Milestone check tickets under an epic count as its parts | L29 | 5.2 |
| R53 | A closed container missing its level labels leaves its files unseated | L29 | 5.1 |
| R54 | The plan check read one parent, so a task in two trees made its feature read empty | L29 | 5.1 |
| R55 | Under database pressure a create can land and still time out; list before filing again | L29 | 5.6 |
| R56 | A measured render shows online and offline agree, not that a look is unchanged; a changed look needs the Visionary | L30 | 5.8 |
| R57 | A pure move takes the history credit for the files it creates | L31 | 5.1 |
| R58 | A pure move's acceptance is the build plus one path; every path belongs to the membrane | L31 | 5.3 |
| R59 | A leaf stalled on an outside source commits its partial work and stays open with a note | L31 | 5.8 |
| R60 | A requires link from a fix to a pending rename is a planning error | L31 | 5.7 |
| R61 | A private source copied into a public product needs an owner for its refresh and is filtered on write | L32 | 5.7 |
| R62 | A long publishing job rebases before its push | L32 | 5.4 |
| R63 | A roll-up stops at a container the plan check flagged for the Visionary | L33 | 5.8 |
| R64 | A membrane joining documents closes on a cross-read | L33 | 5.3 |
| R65 | A claim whose session is gone lapses | L33 | 5.4 |
| R66 | An engine package is compile-checked by a scratch project against the engine's assemblies | L34 | 5.3 |
| R67 | A candidate bug that depends on a setting is judged by reading that setting in every consumer | L34 | 5.3 |
| R68 | After a debt moves code, ledger rows return to the feature that owns the behaviour | L34 | 5.1 |
| R69 | A game-modification layout rule beats the vendor rule; a manual ledger row counts | L35 | 5.1 |
| R70 | The before-rate is captured before any filing | L35 | 5.1 |
| R71 | A membrane is filed only for a container with two or more open parts | L35 | 5.2 |
| R72 | The design pass names the model that answered and flags a fallback | L35 | 5.1 |
| R73 | A ticket whose only parent sits in another unit is unseated in its own tree | L35 | 5.1 |
| R74 | Arguments with embedded quotes go through a file | L35 | 5.6 |
| R75 | A resumable job keys what it has done on content, not on a reusable slot | L36 | 5.6 |
| R76 | A defect a membrane run finds in a closed leaf is fixed under the membrane | L36, L41 | 5.2 |
| R77 | A slow step is sampled before it is declared hung | L37 | 5.6 |
| R78 | A membrane run that starts an engine needs a warm cache or allows a cold start | L37 | 5.6 |
| R79 | The machine is part of the build | L37 | 5.6 |
| R80 | A membrane's brief names the open leaves under its parts | L39 | 5.2 |
| R81 | A "no behaviour change" debt is proven by diffed runs of the old and new builds | L39 | 5.3 |
| R82 | A closed story's claim is read before a debt builds on it; a false claim becomes a fix | L39 | 5.1 |
| R83 | A library that ships only to its own sites is not yet an owner for another kind of consumer | L39 | 5.7 |
| R84 | On a shared machine, builds run single-node without a shared compiler server | L40 | 5.6 |
| R85 | A removal task's acceptance check can turn it into a fix, filed as its own ticket | L40 | 5.3 |
| R86 | A refactor of UI code is proven by a run that exercises the moved behaviour | L40 | 5.3 |
| R87 | The joined flow is run on sample input before the first debt as well as at the membrane | L41 | 5.2 |
| R88 | A membrane's acceptance names an agent's run, or is marked the Visionary's from the start | L42 | 5.2 |
| R89 | A background agent driving a desktop app checks the foreground before every input | L42 | 5.6 |
| R90 | A fake that reproduces a live refusal turns a live-only defect into a local check | L43 | 5.3 |
| R91 | A container rolls up only when its own requires links are closed as well as its children | L43 | 5.2 |
| R92 | A leaf's run that catches a sibling's defect reopens the sibling under its own ID | L43 | 5.2 |
| R93 | A membrane whose run needs elevation is an owner step for an unelevated agent, split into halves | L43 | 5.8 |
| R94 | A move checks every test that reads source text for the old location | L45 | 5.3 |
| R95 | A requires link to a version move is checked against what the current version holds | L45 | 5.7 |
| R96 | A docs cross-read checks claims about siblings against their own files | L45 | 5.3 |
| R97 | Where no compiler exists, a parse, an undefined-name pass and a lost-line diff, with a negative control | L45 | 5.3 |
| R98 | A ledger whose tool cannot see the product states the tool's count beside the true count | L45 | 5.1 |
| R99 | Every filed ticket's labels, links and approval are read back before the commit | L46 | 5.1 |
| R100 | A commit named by several tickets gives no history credit | L46 | 5.1 |
| R101 | A scan for copies reads nested folders, not only roots | L46 | 5.7 |
| R102 | The membrane tool leaves the sign-off feature out of an epic membrane's parts | L46 | 5.8 |
| R103 | A tool fix is in force only when the installed tool shows it; the installer verifies its swap | L49 | 5.5 |
| R104 | Repairing one criterion can expose misses in another; a re-measure reads every criterion | L50 | 5.9 |