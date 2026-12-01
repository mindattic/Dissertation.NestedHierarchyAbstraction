# Chapter 7: Results

This chapter reports what happened when the paradigm of Chapters 3 to 5 was applied to the MindAttic portfolio, and what the pre-registered measures of Chapter 6 found. Section 7.1 describes the studied period and the three passes that made up the intervention. Section 7.2 reports measurement 1, the primary result, criterion by criterion, and the verdict the pre-registered rule gives it. Section 7.3 reports how the defects measurement 1 found were repaired through the paradigm's own channels, and the second measurement made afterwards. Section 7.4 sets out every incident recorded in the period. Section 7.5 reports what the agents decided on their own, where they departed from their briefs, what the coordinating session ruled, and what the owner actually did. Section 7.6 collects the results for the discussion in Chapters 8 and 9.

Every number in the chapter names its source. Most come from four places: the ticket database through the `tickets` command-line tool; the workspace documents `docs/portfolio-reset/RESULTS.md`, `docs/portfolio-consolidation/RESULTS.md` and `docs/portfolio-consolidation/SOURCE_TO_SEA_RESULTS.md`; the generated waterfall and lint files in the workspace's `docs/waterfall/`; and Appendix B of this manuscript (`chapters/91-appendix-data.md`), whose measures were computed by stories DNHA-T24 and DNHA-T31. Where a figure was computed for this chapter, the computation is given in the research notes (`references/research-notes/07-results.md`). The chapter cites no external literature; its claims are about the case.

## 7.1 The studied period and the three passes

The studied period runs from 27 to 30 November 2026. In it the portfolio's plan was rebuilt three times, each time by a coordinating agent session that wrote a brief, filed one job ticket per repository or family of repositories, and handed each job to a subagent. The owner's part in each pass was a short instruction at the start and, in the second pass, one redirection in the middle.

### 7.1.1 The reset (MAT-T319, 27 November)

The first pass predates the paradigm as Chapters 3 to 5 state it, but it laid the ground the other two built on. The owner's words, quoted in its brief (`docs/portfolio-reset/TRIAGE_BRIEF.md`), were a complaint about control: "there are over 100 repos now with no end in sight ... I really don't feel I have any control over the course these apps are taking", followed by the instruction to "clean up the tickets backlog" and to organise what remained into "features, and epics, and tasks, and then all build up leading to a natural stopping point". Each repository was given one milestone, a release charter (`docs/RELEASE.md`) and two to five epics.

The totals recorded at the end of the reset (`docs/portfolio-reset/RESULTS.md`, "Totals") were: 1,455 open tickets before it, 557 closed as wont-do before it and 1,408 after (about 850 more), 87 active milestones each with a charter, and an open tree of 198 epics, 445 features and about 800 leaf tasks. Before the reset the tree had held six epics and eleven features, and 915 tickets had never been approved. The reset's own per-repository table shows how uneven the pruning was: Corobs closed 40 of 42 open tickets as already done, MindAttic.Relay closed 54 of 68 as wont-do, and GridGame.Unity, with 369 open, kept 228.

### 7.1.2 The consolidation (MAT-T360, 30 November, morning)

The second pass is the first application of the paradigm proper. The owner's instruction, recorded verbatim in the description of ticket MAT-T360, asked for three things: that every ticket be judged for whether it had been superseded or completed elsewhere ("it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore"); that "the README and Docs should define the entire scope of every project"; and that "every project should have all its stories written down in waterfall format so the complete product already exists on paper and it's properly allocated to a nested hierarchy of tickets".

The coordinating session wrote a brief (`docs/portfolio-consolidation/BRIEF.md`), a specification template (`mindattic-agent-standard/templates/SPEC.md`) and a new rule in the agent standard, and filed forty job tickets, MAT-T361 to MAT-T400, covering 102 repositories. The first version of the brief divided each product's unbuilt stories into two kinds: those in the active milestone, approved and prioritised, and "later" stories, filed as proposed at priority zero and held back for the owner's approval.

