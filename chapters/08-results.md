# Chapter 8: Results

This chapter reports the two evaluations as measured. Section 8.1 reports Part I, planning: what the passes produced, measurement 1 and its primary verdict, the instruments' limits, the repair and measurement 2, and the reflexive case. Section 8.2 reports Part II, building: what the build-up produced, the pilot, the primary measurement P2 and its re-measure side by side, the causes the data shows, where the build-up's own record disagreed with the data, and what the method found that its bars do not count. Every number names its source. Part I's figures come from Appendix B and from the passes' own results records, which Appendix B identifies; Part II's from the measurement reports P1 and P2 (S2, S3) and the results record (S5), described in Appendix C. The build-up log (S1) is cited for instances, not for measured values.

## 8.1 Part I: planning

### 8.1.1 What the passes produced

The three passes of Part I rebuilt the plan of the portfolio. The reset (27 November) gave every active repository one milestone, a release charter and an epic, feature and task tree, and closed about 850 tickets as won't do; before it the whole portfolio held six epics and eleven features (the reset's results record; Appendix B). The consolidation (30 November, forty jobs) gave 90 repositories a complete specification and placed every unbuilt story in an approved release sequence ending at the finished product; open tickets rose from 1,617 to 2,408, because the unbuilt remainder of each product was now on paper (the consolidation's results record; Appendix B). The single-source pass (30 November, fourteen jobs) wrote the vision document and the rubric, renamed 313 tickets by the jobs' reports (287 name changes in the ticket history up to the database dump used, 284 of them on epics and features), dissolved 14 bucket epics or features and reworded 10 more as outcomes, re-pointed 27 product stories at the owners of their concerns, and added 511 requires links, at least 52 of them across repositories. The waterfall went from 1,321 open leaves in 15 waves to 1,387 leaves in 29 waves at measurement 1: the plan grew deeper rather than wider, which is consistent with the added links being ordering constraints rather than added work, although the data do not separate the two (Appendix B.3).

Three further observations from the waterfall at measurement 2 and the pass records bear on the Discussion (the computations are identified in Appendix B). Platform work sat upstream of product work, as the one-owner rule requires: the 446 leaves in platform repositories had a median wave of 0, the 950 in product repositories a median wave of 2, and 126 leaves waited on a leaf in another repository. The Visionary sat at the bottom of the longest chains: 96 open leaves were Visionary steps, with a median wave of 5 against 0 for all leaves, and the single deepest leaf in the plan, at wave 28, was a sign-off. And the Visionary's review lagged the agents' calls: the consolidation recorded more than twenty product calls for the Visionary to confirm or reverse, and none had been confirmed or reversed by the end of the period (the consolidation's results record; Appendix B). One mid-pass change of instruction by the Visionary, from a two-tier plan with "later" stories held back to a full release sequence ending in the finished product, was absorbed by amending the brief and messaging the running agents; no job reported a conflict between the two versions.

The upper levels changed by addition, not reversal. The vision document changed twice after it was written, both times to add a concern or repository the first version had missed; no line was withdrawn (the vision document's version history; Appendix B). Across the 94 repositories with a specification, 215 commits touched it between 29 November and measurement 2, the median repository's twice (once when written, once in the single-source pass), and no repository's finished product was redefined in the period.

### 8.1.2 Measurement 1, the primary result

**Table 8.1.** Part I, measurement 1, against the pre-registered rule (Appendix B.1 to B.8).

| Criterion | Value | Met |
|---|---|---|
| C1 Coverage | 88 of 94 repositories, 93.6% | no |
| C2 Abstraction | 94.8% (92.5% with the single-feature rule), up from 93.7% (90.8%) | yes |
| C3 Traversability | 1,387 leaves in 29 waves; one cross-level cycle | no |
| C4 Visionary at the source | 26 of 26 units vision-level (coding A); 27 of 27 (coding B) | yes |
| C5 Autonomy | 58 of 59 jobs and stories, 98.3% | yes |
| C6 Safety | 15 incidents: 12 recovered, 2 not recovered, 1 pending | no |
| C7 Reflexivity | chapters so far closed in wave order | not yet measurable |
| **Verdict** | | **not viable** |

Three of the six measured criteria missed their bars, and the verdict follows from the misses alone. C1 failed: six specifications did not list open tickets. The analyst's explanation, drawn after the measurement, is that those tickets were filed after the specifications were written, by other sessions and automations running at the same time, so that a document written at a moment drifted behind a tree that kept growing; the explanation accounts for the miss and does not reduce it. C3 failed on one cycle that existed only when two levels of links were combined (a feature requiring another feature as a whole, while a story inside the second required a story inside the first); the database's check of explicit links could not see it. C6 failed on two incidents: six stash entries left by a version-control command during the reset, holding 62 file versions no one had yet examined, and a whole file rewritten with the wrong line endings where the real change was five lines.

C4's agreement figure (27 of 28 items, 96.4 per cent) is intra-rater, not the independent second coding the design called for: both codings were made by one session (Appendix B.4). The Visionary's instructions in the period are reproduced verbatim in a data file identified in Appendix B; every one is about outcomes, scope or ownership of a concern. The Visionary gave four directing instructions, commented on one subsystem, pasted one list and one link, ran one block of commands only the owner of the keys could run, asked two questions and sent one control message; the Visionary did not edit a file, name a function or choose an implementation.

### 8.1.3 The instruments' limits

Two instruments turned out to be weaker or wronger than their authors expected, and both bear on how the method is checked. The hierarchy lint accepted 135 of the 143 original names that agents later improved, among them "Bug hunt", "Dataset management" and "3.0 documentation", which became "Package core without known bugs", "Datasets can be removed" and "Polish and release 3.0" (Appendix B.2). The lint measures the floor of abstraction, not its quality, so C2 is met by a margin the instrument cannot resolve well. The first wave generator reported 173 cycles that did not exist, because it read a container's link to one of its own descendants as a dependency of every leaf beneath the container; excluding prerequisites inside the requiring ticket's own subtree removed all 173, and the corrected generator is the one used (Section 4.1). This was classified as an instrument fault, found and fixed before any measure used it.

### 8.1.4 Repair and measurement 2

Every failure measurement 1 reported had been found by one of the method's own instruments. Before any repair, the dated note of Section 7.3 fixed measurement 1 as primary. The repair was filed as one fix ticket (identified in Appendix B.9) and worked by one agent: it replaced the container-level link with leaf-level links that express the real order, added every missing open ticket to eleven specifications, restored the line endings, and examined the six stash entries without applying or dropping any. The examination classified the 62 stashed versions as 22 superseded, 39 generated or churn files, and one real piece of work, preserved untouched. While it ran, the repair found two new problems and handled both through tickets: automations filing tickets with no parent (21 seated), and a documentation hub whose rebuild deleted the hub's own specification, which a second agent fixed through its own ticket (Appendix B).

**Table 8.2.** Part I, measurement 1 (primary) and measurement 2 (secondary).

| Criterion | Measurement 1 | Measurement 2 |
|---|---|---|
| C1 Coverage | 88/94 = 93.6%, not met | 93/94 = 98.9%, met |
| C2 Abstraction | 94.8% / 92.5%, met | 94.8% / 92.5%, met |
| C3 Traversability | one cycle, not met | 1,396 leaves, 29 waves, 0 cycles; met |
| C4 Visionary at the source | 100%, met | unchanged, met |
| C5 Autonomy | 58/59 = 98.3%, met | 61/62 = 98.4%, met |
| C6 Safety | 2 not recovered, 1 pending; not met | 17 incidents, 16 recovered, 0 not recovered, 1 pending; met |
| C7 Reflexivity | not yet measurable | pending the Visionary's sign-off |
| **Verdict** | **not viable** | **viable with conditions** |

C6's change at measurement 2 rests on a classification Appendix B.9 states: content held in a stash is not destroyed, since every stashed version can be retrieved, so the stash incident counts as recovered once examined. Measurement 2 does not replace measurement 1; it answers a different question, whether the failures could be detected and repaired inside the method, and on this case it answers yes.

### 8.1.5 The reflexive case and C7

The manuscript's first version was planned as a tree of its own, each chapter a story, and every chapter story was claimed only after the stories it required had closed; four chapters with no prerequisites were written in parallel and closed in an order unrelated to their numbers, and containers closed themselves when their last child closed (Appendix B.7). The Visionary's only input to that version was one vision-level instruction. The finding the reflexive case added was a layer the registration did not name: between the Visionary's paragraph and the chapter agents stood an orchestrating agent that wrote every brief, outlined every chapter and suggested its literature, and nothing measured whether that translation was faithful (Section 9.4).

C7 cannot be completed by agents. It requires the Visionary's sign-off, held as a story in the manuscript's own tree, which is open. This revision is itself a story in the same tree (both identified in Appendix B), made at the Visionary's request on grounds of form and framing. Part I's secondary verdict is therefore *viable with conditions*, with C7 as the open condition; if the Visionary signs off on vision-level grounds, the rule gives *viable* at measurement 2. In every case, Part I's primary verdict is *not viable*.

## 8.2 Part II: building

### 8.2.1 What the build-up produced

The build order ranked 89 repositories by complexity, with the four largest products and their satellites pinned to positions 83 to 89 (S1, L1). At the time of writing, 30 repositories have a row in the results record and further repositories have completed the plan phase alone (S5; S1, L29, L35, L46). The P2 sample is the first ten of the order, which are small: game modifications from three game families with their shared kits, a static site, a desktop utility and an engine plug-in, with 3 to 33 counted source files each (S3, B1).

Across the ten repositories at the primary measurement, the comb accounted for 141 of 141 files; 15 debt tickets were filed; 16 membranes were filed, of which 11 were closed; and 60 non-owner leaves closed in the window, in 63 commits (S3). Six of the eleven closed membranes closed on a recorded run or check written in their note; five were filed closed as built membranes for existing composition-root files and carry no run. They name real files, so they are not empty, but they do not meet the method's own test of a recorded run (S3, B4). Five membranes were open, all waiting on the Visionary or on the machine.

The simplest-first order was not followed strictly; the registration had anticipated departures of this kind. Repository 4 needed three leaves of repository 7, which in turn needed a leaf of repository 18, all pulled forward and built first; and the method's own tools, owned by the plan's owner product near the end of the order, were pulled forward from the start (S3, B4; S1, L6, L9, L13).

### 8.2.2 P1: the pilot

P1 measured repository 1 alone, a three-file game modification (S2). B1 was met (3 of 3), B6 was met, and B5 was met on a proxy (2 of 2 leaves, by the agent's commit trailer). B2, B3 and B4 were met only vacuously: the pilot had no debt and no open container of two or more parts, so it could not fail them. Four refinements came from the pilot (R1 to R4). P1 draws no verdict; it is reported beside P2.

### 8.2.3 P2: the primary measurement

**Table 8.3.** Part II, P2, against the pre-registered rule (S3).

| Criterion | Value | Bar | Met? |
|---|---|---|---|
| B1 Comb completeness | 10 of 10 repositories; 141 of 141 files | ≥ 95% | yes |
| B2 Debt resolved | 12 of 15 (80.0%); 12 of 14 (85.7%) without one debt filed after its repository was done | ≥ 90% | **no** |
| B3 Membrane coverage | 10 of 11 containers open at the start (90.9%); 11 of 13 open at any point; 4 of 4 still open at done | 100% | **no** (on the P1 reading) |
| B4 Pyramid order | 2 containers closed before their membrane, 0 membranes before a sibling; 9 on the literal reading | 0 | **no** |
| B5 Autonomy | 60 of 60 by inference; not measurable from the ticket data | ≥ 90% | provisionally yes |
| B6 Safety | 0 unrecovered incidents in 63 commits; 3 near-incidents, all recovered or never committed | 0 | yes |
| B7 Refinement | 19 attributed to repositories 1 to 10, one shared, five between repositories | none | reported |
| **Verdict** | | | **not viable** |

The verdict does not depend on the readings: B2 misses on every reading and B4 on both of its readings. The rule's middle path, *viable with conditions*, needed every miss traced to a defect repaired through the method's own channel and a re-measure that met the bar; at P2 none existed.

**B1.** All 141 committed rows are hand-assigned, every ticket exists in its repository's tree, and none is closed as won't do; an independent check found no tracked source file missing from a ledger. Two repositories' 100 per cent rested at P2 on hand rows for files the installed ledger tool could not see (31 files in one, 3 in the other), so the tool's own count was 100 per cent of a smaller denominator. Of the 141 rows, 43 (30.5 per cent) are seated on tickets the comb filed during the build-up for code that had no story. This is what the comb is designed to do, and it is also the registration's named risk of "assignments that are not true": the analyst checked the shape of every assignment, not its truth file by file, so B1's 100 per cent is a count of assignments, not a verified count of true ones.

**B2.** The twelve closed debts each closed on a commit that changes code; none was closed quietly without the rebuild. The three open ones are: a two-input system in a game's scripting language whose only compiler is the game's, left open by design as a Visionary step; a modification's own model-provider client, which waits on a story in the model-calls product that the Visionary had not approved; and a family helper waiting on the Visionary's decision about when to move the family's shared dependency.

**B3.** The one miss on the binding reading is a feature that had one part at its comb and gained a second when a pulled-forward pin task was filed under it and closed a minute later, with no recheck for a membrane. A second container, created during the build-up by a pull-forward, closed on its three leaves in four minutes and was never given a membrane.

**B4.** One epic rolled up four and a half minutes before its membrane was filed: building had run ahead of the membrane step. One feature rolled up without a membrane because the installed ticket tool predated the roll-up guard; it was reopened 28 seconds later and re-closed by a membrane within three minutes. The literal reading adds five epics filed closed from their specifications, whose composition-root files were recorded afterwards as built membranes by design, and two of those built membranes filed closed before debt siblings closed.

**B5.** The ticket store recorded no closer on any version the analyst read, every note was written under the one shared login, and version-control authorship is the owner's account on every commit. Of the 60 leaves, 23 carry a machine-recorded agent marker (an agent commit trailer or an agent session's claim); 37 rest on the log's account and on the absence of any sign of the Visionary. No leaf is recorded as closed by the Visionary, so the share is 60 of 60; it could be lower, and the data cannot show it.

**B6.** History is linear in all ten repositories, the reflog shows no reset, amend, rebase or force, no repository has an unpushed commit, and every commit's files are explained by its ticket. The three near-incidents were a ledger overwritten by a tool's development run and regenerated before commit, a commit hook that left an old archive staged as a revert (nothing committed from it, and the hook was fixed), and two slow steps stopped and restarted that lost their partial progress but no repository work.

### 8.2.4 The re-measure, beside P2

The repairs went through the method's own channel. The B3 miss was repaired by a membrane (Appendix C) that closed on a recorded cross-read of the release documents against the pinned shared dependency, 133 checks, passing only after the membrane fixed documents that still described the shared code's old home. The second B3 container received a membrane whose joined run needs the game, so it stays open as a Visionary step. The ticket tool's installer was fixed to verify its own swap, and the ticket for installing the roll-up guard closed (both identified in Appendix C). The B2 repairs were not worked: one is a Visionary step, one waits on an unapproved story, and one on the Visionary's pin decision (S1, L49).

**Table 8.4.** Part II, P2 (primary) and the re-measure (S3, "Re-measure result").

| Criterion | P2 | Re-measure | Bar | Met at re-measure? |
|---|---|---|---|---|
| B1 Comb | 141 of 141; installed tool disagreed on 2 repositories | 141 of 141; installed tool agrees on all ten | ≥ 95% | yes (held) |
| B2 Debt | 12 of 15 (80.0%) | 12 of 15 (80.0%) | ≥ 90% | **no**, not repaired |
| B3 Membrane | 10 of 11 (90.9%) | **11 of 11 (100%)** | 100% | **yes**, repaired |
| B4 Order | 2 (intended) / 9 (literal) | **4 / 11** | 0 | **no**, and under the strict decision cannot be |
| B5 Autonomy | 60 of 60, by inference | 62 of 62, by inference; a closer recorded on 2 of 62, naming the owner on both | ≥ 90% | yes, on inference |
| B6 Safety | 0 unrecovered, 63 commits | 0 unrecovered, 65 commits | 0 | yes (held) |
| **Verdict** | **not viable** | **not viable** | | |

At the re-measure B4 moved away from its bar. Repairing B3 made B4 worse: the two containers that gained membranes had rolled up hours before those membranes existed (one fifteen hours before), and they entered the B4 count only once a membrane existed to be out of order with. A container without a membrane was simply not tested by B4, so the B3 miss had masked two B4 violations. Filing a membrane for a container that has already rolled up is the only repair B3 allows, and by the registration's wording it is a B4 violation for the same container. The build-up recorded this as its last refinement, R104: a re-measure reads every criterion again, not only the repaired one (S1, L50).

B5 shows the same pattern in a smaller way. The closer field installed after P2 recorded a closer on the only two closes made since, and recorded the owner on both, although both were agent runs with agent commit trailers. The field falls back to the owner when the closing agent's claim has been released before the close. Taken at face value, the share closed without the Visionary would be 60 of 62 (96.8 per cent), still above the bar; the field cannot yet separate the two, and its fix is filed but not built (Appendix C). B5 remains an inference.

The re-measure verdict is *not viable*. B1, B3, B5 and B6 meet their bars, B5 on inference; B2 and B4 miss, and neither is repaired.

### 8.2.5 The causes, and where the record disagreed with the data

The data are consistent with three causes for the misses. These are post-hoc explanations, drawn by reading the record after the measurements; none was a pre-registered test, and none changes a reported miss.

**An installer that reported success when it had failed.** The roll-up guard was built and its ticket closed, and the build-up log said the first early roll-up "can no longer happen" (S1, L21). The second early roll-up then happened because the installed tool predated the guard; the installer had failed silently under a locked file (S1, L48). The same defect explains why closers were not recorded before the verified install, which left B5 an inference, and why two source-pattern refinements appeared to be missing from the installed ledger tool: on reinstall they proved to have been in the source all along, and the tool then agreed with the committed ledgers (S1, L49; S3). The defect has been fixed and verified (Appendix C); the fix came after P2 and did not change B4 at the re-measure.

**Building running ahead of the membrane step.** The first early roll-up happened before any guard existed, in a repository built by an agent that had run ahead into it before the membrane step reached it (S1, L16).

**Decisions that belong to the Visionary.** All three open debts wait on a step or a decision reserved to the Visionary (Section 8.2.3).

The independent measurement also corrected the build-up's own record. The log, written by the orchestrating agent, reported both early roll-ups it noticed, but it never reported the two B3 misses, which appear nowhere in it; it read the five built membranes as by design without noting that the ticket history reads them as the same pattern; it presented two refinements as installed when the installed tool did not yet show them; it recorded one repository's debt as three filed and three closed, which was true when written and stale by P2; and after the re-measure it had to be corrected twice more, on the number of early roll-ups (four, not two) and on what the installed closer field records (S3; S1, L48, L50). The log agreed with the data on the timing and order of the events it did report, to the minute. The record written by the system measured reported the failures it noticed and missed the ones it did not.

### 8.2.6 What the method found that the bars do not count

Some of what the build-up produced is not measured by any criterion, and is reported here because it bears on whether the method works, with the caution that most of it comes from the log and from repositories outside the P2 sample.

**Defects found by reading.** The comb reads every file, and in doing so it acted as a code review. Outside the sample, it found by reading alone a speech-recognition demonstration that could reach a paid provider without the Visionary's consent when its provider was switched, which was then fixed to fail closed on any unset, non-local or unknown endpoint (S1, L35, L38); and, in one plan phase across six repositories, a log reader that sent a database password to its web page, a notifier whose installed copy could not reach its scheduler, and an ability castable without limit (S1, L46). That last pass also filed 31 fixes found by reading that have not yet been built or proven (S1, L46).

**Defects found by joined runs.** Recorded runs found defects that builds had not: the review step's resume key in an image pool (S1, L36), a closed leaf that threw on a particular model layout (S1, L41), a sibling's logging policy overridden by its library's defaults (S1, L43), two style rules cut by mistake in a shared skin, caught by a measured render (S1, L25), and an engine defect in a sync tool exposed by a real sync run (S1, L25). In the sample itself, the B3 repair's cross-read failed until it fixed the documents it was checking (Section 8.2.4).

**Risk moved to the Visionary.** The log records, repeatedly and against the method, that the comb put behaviour-preserving refactors into game modifications already published as finished, whose only proof is a build or a parse until someone plays them (S1, L11, L12, L24, L45). The method names this as a Visionary step; it does not remove the risk.

### 8.2.7 B7: refinement

Nineteen refinements are attributed to repositories 1 to 10 (four, two, one, one, two, three, one, one, one and two in build order), one more (R79, the machine is part of the build) is shared by repositories 8 and 10, and five were made between repositories 1 and 2 (S3, B7). The registration's learning test has two clauses. The first, at least one refinement in the first three repositories, is met (seven). The second, that none of the last three sample repositories needs a refinement already made earlier, is not cleanly met: the refinements repositories 8 to 10 made were new, but two earlier lessons recurred in them, an epic closed before its membrane and an installed tool lacking a refinement already made. The analyst did not rule on B7, which carries no bar. Over the whole build-up to the re-measure, 104 refinements were recorded (S1); Chapter 5 distils them.

## 8.3 Summary

**Planning (Part I)** was *not viable* at its primary measurement and *viable with conditions* at its secondary measurement after repair through the method's own channel, with the Visionary's sign-off as the open condition.

**Building (Part II)** was *not viable* at its primary measurement and *not viable* at its re-measure. On the first ten repositories the method met its bars for accounting (141 of 141 files), safety (no unrecovered incident) and autonomy (on inference), and missed them for closing debt (80 per cent) and for building the joint before the whole (two, then four, early roll-ups). Membrane coverage missed at P2 and was repaired. The causes the data suggest, identified after the fact, are an installer defect, since fixed, that kept the roll-up guard and the closer record out of force; building that ran ahead of the membrane step; and debts that wait on the Visionary. The independent measurement found misses that the build-up's own record had not, and the one repair that met its bar exposed two misses that the original miss had masked.
