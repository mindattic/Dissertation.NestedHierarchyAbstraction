# Chapter 10: Threats to Validity

Both pre-registrations declared their main threats in advance. This chapter states them, and the threats the evaluation found, with what limits each and what it leaves open. Section 10.1 covers threats from who measured and how; Section 10.2 threats from measuring a system that repairs itself; Section 10.3 threats to generalisation; and Section 10.4 threats from the instruments and sources.

## 10.1 The measurer and the record

**The orchestrating agent is part of the system measured.** The agent that ran both evaluations also wrote the specifications, the briefs, the build-up log and the measurement notes, and, under the Visionary's delegation, decided two readings of the second registration. The agents that did the work are of the same kind as the agents that wrote this dissertation. Four things limit the conflict without removing it. The criteria, bars and verdict rules were fixed before the results. The Part I measures were computed by committed scripts whose outputs are kept (S4), and Part II's were taken by a read-only analyst agent from the ticket store and the version history, reading the orchestrating agent's log only as claims to check (S3). The unfavourable verdicts are reported first. And the raw record is public and unedited. What the evaluation can show is that the procedure was followed and the record is consistent; it cannot show that a disinterested evaluator would have concluded the same.

**One shared login.** The Visionary and every agent worked under one operating-system login, and every commit carries one version-control author. The ticket store recorded no closer before the verified install, and since then records `owner` when an agent's claim has lapsed before its close (Section 8.2.4). Autonomy (C5, B5) is therefore inferred from agent commit trailers, session claims and the absence of any sign of the Visionary, and the agent responsible for a given action is known from the orchestrating session's transcript, which is not a public artefact. The bars were met on every reading the analysts could construct, but a lower true share cannot be excluded.

**History-based accounting.** The comb seeds its ledger from version history and ticket references, which the registration names as a limit: they trust commit subjects and references. The method's own principle (Section 5.1) replaces every history credit by an assigned row after reading, and all 141 rows in the sample are assigned. But the analyst verified the shape of each assignment (the ticket exists, is seated and is not closed as won't do), not its truth file by file; the pilot's measurement read one file against its story, and P2 did not repeat that for 141 files. Of the 141 rows, 43 are seated on tickets the comb itself filed, which is the method working and also the registration's named risk of assignments that are not true.

**The log as record.** The build-up log was written by the orchestrating agent as the work happened, and it is the only source for many of the instances Chapter 5 cites as evidence for the principles. Its account of events agreed with the ticket store to the minute wherever both exist, but it missed events (Section 8.2.5). Instances cited from the log are therefore illustrations of a principle, not measurements of it, and Chapter 5 cites them that way.

**Survivorship.** Incidents are counted when an agent reported them or a measure found them. An action that damaged something unnoticed would leave no entry, so the safety counts are lower bounds; "zero unrecovered" means zero unrecovered among the incidents found.

## 10.2 Measuring a system that repairs itself

**Repair aimed at the measure.** In both parts, a measurement named defects and the system then repaired exactly those defects and measured again. A system that measures itself and fixes what the measure points at will improve on the measure faster than on what the measure does not see. Both registrations limit this by fixing the first measurement as primary before any repair and never changing a bar, and the verdicts are reported accordingly. They do not remove the risk that the secondary results overstate the method's general improvement.

**Repairing one criterion can expose misses in another.** Part II's re-measure shows a second effect, the reverse of the first. Repairing membrane coverage made pyramid order worse, because the containers that lacked membranes had not been testable for order until they had one (Section 8.2.4). A miss on one criterion masked misses on another, and the repair revealed them. The general point applies to any evaluation that measures and repairs: a re-measure must read every criterion again, not only the repaired one, and criteria that depend on the same objects must be read together. A first measurement may understate failure where criteria interact, as well as a second overstate success where repair targets the measure.

**The method changed while it was measured.** The build-up was refined 104 times during the study (Section 4.10), and P2 measured a method different from the one registered, with tools refined during the pilot and after it. The registration anticipated this by describing refinement as part of the method and fixing the bars, not the procedure. But "the method" that the verdicts describe is the method as practised during the study, not a fixed version of it, and the instruments that measured it were in some cases refined in the same period (the ledger tool's source patterns, the closer field).

**Readings decided after the first result.** The readings of B3 and B4 used at the re-measure were decided after P2 was seen, by the orchestrating agent under the Visionary's delegation. Both decisions were made in the direction that cannot favour the method: B4 strict (a repaired violation still counts), and B3 as at the pilot (fixed before P2). The decisions are recorded with their reasons (S1, L49), and the verdict does not depend on either.

## 10.3 Generalisation

**A single case.** One Visionary, one portfolio, one family of models, one machine, over days. The results are an existence proof or disproof for this configuration, not an estimate for others. The portfolio is broad (applications, games, modifications, libraries, tools, manuscripts), which makes it a demanding case for coherence across products, but breadth is not replication.

**A small, early sample.** Part II's sample is the first ten repositories of an order sorted by complexity, so it is the ten simplest: 141 files in all, the largest repository 33 files. The registration anticipated that the early repositories would be small and that P2 might say little about the largest products. The vacuous passes of the pilot (B2 to B4, which one tiny repository cannot fail) are an extreme instance of the same limit.

**The four pinned products have not been reached.** The order pins its four largest products and their satellites last, at positions 83 to 89, the largest of them with 1,964 tracked source files and about 1.8 million lines, including generated code (S5; S1, L6). Nothing in this evaluation tests the method on a product of that size. The comb's cost grows with the number of files, the number of containers and joints grows with the product, and the four products are where the Visionary's vision is most elaborate and the agents' calls most numerous.

**A short horizon.** Both parts measured days of work. Part I measured the plan, not the products; Part II measured the first repositories built, not the portfolio. Many changes the build-up made to published game modifications are proven only by a build or a parse until someone plays them (Section 8.2.6), so behaviour regressions would appear only later, if at all, and are not in the safety counts.

**No comparison.** There is no flat-plan control. The strongest test of the method would be the same Visionary directing the same kind of fleet against a flat ticket list, with no hierarchy, no vision document, no comb and no membranes, over a comparable period (Section 11.2).

**One machine.** Both evaluations ran on one machine, under one set of model accounts. Nothing in this dissertation claims how the method behaves when its agents run on many machines; that question is treated separately in Lease-Fenced Agent Mesh.

## 10.4 Instruments and sources

**Coarse instruments.** The hierarchy lint measures only the floor of abstraction (Section 8.1.3). C4's two codings were made by one session, so their agreement is intra-rater. B5 has no direct instrument at all in the data measured.

**Readings of the registrations.** Both registrations left choices open (how a single-feature epic counts toward C2; how instructions are divided for C4; what "open at done" means for B3; whether a repaired violation counts for B4). Each was fixed and reported with its alternatives, and no verdict depends on the choice, but a different evaluator might have registered the criteria more tightly.

**Uneven source verification.** Sources were verified to different depths for reasons unrelated to their content (Appendix A). In particular, the hybrid-process literature that frames the central claim (Boehm & Turner, 2003; Kuhrmann et al., 2017; Klünder et al., 2019; Kuhrmann et al., 2022) was read only at the level of abstracts or catalogue records, and Chapter 2 confines its claims to what those establish.