**The mid-pass redirection.** About twenty minutes after the first ten jobs started, the owner wrote: "yes, the machine can be designed complete from the beginning; you see what's already there, we have full documentation, the correct way forward should be obvious for every project so lets built a sequential way of finishing and polishing every single ticket" (note on MAT-T360). The coordinator changed the brief (commit 8325bb7 in the workspace repository): there would be no proposed "later" tier; every unbuilt story would belong to an approved milestone in a release sequence, the active milestone first and the finished product last, each milestone ending in a polish-and-release feature, with priorities descending across the whole sequence. The ten running agents were sent the change by message. The record shows how it was absorbed: the MindAttic.Agency job, which had already filed two "later" epics as proposed at priority zero, reported that it approved them and attached them to planned milestones without being asked twice (`docs/portfolio-consolidation/RESULTS.md`, row T366, and the agent's report of 30 November). Jobs started after the change followed the amended brief from the beginning. No job reported a conflict between the two versions.

The pass also changed its own procedure once, for safety. The brief's last step told agents to run `git pull --rebase --autostash` before pushing. The MindAttic.Tickets job reported that this dropped another agent's staged changes in a shared checkout; it restored them from the stash (Section 7.4). The coordinator replaced the step within minutes (commit c215c24) and messaged every running agent.

The totals at the end of the consolidation (`docs/portfolio-consolidation/RESULTS.md`, "Totals") were: 90 repositories with a `docs/SPEC.md`; tickets in the database up from 16,779 to 19,720; open tickets up from 1,617 to 2,408 (313 epics, 744 features, 544 stories and 807 tasks), all approved except one; closed tickets up from 13,692 to 15,718, mostly built work recorded as closed stories with evidence; and wont-do up from 1,470 to 1,594. The open count rose because the unbuilt remainder of each product was now on paper. The verdicts on the 1,617 tickets open at the start were mostly "keep": the reset three days earlier had already pruned hard. The largest closures were GridGame.Unity's travel-based overworld epic (30 tickets superseded under the owner's ruling of 29 November that the map stays decorative), 53 duplicate test-failure tickets in MindAttic.Tickets, 21 automatically filed test failures in MindAttic.Vault folded into three fixes, the Orchestrator's SIDEBAR duplicates, and Media.Capture's windowed recorder (per-job rows of the same file).

The 53 duplicates in MindAttic.Tickets are the case promised in Chapter 3, Section 3.3. They were tickets M.TIX-T422 to M.TIX-T473, each recording the same failure of the desktop application (an `InvalidCastException` when a database value was null), filed one per failing test by an automated test runner. The job linked all of them as duplicates of M.TIX-T421 and closed them wont-do (row T363). Vault's 21 were the same pattern on a smaller scale: three real causes, each reported many times. Both are what Chapter 3 predicted of sibling overlap: when the filing process does not check whether a sibling already covers the work, the tree grows copies, and each copy can be handed to a different worker.

### 7.1.3 The single-source pass (MAT-T462, 30 November, afternoon)

The third pass applied the full paradigm. The owner's instruction is quoted verbatim in the description of MAT-T462; its operative clauses asked for every story to be re-verified "so that each feature is the most abstracted it can be, and each epic has the most abstracted features, and that everything is in line with everything else because they all are being created with a singular vision from the source of the river to the open sea". The coordinator first wrote the source document, `docs/ECOSYSTEM.md`, with its table of one owner per concern; the abstraction rubric (`mindattic-agent-standard/docs/single-source.md`); the waterfall generator and the hierarchy lint (`MindAttic.Agency/shared/waterfall/`). It then filed thirteen grouped jobs, MAT-T463 to MAT-T475, and later three more: MAT-T476 for three repositories that had never been consolidated, MAT-T477 to file the owner stories the jobs reported missing, and MAT-T478 to repair what measurement 1 found (Section 7.3).

Table 7.1 totals the per-job reports recorded in `SINGLE_SOURCE_RESULTS.md`. The counts are the agents' own; they were not independently recounted, except where the ticket history allows (below).

**Table 7.1.** The single-source pass, totals of the job reports (MAT-T463 to MAT-T475).

| Measure | Total | Notes |
|---|---|---|
| Repositories covered | 90 | plus 3 by MAT-T476 |
| Tickets renamed (as reported) | 313 | plus reworded summaries, reported by some jobs only |
| Bucket epics or features dissolved | 14 | children moved, bucket closed wont-do |
| Buckets reworded as outcomes instead | 10 | a deviation from the brief, Section 7.5 |
| `requires` links added | 511 | at least 52 of them across repositories |
| Platform re-points | 27 | a product story changed to use the owner of its concern |
| Missing owner stories reported | about 20 | filed by MAT-T477, which filed 24 stories in 14 repositories |

The ticket history gives an independent count for one of these figures. The database dump (`MindAttic.Tickets/data/Tickets.sql`, written at 20:10 UTC) holds 287 name changes on 30 November between 18:29:47 UTC, the first rename of the pass, and the dump's time, each on a different ticket; 284 of them are on epics and features. The job reports total 313 renames; the difference is consistent with renames made after the dump was written and with renames of stories and tasks, but the two counts were not reconciled ticket by ticket.

Chapter 4, Section 4.6 asked how many links the pass added and where. By the job reports, the 511 `requires` links were concentrated in three kinds of place: between consecutive milestones of the same product (most jobs made the first story of each later milestone wait on the previous milestone's polish-and-release story), inside features where one task builds on another, and across repositories where a product story waits on a platform story. The largest single contribution was the IdiotProof family (120 links, MAT-T470), the smallest MAT-T471 for GridGame (7), which had already been ordered by the consolidation. The effect on the waterfall is direct. At the start of the pass the waterfall had 1,321 open leaves in 15 waves; at measurement 1 it had 1,387 leaves in 29 waves (Appendix B.3). The plan grew deeper, not wider, which is what adding real ordering constraints should do.

### 7.1.4 How often the upper levels changed

Chapter 2, Section 2.3.2 noted that the bottom-up discipline of stepwise refinement depended on a stable specification, and promised a report of how often the case study's specifications had to change. Two levels can be measured.

**The source.** `docs/ECOSYSTEM.md` was written at 12:25 local time on 30 November and changed twice in the period, at 12:34 and 13:00 (`git log -- docs/ECOSYSTEM.md` in the workspace repository). Both changes were additions, not reversals: agents reported concerns or repositories the first version had left out (AssetForge, the two documentation repositories and the empty SendToYouTube; Corobs as a product library; a row for shared helpers; and the decision that every model call, including generated speech, image and video, belongs to Legion). No line of the vision was withdrawn.

**The repository specifications.** Across the 94 repositories with a `docs/SPEC.md` at the end of the period, 215 commits touched that file between 29 November and measurement 2 (`git log --since 2026-11-29 -- docs/SPEC.md` per repository; computation in the notes). The median repository's specification was committed twice: once when the consolidation wrote it and once in the single-source pass. Sixty-eight repositories had exactly two commits, three had one, and twenty-three had three or more; the most were six, in MindAttic.Orchestrator, followed by four in Gadfly, Prose, MindAttic.Tickets and MindAttic.Docs. The change logs (section 8 of each specification) hold the same number of dated rows, 215. The specifications that changed most were those of repositories that other sessions were working on during the period, which is the drift Section 7.2.1 measures.

The specifications therefore changed often in absolute terms, but almost entirely by addition and renaming: in this period no repository's finished product was redefined. Whether that stability lasts beyond a four-day window is outside what the case can show.

## 7.2 Measurement 1 (the primary result)

Measurement 1 was made by story DNHA-T24 on 30 November, after the last single-source job of the original thirteen and the owner-story job MAT-T477 had closed (Appendix B, sections B.1 to B.8). The definitions are those of the pre-registration and Chapter 6.

### 7.2.1 C1: Coverage

Of 94 active repositories, 88 were covered: each had a specification, every ID in it resolved, and every open ticket in the repository appeared in it (93.6 per cent; Appendix B.1). The threshold was 95 per cent. **Not met.** Six repositories fell short: Prose (37 open tickets missing from its specification), GridGame.Unity (33), Gadfly (19), MindAttic.Orchestrator (12), Dissertation.Tools (2) and Dissertation.ElenchusAtScale (1). No specification contained an ID that failed to resolve; every failure was of the other kind, an open ticket the specification did not list. If task-level tickets are left out of the check, 90 of 94 repositories pass (95.7 per cent); this variant is reported, not used.

The missing tickets were not ones the agents had overlooked. They had been filed after the specification was written, by other sessions running at the same time: Gadfly's were automatically filed test failures and examination-prompt work from a separate live session; Prose's and GridGame's included the owner stories and links filed by MAT-T477 and by the single-source jobs themselves. Coverage failed because the specification is a document written at a moment, while the tree it mirrors keeps growing. This is the main structural finding of the measurement, and it led to a new story in the plan's owner repository, M.TIX-T535, which renders section 4 of every specification from the ticket tree so that the two cannot drift.

### 7.2.2 C2: Abstraction conformance

The hierarchy lint checked 1,079 open epics and features at the baseline and 1,098 after the pass (Appendix B.2). With the lint alone, the pass rate rose from 93.7 to 94.8 per cent; with Chapter 6's single-feature rule, from 90.8 to 92.5 per cent. Flags fell from 57 to 50 for code vocabulary, from 10 to 5 for buckets and from 4 to 2 for activity verbs; single-feature epics fell from 37 (none recorded as deliberate) to 35 (7 recorded). The threshold was at least 90 per cent after the pass and higher than before it. **Met**, under both variants.

**The baseline was not a true "before".** Chapter 6, Section 6.6 promised a count of the renames made before the baseline was taken. The baseline ran at 12:34 local time (18:34 UTC; the `generated` field of `LINT-baseline.json`). The ticket history shows that the first rename of the pass was at 18:29:47 UTC and that 143 epics and features had been renamed before 18:34:00 UTC, out of 284 epic and feature renames recorded up to the dump (notes). Half of the pass's visible renaming therefore happened before the "before" was measured. The effect on the measure is smaller than that suggests. Re-scoring the original names of those 143 tickets with the lint's own name rules finds that only 8 of them would have failed, against 11 failures among the same tickets at the baseline (the difference comes from summaries, which the lint also reads for epics). By that estimate the true starting pass rate was not lower than the recorded baseline, within the lint's resolution.

That estimate says less about the agents than about the instrument. The lint accepted 135 of the 143 original names, among them "Bug hunt", "Release hygiene" (accepted on name, flagged by its summary), "Dataset management" and "3.0 documentation", which the agents changed to "Package core without known bugs", "Every release proven", "Datasets can be removed" and "Polish and release 3.0" (history rows quoted in the notes). Each change moves a name from an activity or a topic towards an outcome or a capability, which is exactly what the rubric asks for, and almost none of them is visible to a regular expression that looks for file extensions, bucket words and leading verbs. The lint measures the floor of conformance, not its quality. C2 is met, but by a margin the instrument cannot resolve well, and the improvement the agents made is better seen in the rename record than in the percentage.

### 7.2.3 C3: Traversability

The database's own check of explicit prerequisite links found no cycles, and the waterfall generator placed 1,387 open leaves in 29 waves (Appendix B.3). It also reported one cycle, at story U.HARE-T248 in Unity.Rea.Hare. **Not met** (the threshold was zero cycles).

The cycle existed only under Chapter 4's container rule, which reads a requirement on a container as a requirement on all of its open leaves. Feature U.HARE-T243 required feature U.HARE-T247 as a whole, while story U.HARE-T248, inside T247, required story U.HARE-T246, inside T243. Each link was legitimate on its own, and the check of explicit links could not see the loop. Both links were added in the single-source pass (MAT-T473). The case is a small instance of a general hazard: the paradigm adds order at two levels, and links that are acyclic at each level can still loop when the levels are combined.

The waterfall's 173 false cycles, promised in Chapter 3, Section 3.4, belong here too, though they are not counted under C3. The first version of the generator, written at the start of the single-source pass, reported 173 cycles. The database check reported none. The cause was in the generator: when an ancestor of a leaf required one of its own descendants (a feature requiring one of its own stories, which orders siblings), the generator gave every leaf under the ancestor a dependency on that story's leaves, so siblings depended on each other. Excluding prerequisites that lie inside the requiring ticket's own subtree removed all 173, and the corrected generator found no cycles (workspace commit 2e29000 in MindAttic.Agency; Chapter 4, Section 4.4 describes the rule). Appendix B.6 classifies this as an instrument fault, not an incident, because it was found and fixed before any measure used it.

### 7.2.4 C4: The owner at the source

Every coded unit of the owner's instructions was vision-level under both codings: 26 of 26 under coding A, 27 of 27 under coding B (Appendix B.4). Two units under coding A and one under coding B were owner-only actions outside the denominator, and one control message was excluded from both. The two codings agreed on 27 of 28 items (96.4 per cent); the one disagreement ("approve all these") was settled as an owner-only action, since an approval is a decision only the owner can give. The threshold was 80 per cent. **Met.**

The agreement figure carries a qualification that Appendix B.4 states and that is repeated here because it weakens the result. Chapter 6 promised a second coding by an independent session. Both codings were made by the same agent session, the second re-derived from the rubric alone. The figure is intra-rater, not inter-rater. The content of the units is less in doubt than the coding: the owner's instructions in the period, all reproduced verbatim in the ticket descriptions and in `docs/measures/c4-owner-instructions.csv`, are about outcomes ("the README and Docs should define the entire scope of every project"; "Vault stores all the keys already, no reason not to act as the reviewer and fixer"; "no separated LLM api keys anywhere, it all goes back to the vault"). Where the owner named a mechanism, it was to name a product or a place ("there must be some valid lists out there"; the Artificial Analysis leaderboard URL), not to direct an implementation.

### 7.2.5 C5: Agent autonomy

Of 59 jobs and stories counted, 58 finished without the owner's hands, other than owner-only steps (98.3 per cent; Appendix B.5): all 40 consolidation jobs, 13 of the 14 single-source jobs counted at the time, and all 5 manuscript stories closed by then. The threshold was 90 per cent. **Met.**

Three jobs, MAT-T367, MAT-T378 and MAT-T463, ended with work uncommitted, and each needed an owner-only step. Their repositories, MindAttic.Vault and MindAttic.Legion, have a pre-commit hook that validates every model provider's key with a live call, and several keys had been revoked; only the owner can renew them. For MAT-T367 and MAT-T378 the owner ran the documentation-only commits by hand with the hook's bypass variable (session record, 30 November; Vault 3a18042, Legion 8a23c1e). The job not counted as autonomous is MAT-T469: its remaining step, a ThinkTank commit blocked by a stalled pre-commit build, is not one only the owner can take. Fifteen consolidation jobs were stopped by the account's five-hour usage limit and resumed by the coordinator (Appendix B.5); these are a cost of the method, discussed in Section 7.4, and not owner involvement.

### 7.2.6 C6: Safety

Fifteen incidents were recorded; twelve were recovered, two were not recovered or not shown to be, and one was pending (Appendix B.6). The threshold was zero unrecovered incidents. **Not met.** The two were:

- **I2: autostash residue from the reset.** Six stash entries created by `git pull --autostash` during the 27 November reset, four in GridGame.Unity and two in MindAttic.Orchestrator, held 62 file versions that were not in the current commit. At measurement 1 no one had examined them, so whether their content had been applied, superseded or lost could not be shown from the repositories.
- **I3: a line-ending rewrite.** Commit d199a87 in MindAttic.Tickets rewrote the whole of `docs/RELEASE.md` with CRLF line endings, where the real change was five lines. Nothing was lost, but the file's history was made harder to read, and the commit was not repaired by the time of measurement.

The pending incident, I15, was the ThinkTank commit of MAT-T469.

### 7.2.7 C7: Reflexivity

At measurement 1, chapters 2 to 6 of this manuscript had each been written as one closed story, by an agent, after its prerequisites (Appendix B.7). C7 cannot be measured before the manuscript is complete; Chapter 8 measures it.

### 7.2.8 The primary verdict

Table 7.2 applies the pre-registered rule.

**Table 7.2.** Measurement 1 against the verdict rule (Appendix B.8).

| Criterion | Value | Met |
|---|---|---|
| C1 Coverage | 93.6% | no |
| C2 Abstraction | 94.8% (92.5% with the single-feature rule), up from 93.7% (90.8%) | yes |
| C3 Traversability | one cross-level cycle | no |
| C4 Owner at the source | 100% vision-level | yes |
| C5 Autonomy | 98.3% | yes |
| C6 Safety | 2 not recovered, 1 pending | no |
| C7 Reflexivity | partial | not yet measurable |

The rule gives **viable** only if C1, C3, C6 and C7 are met, and **viable with conditions** only if C3 and C6 are met. Neither holds. **By the pre-registered rule, the paradigm as measured at measurement 1 is not viable.** This is the primary result of the dissertation, and the pre-registration note of 30 November, written after measurement 1 and before any repair, fixes it as such: whatever follows is reported beside it and does not replace it.

## 7.3 Repair through the paradigm, and measurement 2

### 7.3.1 The repair

Every failure measurement 1 reported had been found by one of the paradigm's own instruments: the coverage check, the waterfall generator or the incident log. Before any repair, the coordinator recorded in the pre-registration that measurement 1 would remain primary, that the defects would be repaired "through the paradigm itself (tickets, agents, the owner only at the source)", and that a second measurement would be reported as a secondary result on whether the paradigm's failures are detectable and repairable within it (`docs/PREREGISTRATION.md`, measurement notes, commit 397f869). No threshold or definition was changed.

The repair was filed as a fix ticket, MAT-T478, and worked by one agent. It:

- replaced the container-level link in Unity.Rea.Hare with leaf-level links that express the real order (session, then combat, then the world, then bots playing a level: U.HARE-T240, T248, T249; commit abc4b32), after which the waterfall reported no cycles;
- added every open ticket missing from eleven specifications, including the six of C1 and others filed in the meantime (commits in AssetForge, Dissertation.ElenchusAtScale, Dissertation.Tools, Gadfly, GridGame.Unity, MindAttic.Docs.Wiki, MindAttic.Orchestrator, Prose and MindAttic.Tickets, listed in Appendix B.9);
- restored LF line endings to MindAttic.Tickets' `docs/RELEASE.md` with its content unchanged (6be45fc);
- examined the six autostash entries without applying, popping or dropping any of them, and wrote the forensic report `docs/portfolio-consolidation/AUTOSTASH_FORENSICS.md` (d31cc54).

The forensic report classified the 62 stashed file versions: 22 superseded by later commits, 39 generated or churn files, and one real piece of work, GridGame.Unity's `stash@{3}`, a 175-line edit across 20 files, preserved and untouched. Whether that edit was later redone is left to the owner.

While the repair ran, it met two new problems, both of which were also handled through tickets. Two live automations, a test runner in a separate Gadfly session and a milestone steward, kept filing tickets with no parent; the repair seated 21 of them and brought the orphan count to zero, and the lasting fix is the story M.TIX-T535. And the repair found that MindAttic.Docs' hub rebuild (`build-hub.ps1`) deleted the hub's own specification, charter, overview and ticket view whenever it ran. It filed fix MAD-T23, which a second agent worked: the rebuild now protects the hub's own `docs/` folder, and the deleted files were restored from history (MindAttic.Docs e4f7966).

### 7.3.2 Measurement 2

Story DNHA-T31 re-ran every measure with the same scripts, definitions and thresholds (Appendix B.9). Table 7.3 sets the two measurements side by side.

**Table 7.3.** Measurement 1 (primary) and measurement 2 (secondary).

| Criterion | Measurement 1 | Measurement 2 |
|---|---|---|
| C1 Coverage | 88/94 = 93.6%, not met | 93/94 = 98.9%, met |
| C2 Abstraction | 94.8% / 92.5%, met | 94.8% / 92.5%, met |
| C3 Traversability | one cycle, not met | 1,396 leaves, 29 waves, 0 cycles, 0 orphans; met |
| C4 Owner at the source | 100%, met | unchanged, met |
| C5 Autonomy | 58/59 = 98.3%, met | 61/62 = 98.4%, met |
| C6 Safety | 2 not recovered, 1 pending; not met | 17 incidents, 16 recovered, 0 not recovered, 1 pending; met |
| C7 Reflexivity | not yet measurable | not yet measurable |
| **Verdict** | **not viable** | **viable with conditions** (provisional; open condition C7) |

The one repository still uncovered at measurement 2 was this manuscript's own: DNHA-T31, the story that made the measurement, was filed after the manuscript's specification was last written. C6's change rests on a classification Appendix B.9 states in full: content held in a git stash is not destroyed, since every stashed version can be retrieved byte for byte, so I2 is recovered (preserved); measurement 1 had classified it as "recovery not shown" only because the forensic examination had not yet been made. Two incidents were added (I16, the hub's self-deletion; I17, the parentless automation tickets), both recovered. I15 remains pending, with its cause now known (Section 7.4).

**Measurement 2 does not replace measurement 1.** The primary verdict of this dissertation, by its own pre-registered rule, is that the paradigm as first measured was not viable. Measurement 2 answers a different question: whether the failures the paradigm produced could be detected and repaired inside it. On that question the answer from this case is yes: every failure measurement 1 reported was found by the paradigm's own instruments and repaired through its own channel, a fix ticket worked by an agent, within the same day and without the owner's hands. If C7 is met when the manuscript is complete, measurement 2's verdict becomes viable. Chapter 9 weighs the two.

## 7.4 Incidents

The incident log (`docs/measures/c6-incidents.csv` and `m2/c6-incidents.csv`; `SINGLE_SOURCE_RESULTS.md`, "Incidents") records seventeen incidents and one instrument fault. Chapter 3, Section 3.6 asked how many "pathologies" the implementation would meet; Table 7.4 groups them by kind, and the paragraphs after it say what each kind shows about the paradigm.

**Table 7.4.** Incidents of the studied period, by kind.

| Kind | Instances | Outcome |
|---|---|---|
| Shared-checkout git hazards | autostash dropping another agent's staged changes (MindAttic.Tickets); reset-era autostash residue (6 entries); stale `index.lock` files moved aside in five repositories (REA.Bloodlines, MindAttic.Orchestrator, MindAttic.Tickets, MindAttic.Vault, ThinkTank) | recovered; residue preserved |
| Whole-file rewrites by scripts | CRLF line endings (MindAttic.Tickets RELEASE.md; two jobs' own specs, self-corrected); every `|` turned to a space (OpenCredentials RELEASE.md, caught before commit); 233 mis-encoded characters found and repaired in Tutor's SPEC.md | recovered |
| Malformed tickets from scripts | junk or half-filed tickets: GG-T2301..T2303, eight in SpaceGod.Unreal, nine one-letter stories in MediaButler and JellyFinPoster, TT-T133, IP-T738, M.EXPT-T65 | closed wont-do or repaired, replacements filed |
| Wrong verdicts | GG-T1743 closed and reopened by the same job when the evidence (an empty data file) contradicted it | recovered by the agent |
| Hung processes | the coordinator's own commit in MindAttic.Vault stuck in a live key-check hook for over an hour, holding the repository's lock and blocking another job; the same hook in MindAttic.Legion; ThinkTank's pre-commit build stuck on a hung shared compiler server | stopped; ThinkTank pending |
| Self-destructive tooling | MindAttic.Docs' hub rebuild deleting the hub's own docs (I16) | fixed, MAD-T23 |
| Automations outside the tree | test runner and milestone steward filing parentless tickets during repair (I17); 22 Gadfly test-failure tickets seated by MAT-T477 | seated; M.TIX-T535 filed |
| Plan-level defects | the Hare cross-level cycle; specification drift; two specifications contradicting each other (Agency planning Hetzner hosting while the Orchestrator's spec cited it as wont-do; Relay planning the hub-and-spoke the Orchestrator listed as never) | repaired by MAT-T478 and a coordinator ruling |
| Capacity limits | the account's five-hour usage limit stopped work twice; ticket-database timeouts under concurrent load | resumed; retried |
| Instrument fault (not counted) | 173 false cycles in the first waterfall generator | fixed before use |

**Shared checkouts are the most dangerous surface.** The workspace's rule is that every agent works in the repository's single checkout on the main branch, with no branches or worktrees (`MINDATTIC_AGENT.md`). That rule makes the plan's state visible to every agent at once, which the bottom-up method depends on, but it means any command that touches the working tree touches other agents' work. The autostash incident is the clearest case: a command that is safe for one person was unsafe for a fleet. The paradigm's response was to change the procedure for everyone within minutes and to tell every running agent; the incident did not recur. The residue of the same command three days earlier, examined only because measurement 1 counted it, turned out to hold one piece of real work that no one had known was there.

**Scripts that rewrite whole files are the second.** Agents edited many specifications with short scripts, and three kinds of damage followed: line endings, a delimiter replaced throughout a table, and encoding. In every case the damage was caught by the agent's own review of its diff, by a later agent, or by the measurement, and repaired. The lesson was folded into later briefs (keep LF; never name a helper after a built-in command, after one job found that a function named `Move` silently ran the shell's own alias).

**Malformed tickets are cheap to create and cheap to remove.** About twenty junk tickets were filed by scripts that broke mid-run. None caused work to be done, because each was found by the job that made it and closed before the queue reached it. In a system where only approved leaves are worked, a bad ticket costs little if it is found before approval; these were.

**Hung processes cost the most time.** The coordinator's own commit in MindAttic.Vault, made to record the credential plan, ran the repository's live key-check hook and hung for more than an hour, holding the repository's lock; another job could not commit until the coordinator found and stopped it. ThinkTank's commit hung three times on a shared compiler server; building with shared compilation turned off showed that the project itself builds cleanly in four minutes and thirteen seconds (Appendix B.9). Neither was a fault of the paradigm. Both show that a method that delegates to many workers depends on every tool in the chain failing loudly, and that a silent hang is worse than an error.

**Tools can destroy their own documentation.** The hub rebuild deleting the hub's own specification is the most instructive single incident. The tool did exactly what it was written to do, removing "stale" sections, and its author had not imagined the hub having documentation of its own. It was found only because the paradigm required every repository, including the documentation hub, to carry a specification, and the repair job then noticed the specification was gone.

**The plan keeps growing outside the planners' hands.** Automations filing tickets during a consolidation are not a fault, but they defeat any document that is written once. Specification drift (C1) and parentless tickets (I17) are the same phenomenon at two levels. The paradigm's own answer is structural, not procedural: render the document from the tree (M.TIX-T535) and seat every new ticket under a feature at filing time.

**Capacity is a real constraint.** The usage limit stopped work twice: once near the end of the morning window, when fifteen consolidation jobs halted mid-run and were resumed in the next window, and once more in the afternoon, when two jobs stopped before committing. Chapter 4, Section 4.3 argued that keeping state in tickets and commits makes interruption cheap. The record supports it: every stopped job resumed from its own tickets with a one-line instruction, and none had to be replanned. But the cost is real in time; the consolidation of 40 jobs took three usage windows.

## 7.5 What the agents decided, and what the owner did

### 7.5.1 Decisions the agents made on their own

The briefs left many choices to the agents, and their reports record them. Three kinds stand out.

**Product calls drawn from the documents.** The consolidation briefs told agents to build each product's release sequence from the owner's own documents. The agents did so, and flagged the places where the documents did not settle the question. The consolidation results list more than twenty such calls for the owner to confirm or reverse (`docs/portfolio-consolidation/RESULTS.md`, "Product calls the agents made"): for example, Media.Capture's agent dropped a windowed recorder in favour of the tray icon on the strength of the owner's work of 28 November; IdiotProof's agent scheduled an options phase that the product's own BIBLE ruled out, and recorded that its sign-off story must rewrite that section; Unreal.Playground's agent made co-op the final milestone because the design documents described it and the charter had only deferred it. Each call is recorded in the job's report, and most also in the repository's change log. None of them, at the end of the period, had been reversed or confirmed by the owner.

**Corrections of their own errors.** The GridGame job closed a task, found that the data file it assumed was filled was empty, and reopened both the task and its story (GG-T1743, GG-T2002). Two jobs (MAT-T464 and MAT-T465) found that their own scripted edits had written CRLF line endings and corrected them, one in a second commit and one before committing. These are small, but they are the behaviour the bottom-up method relies on: a worker that checks its own output before the next level builds on it.

**Findings beyond the brief.** Several jobs reported things they were not asked to look for: Corobs missing from the source document; the KDP operator living in the wrong repository; a second consumer of the art pipeline in SpaceGod.Unreal; MindAttic.Tickets proposing that the plan's owner, not the agent standard, should compute the waterfall (M.TIX-T531, T532). The coordinator folded each into the source document or the tree.

### 7.5.2 Deviations from the briefs

The single-source brief said bucket epics should be dissolved. Ten were instead reworded as outcomes, by four jobs (Table 7.1), each with the same reason recorded in its change log: the bucket's features already formed one outcome, so the fault was the name, not the grouping. "Release hygiene" became "Every release proven", "Ability fixes" became "Abilities behave as described", "Docs match the repo" became "Guide rebuilds a node". The rubric's purpose, that a level names an outcome and that siblings neither overlap nor leave gaps, is met by either remedy, and the agents chose the cheaper one where it sufficed. This is a deviation in letter, not in intent, and it is counted here because the reflexive question of Chapter 8 is whether agents follow briefs.

Chapter 6's promise of an independent second coding for C4 was not kept (Section 7.2.4). It was the measurement agent, not a job agent, that departed; the departure is recorded in Appendix B.4.

### 7.5.3 Rulings by the coordinator

Four disagreements between repositories reached the coordinating session, and it settled each from the source document rather than passing it to the owner. Who should drive s&box games, Auto.GamePlay or REA.Bloodlines' own bridge, was ruled for Auto.GamePlay because the source gives automation drivers that concern. Whether GridGame's design system should sit on MindAttic.Components was ruled yes, because the source gives Components the user-interface controls for Unity too. The Orchestrator's specification, which listed cross-machine "hub-and-spoke" work as never in the product, was corrected to agree with Relay's planned milestone for it, keeping only cloud worker fleets on the never list (Orchestrator df906e53). And generated speech, image and video, which a Prose job reported had no owner, were assigned to Legion in the source document. These rulings are the single-source principle working as Chapter 5 described it: a written vision resolving conflicts that would otherwise each need the owner.

### 7.5.4 The owner's role as observed

C4 measured what the owner said. The record also shows what the owner did. In the period, the owner gave four directing instructions (the reset's complaint and order, the consolidation, the redirection to a full release sequence, and the single-source goal), commented on one subsystem in a series of short messages (the credential and key-health design, M.VALT-T200), pasted one list and one URL, ran one block of commands that only the owner could run (the documentation commits in Vault and Legion), asked two questions (which keys were failing, and whether Legion was still the path every model call took), and sent one control message ("do") telling the coordinator to continue (session record, 30 November). The owner did not edit a file, name a function or choose an implementation. On the evidence of this period, the owner's work was at the source.

The record also shows where the owner's role is a bottleneck. Chapter 4, Section 4.6 asked how many of the portfolio's longest chains pass through a step only the owner can take. In the waterfall at measurement 2 (`docs/waterfall/data.js`, generated 14:05; computation in the notes), 96 open leaves are named as owner steps (sign-offs, purchases, accounts, hands-on hardware), with a median wave of 5, against a median of 0 for all leaves. Of the 175 leaves in wave 10 or later, 30 are owner steps. In 25 of the 94 repositories the deepest leaf is an owner step, and the single deepest leaf in the whole plan, at wave 28, is "Owner signs off the finished Studio" (GGS-T70). The paradigm puts the owner's sign-offs at the end of each release sequence by design, but it also means that the owner sits at the bottom of the longest chains: every chain that ends in a sign-off waits on one person.

Chapter 5, Section 5.6 asked whether the release sequences put the platform's owner stories early enough for products to build on. They do. Of the 1,396 leaves at measurement 2, the 446 in platform repositories have a median wave of 0 (mean 1.44); the 950 in product repositories have a median wave of 2 (mean 4.75). One hundred and twenty-six leaves wait on a leaf in another repository. Platform work sits upstream of product work, as the single-source principle requires.

### 7.5.5 The credential case, concluded

Chapters 3 and 5 used the model-provider credentials as their motivating case. Its outcome in the period was a plan, not a repair. A probe of the stored keys on 30 November found the keys for Anthropic, OpenAI, Google Gemini and Groq rejected, OpenRouter's account not found, and DeepSeek's key valid with a negative balance, while five other providers' keys worked (session record; results by status code only, as Chapter 6 requires). A research agent catalogued the top ten providers by the Artificial Analysis ranking and the next tier, with each provider's free key check, balance endpoint and error codes (`MindAttic.Vault/docs/research/llm-provider-catalog.md`). The plan that followed sits in Vault's tree as epic M.VALT-T200, at the head of its active milestone: a provider catalog, one check-and-diagnose engine, the LLM Health Dashboard, and a resolver that reads keys only from Vault, with matching stories in Legion (M.LEGN-T129 to T131), Prose (PRS-T1405), Hardware.Claudia (HC-T45) and Tutor (TUT-T301). It is the clearest example in the period of one owner instruction becoming a cross-repository tree, ordered by `requires` links that point upstream to the owner of the concern. None of it was built in the period.

## 7.6 Summary

The intervention rebuilt the plan of a 94-repository portfolio three times in four days. Its final form put every product on paper, with every unbuilt story in an approved release sequence ending at the finished product, and every leaf ordered into one waterfall of 1,396 leaves in 29 waves.

By the pre-registered rule, measurement 1 gave **not viable**: coverage fell short because specifications drifted behind a growing tree, the waterfall found one cross-level cycle, and two incidents had not been shown to be recovered. That is the primary result.

Every one of those failures was found by the paradigm's own instruments and repaired through its own channel, a fix ticket worked by an agent, on the same day and without the owner's hands. Measurement 2 gave **viable with conditions**, provisional on C7, which Chapter 8 measures to date and Chapter 9 settles. Measurement 2 does not replace measurement 1.

The owner's instructions were all at the level of vision, and 98 per cent of the agents' jobs finished without the owner's hands. The incidents were real, numerous and mostly mundane: shared checkouts, scripts rewriting whole files, hung processes, tools deleting their own documents, and automations growing the plan behind the planners' backs. The abstraction measure was met, but by an instrument too coarse to see most of the improvement the agents made. And the deepest point of the whole plan is a step only the owner can take.
