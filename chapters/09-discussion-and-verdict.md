# Chapter 9: Discussion, Limitations and Verdict

This chapter weighs what Chapters 7 and 8 found. Section 9.1 takes the paradigm's four parts in turn, nested-hierarchy abstraction, reverse traversal, source to sea, and the human at the source, and says what the evidence shows about each, including where it failed. Section 9.2 applies the pre-registered verdict rule exactly as it was written, settles criterion C7 as far as it can be settled before the manuscript is finished, and states the verdict conditionally on the one step only the owner can take. Section 9.3 turns the unmet or weakly met parts into requirements on practice, each now a filed ticket or a written rule. Section 9.4 sets out the limitations and threats. Section 9.5 names the work that would test the paradigm further, and the findings that would falsify it. Section 9.6 concludes.

Chapter 7 said that Chapter 8 would measure C7, and Chapter 8 measured it only as far as the manuscript then existed, deferring the final value to this chapter. This chapter records that value (Section 9.2.2), so the deferral ends here.

## 9.1 What the evidence shows

### 9.1.1 Nested-hierarchy abstraction

Chapter 3 asked for each level of the plan to be as abstract as it can be: epics name outcomes, features capabilities, stories behaviours, tasks code, and no level names what lives below it. Three findings bear on whether that rubric can be applied at scale by agents.

**It was applied, and visibly.** The source-to-sea pass renamed 287 tickets on 30 November by the database's own count, 284 of them epics and features, against 313 renames in the jobs' reports (Chapter 7, Section 7.1.3). The changes run in the rubric's direction. "Bug hunt" became "Package core without known bugs", "Release hygiene" became "Every release proven", "Dataset management" became "Datasets can be removed" (Section 7.2.2). Each moves a name from an activity or a topic to an outcome or a capability. Fourteen bucket epics or features were dissolved and ten more reworded as outcomes. Agents did not only follow the rubric. They also judged, in ten cases, that a bucket's features already formed one outcome and that the fault lay in its name. That judgement is the rubric's intent rather than its letter, and Section 7.5.2 counts it as a deviation for exactly that reason.

**It cannot yet be measured well.** C2 was met, from 93.7 to 94.8 per cent under the lint alone and from 90.8 to 92.5 per cent with the single-feature rule. But the lint accepted 135 of the 143 original names that agents later improved (Section 7.2.2). A regular expression looking for file extensions, bucket words and leading verbs can tell that "UserController.cs refactor" is not an epic. It cannot tell that "Dataset management" is a topic and "Datasets can be removed" a capability. The lint measures the floor of conformance, not its quality, so C2's margin rests on a weak instrument. The rubric may be sound and its application may be good. This study can show the second only through the rename record, not through its pre-registered measure.

**Its four-level form is not always worth its cost.** Chapter 8 noted that several of the manuscript's own features hold exactly one chapter, and at measurement 2 the portfolio still held 35 single-feature epics, 7 of them recorded as deliberate (Section 7.2.2). The rubric's response, that a one-child level is acceptable when it names a real capability, held up in practice. Agents recorded the call rather than inventing siblings to fill the shape. But it also means that for small repositories (a mod, a library at its finished version) the hierarchy is partly ceremonial, and its benefit is concentrated in the large ones: GridGame.Unity, Prose, the Orchestrator.

### 9.1.2 Reverse traversal

Chapter 4 proposed that work be planned top-down and built bottom-up, in waves set by a dependency graph that crosses repositories.

**The graph is real and it ordered the work.** The pass added 511 `requires` links, at least 52 of them across repositories. The waterfall went from 1,321 open leaves in 15 waves to 1,396 leaves in 29 waves at measurement 2 (Sections 7.1.3 and 7.3.2), deeper rather than wider, which is what real ordering constraints should produce. Platform work sits upstream of product work as the method requires: platform leaves have a median wave of 0, product leaves a median wave of 2, and 126 leaves wait on a leaf in another repository (Section 7.5.4).

**The order was kept where it could be observed.** In the reflexive case every story was claimed only after its prerequisites had closed. The four wave-0 chapters were written in parallel and closed in an order unrelated to their numbers, and containers closed themselves when their last child did (Chapter 8, Section 8.4). Elsewhere, the period's own record shows a separate session working its queue at the same time: Gadfly features GAD-T958, GAD-T961 and GAD-T975, among others, were opened, built and closed on 30 November by a session this study did not direct (ticket history). The plan was being drained bottom-up while it was being rebuilt, and the rebuild did not stop that work.

**Its failure was a failure of levels.** C3 failed at measurement 1 on a single cycle that existed only when two levels of linking were combined: a feature required another feature as a whole, while a story inside the second required a story inside the first (Section 7.2.3). The database's check of explicit links could not see it. The first waterfall generator had made the opposite mistake, reporting 173 cycles that did not exist because it let siblings depend on each other through their shared ancestor. Both mistakes come from the same source: the paradigm orders work at two levels at once, and links that are acyclic at each level can loop when combined. The traversal model is sound, but its correctness depends on an instrument that reasons about containers, and in this case that instrument was itself written and corrected during the study.

**Interruption was cheap, capacity was not.** The account's usage limit stopped work twice. Every stopped job resumed from its own tickets with a one-line instruction and none had to be replanned, as Chapter 4 argued it should when state lives in tickets and commits (Section 7.4). But the 40 consolidation jobs took three usage windows, and the throughput of the whole method is bounded by the budget of the account that runs it, not by the plan.

### 9.1.3 Source to sea

Chapter 5 argued that many repositories stay coherent only if they flow from one written vision and one owner per concern.

**One vision settled conflicts that would otherwise have reached the owner.** Four disagreements between repositories reached the coordinator: who drives s&box games, whether GridGame's design system sits on MindAttic.Components, whether cross-machine "hub-and-spoke" work is in the product, and who owns generated speech, image and video. Each was settled from `docs/ECOSYSTEM.md` and none went to the owner (Section 7.5.3). The source changed twice in the period, both times by addition: repositories and concerns the first version had missed. No line was withdrawn (Section 7.1.4).

**The ownership rule found real duplication.** The pass made 27 platform re-points, product stories changed to use the owner of their concern, and reported about 20 missing owner stories, which MAT-T477 filed as 24 stories in 14 repositories (Table 7.1). The credential case of Chapters 3 and 5 is the clearest instance: dead keys in environment variables overrode the vault, two products called the same provider at different endpoints, and one product kept its own provider clients. One owner instruction became a cross-repository tree (M.VALT-T200 and its matching stories in Legion, Prose, Tutor and Hardware.Claudia), with its `requires` links pointing upstream to the owner of the concern (Section 7.5.5).

**But in this period the source produced plans, not products.** None of the credential tree was built in the period, and neither was any of the rest of the plan the passes wrote. The source-to-sea principle was shown to organise the plan; that it produces a coherent built portfolio is a claim about the future, which Section 9.4 treats as the study's largest limitation.

**The source is not the only translator.** Chapter 8 found a layer the pre-registration did not name. Between the owner's paragraph and the workers' output stands a coordinator that turns the vision into specifications and briefs, and nothing measured whether that translation was faithful (Section 8.6). In this case the translation can be checked by hand, because the source is short and every brief is in the record. In a larger or longer run it would need its own check. The river has a first stretch, and its fidelity to the source is the paradigm's least-examined assumption.

### 9.1.4 The human at the source

The claim under test is that one human, acting only as the visionary, can direct the fleet (`docs/PREREGISTRATION.md`).

**What the owner said was vision.** Every coded unit of the owner's instructions in the period was vision-level, 26 of 26 under one coding and 27 of 27 under the other (Section 7.2.4). The owner gave four directing instructions, commented on one subsystem, pasted one list and one link, ran one block of commands only the owner could run, asked two questions, and once said "do". The owner did not edit a file, name a function or choose an implementation (Section 7.5.4). On this record the human was at the source.

**What the agents did was the work.** Of 62 jobs and stories at measurement 2, 61 finished without the owner's hands other than owner-only steps (Section 7.3.2). The one exception, a ThinkTank commit blocked by a hung build, was later found to be a defect in the commit hook and fixed by an agent (TT-T165).

**The owner is still a bottleneck, by design and by default.** By design, because sign-offs sit at the end of every release sequence: 96 open leaves are owner steps, with a median wave of 5 against 0 for all leaves, and the single deepest leaf in the whole plan, at wave 28, is an owner sign-off (GGS-T70; Section 7.5.4). By default, because the agents' product calls accumulate unreviewed. More than twenty such calls were recorded for the owner to confirm or reverse in the consolidation alone, and at the end of the period none had been confirmed or reversed (Section 7.5.1). A human at the source who does not read what the river carries back does not steer it. The paradigm places the owner well. It does not make the owner's review happen.

## 9.2 The verdict

### 9.2.1 The rule, as written

The pre-registered rule reads:

- **Viable:** C1, C3, C6 and C7 met, and at least two of C2, C4, C5 met.
- **Viable with conditions:** C3 and C6 met, and at least three of the remaining five met; the conditions are the unmet criteria, stated as requirements on practice.
- **Not viable:** otherwise.

The pre-registration's measurement note, committed after measurement 1 and before any repair, fixed measurement 1 as the primary result and measurement 2 as a secondary result reported beside it, never replacing it.

**Table 9.1.** Both measurements against the rule.

| Criterion | Measurement 1 (primary) | Measurement 2 (secondary) |
|---|---|---|
| C1 Coverage | 93.6%, not met | 98.9%, met |
| C2 Abstraction | met | met |
| C3 Traversability | one cycle, not met | 0 cycles, met |
| C4 Owner at the source | met (intra-rater) | met (intra-rater) |
| C5 Autonomy | 98.3%, met | 98.4%, met |
| C6 Safety | 2 not recovered, not met | 0 not recovered, met |
| C7 Reflexivity | not measurable | see Section 9.2.2 |

**Primary verdict: not viable.** At measurement 1, C1, C3 and C6 were not met. Neither the "viable" branch (which needs C1, C3 and C6) nor the "viable with conditions" branch (which needs C3 and C6) applies. By its own rule, the paradigm as first applied to the MindAttic portfolio was not viable. That is the dissertation's primary result, and nothing below changes it.

**Secondary verdict: viable with conditions, pending the owner's sign-off (C7; Section 9.2.3).** At measurement 2, C3 and C6 were met, and of the remaining five criteria C1, C2, C4 and C5 were met, four where the rule asks for three. The rule gives "viable with conditions", and the condition is the unmet remainder, C7.

### 9.2.2 C7, settled as far as it can be

C7's definition: *every chapter maps to a closed story, written by agents in wave order, and the owner's inputs to the manuscript are vision-level.*

When this chapter was written, Chapters 2 to 8 had each closed as one story (DNHA-T21, T18, T19, T20, T23, T25, T26), as had the two measurement stories (DNHA-T24, T31). Every one was claimed only after the stories it requires had closed (Section 8.4), and the owner's only input to the manuscript was the instruction quoted in Section 8.2, vision-level under both codings. This chapter is the eighth chapter story, DNHA-T27, and it closes when it is committed. Its prerequisites, Chapters 7 and 8, closed before it was claimed.

That leaves three parts the criterion still depends on:

1. **Chapter 1** (DNHA-T17), which requires Chapters 2 and 9 and is written last, by design.
2. **The ledger and exports** (DNHA-T22, DNHA-T28). They are not chapters, so C7's wording does not strictly cover them. But the manuscript is not produced through its tree until they are.
3. **The owner's sign-off** (DNHA-T29). C7 requires that the owner act only at the source. A sign-off is an owner-only act the pre-registration's claim names explicitly ("vision, specs, milestone order, purchases, sign-offs"), so a sign-off that accepts or returns the manuscript on grounds of vision keeps C7 met.

**C7's value at the time of writing:** met for eight of nine chapters, in wave order, with vision-level owner input; not yet met for the manuscript as a whole.

*Note added in the polish pass (DNHA-T28, 30 November 2026):* since this chapter was written, Chapter 1 (DNHA-T17) and the verification ledger (DNHA-T22) each closed as a story claimed after its prerequisites, and the exports close with DNHA-T28. With no owner input to the manuscript in that time, the only part of C7 still open is the owner's sign-off, DNHA-T29.

### 9.2.3 The verdict, stated conditionally

The secondary verdict turns on events after this chapter is written, so it is stated as conditions rather than assumed:

- **If** Chapter 1 closes as a story written in wave order, the ledger and exports close the same way, **and** the owner signs off DNHA-T29 by accepting the manuscript, or by returning it with vision-level direction that agents then carry out, **then** C7 is met. At measurement 2, C1, C3, C6 and C7 are then met and three of C2, C4 and C5 are met, and the rule gives **viable**.
- **If** the owner returns the manuscript with implementation-level direction (rewriting passages, choosing sources, dictating structure), or the remaining stories are completed outside the tree, **then** C7 is not met. Measurement 2 remains **viable with conditions**, and the condition is that the manuscript was not produced through its own tree.
- **In every case, the primary verdict is not viable.**

The honest reading of the two together is narrower than either alone. The paradigm, as first practised, did not meet the bar it set itself. Every defect that kept it below that bar was found by its own instruments and repaired through its own channel, a fix ticket worked by an agent, within the same day and without the owner's hands. Measurement 2 therefore answers a different question from measurement 1. Measurement 1 asks whether the paradigm works when first applied; on this evidence it does not. Measurement 2 asks whether its failures can be detected and repaired within it; on this evidence they can. A reader who weights the first question gets "not viable". A reader who weights the second gets "viable with conditions" or, after sign-off, "viable". The pre-registration chose the first as primary, and this chapter keeps that choice.

There is one more reason to hold the secondary result loosely. The repair targeted exactly the defects the measure named: the cycle, the missing specification lines, the line endings, the unexamined stashes. A system that measures itself and then fixes what the measure points at will improve on that measure faster than on what the measure does not see. The coordinator's fidelity and the quality of the abstractions were not repaired, because nothing measured them, and nothing in measurement 2 says they improved.

## 9.3 The conditions, as requirements on practice

The pre-registration says the conditions of a "viable with conditions" verdict are the unmet criteria, stated as requirements on practice. The study found more than the criteria named. Each requirement below is either a filed, approved ticket or a written rule, so it is part of the plan and not only a recommendation.

**R1. Specifications are rendered from the tree.** Coverage failed because a specification is written at a moment while the tree keeps growing, through other sessions and automations filing tickets as it is written (Section 7.2.1). A document that mirrors a database must be generated from it. Section 4 of every specification (epics, features, stories, with IDs and status) is to be rendered from the tickets the way the ticket log already is (M.TIX-T535). Prose acceptance lines stay hand-written beside the rendered IDs.

**R2. Every new ticket is seated at filing time.** Automations filed tickets with no parent while the plan was being repaired (incident I17). The tree stays whole only if the filing path refuses an orphan, or seats it under a feature, at the moment of filing. That belongs with R1 in the plan's owner, MindAttic.Tickets, and is filed as M.TIX-T538 ("Every ticket seated when filed", story M.TIX-T539).

**R3. Commit hooks never block a commit that holds no code.** Three repositories' hooks (a fifteen-minute solution build in ThinkTank, live key checks in Vault and Legion) blocked documentation commits for reasons unrelated to the documents. This stranded specifications and charters, and in one case held a repository's lock for over an hour (Section 7.4). The rule is now written into the agent standard (`mindattic-agent-standard/AGENTS.md`, "Commit hooks never block a commit that holds no code") and applied in all three repositories (TT-T165, M.VALT-T218, M.LEGN-T143).

**R4. Every claim names its agent.** The record says what happened and when, but not which agent, because every agent ran under one login, one session and one git author (Section 8.6). A claim must record the agent's role, its subagent identity and its model (M.TIX-T536, M.TIX-T537). Without this, C5 and C7 rest on the coordinator's transcript, not on the public record.

**R5. Abstraction is judged, not pattern-matched.** The lint is a floor, not a measure of quality (Section 9.1.1). Epic and feature names are to be judged against the rubric by a model panel, with the regular expression kept only as a pre-filter (MAT-T480, under MAT-T479 "The plan is checked against the source"). A judged measure would let a future study state C2 with a margin the instrument can resolve.

**R6. The coordinator is audited against the source.** The translation from the owner's words to the briefs is the paradigm's least-examined step (Section 9.1.3). Every coordinator brief is to be compared with the owner's own words and `docs/ECOSYSTEM.md` before agents are dispatched, with any added or dropped intent named (MAT-T481).

**R7. The owner's review is scheduled, not assumed.** Agents' product calls accumulate faster than the owner reads them (Section 9.1.4). The plan should surface each unconfirmed call as an owner-only leaf with a place in the waterfall, so that reviewing them is visible work with a wave, not a list in a results file. It is filed as MAT-T482 ("Owner reviews agents' product calls").

**R8. Any repetition of this study uses an independent coder for C4.** Both codings of the owner's instructions were made by one session, so their agreement is intra-rater (Section 7.2.4). This has no ticket, because it concerns the next study rather than the portfolio: any study that repeats C4 needs a second coder independent of the system under study.

R1, R3 and R4 would each have prevented a defect this study recorded. R5, R6 and R8 address what this study could not measure. R2 and R7 address what the paradigm's own instruments showed accumulating at its edges.

## 9.4 Limitations and threats

**A single case.** One owner, one portfolio, one family of models, four days. The results are an existence proof or disproof for this configuration, not an estimate for owners, portfolios or models in general (declared in the pre-registration).

**The author is the system under study.** The coordinator that chose the criteria is the agent whose planning they judge. The agents that computed the measures belong to the system measured, and the agent writing this chapter is part of the run it reports. Chapter 8, Section 8.7 sets out what limits the conflict without removing it: pre-registration, mechanical measures with committed scripts, a ledger for every external claim, the unfavourable verdict reported first, and a public, unedited record. What the case can show is that the procedure was followed and the record is consistent. It cannot show that a disinterested author would have concluded the same.

**A short horizon, and plans rather than products.** C1 to C3 measure the state of the plan, as the pre-registration declared. The claim under test speaks of directing agents to "plan, keep coherent and build". This study observed planning and keeping coherent. It observed building only incidentally: the repairs, the hook fixes, and other sessions draining their queues. Whether the 1,396 leaves of the waterfall become finished products, in the order the waves set, is the central question this study cannot answer. Royce's paper, often read as the origin of the naive waterfall, already warned that a plan of strict successive steps "is risky and invites failure" when its testing comes last (Royce, 1970). A paradigm that writes the whole product on paper first carries that risk until its products are built and tested.

**A coarse abstraction measure.** C2 rests on a regular-expression lint that cannot see most of the improvement it is meant to measure (Section 9.1.1).

**Intra-rater coding.** C4's agreement figure is the same session agreeing with itself (Section 7.2.4).

**Measurement 2 after repair.** The second measurement followed a repair aimed at exactly the defects the first had named, by the same system. The pre-registration note limits this by fixing measurement 1 as primary before the repair. It does not remove the Goodhart risk that a measured system improves on its measure faster than on what the measure stands for (Section 9.2.3).

**Survivorship in the record.** The incident log holds what agents reported and what measures found. An agent that damaged something and did not notice would leave no entry. The incidents that were caught were caught by diff review, by later agents, or by the measures. Their number is a lower bound, and C6's "zero unrecovered" at measurement 2 means zero unrecovered among the incidents found.

**Pre-registration after part of the history.** The criteria were fixed after the reset and the consolidation had happened. They were blind to the source-to-sea pass and to the manuscript, but not to the portfolio's earlier history (Section 8.7).

**Uneven source verification.** Two chapters could only search for their sources, not read them, so verification depth varies by chapter for reasons unrelated to content (Section 8.7). The ledger story is charged with raising those sources to full text before export.

## 9.5 Future work, and what would falsify the paradigm

The study's claims are stated so that later evidence can contradict them. The following findings, each observable in the same records this study used, would count against the paradigm.

**The plan does not drain.** If over the following months the waterfall's waves do not close roughly in order, if the active milestones are not reached, or if work is done outside the tree and back-filed, then the claim that a nested, ordered plan directs the building is false for this portfolio. The test is a periodic regeneration of the waterfall and the milestone checks, compared with the order the waves predicted.

**The upper levels churn.** If the specifications' finished products are redefined often, rather than added to as they were in this period (Section 7.1.4), then the premise that a product can be written down whole at the start fails, and with it the reason for planning top-down. Chapter 2's account of stepwise refinement depends on a stable specification; so does this paradigm.

**The owner reverses the agents.** If the owner, on review, reverses a large share of the agents' product calls and wont-do closures, then the fleet is not carrying the source faithfully, and the human must return to the ground to correct it. The rate of reversal of the recorded calls is the most direct measure of whether the visionary role is enough.

**The coordinator drifts.** If audits of coordinator briefs against the owner's words (R6) find added or dropped intent routinely, then the first stretch of the river, not the source, is steering.

**An independent coder disagrees.** If a coder independent of the system classifies a material share of the owner's instructions as implementation-level, C4's support for the claim weakens.

**A flat plan does as well.** The strongest test is comparative: the same owner directing the same kind of fleet against a flat ticket list, with no hierarchy, no source document and no waves, over a comparable period. If the flat plan reaches the same milestones with no more owner involvement and no more incidents, the hierarchy is ceremony. This study has no such comparison, and it is the first piece of future work.

Beyond falsification, three extensions follow directly. A second portfolio with a different owner tests whether the result depends on this owner's habit of speaking in outcomes. A longer horizon tests the building, not only the planning. A second model family for the agents tests whether the rubric's application depends on one model's judgement.

## 9.6 Conclusion

The owner's instruction asked whether a human can "still participate in the development process as the overarching visionary rather than a boots on the ground developer". This study's answer has three parts.

**The human can stay at the source, and in this case did.** Every instruction the owner gave was about what and why, never about which file or which command. The owner's hands touched the work once, to run commands only the owner was permitted to run. From those instructions, agents planned a 94-repository portfolio as one waterfall of 1,396 ordered leaves, settled cross-repository conflicts from a written vision without asking, wrote and measured a dissertation in the order its own tree set, and found and repaired their own failures through tickets. Brooks argued that the hard part of building software is "the specification, design, and testing of this conceptual construct, not the labor of representing it" (Brooks, 1986). This paradigm hands the labour of representation to agents and asks the human to hold the conceptual construct. On this evidence the division can be made to hold.

**The paradigm, as first practised, did not meet its own bar.** The pre-registered rule says not viable at the first measurement, and that is the primary result. The failures were mundane: documents drifting behind a growing database, a cycle hidden between two levels of links, a git command unsafe for a shared checkout, hooks that blocked documents for code reasons, tools that deleted their own documentation. None of them was a failure of the idea that the human can work at the source. All of them were failures of the practice that is supposed to make that possible, and each is now a requirement on practice in Section 9.3.

**Staying at the source is work, not retirement.** The human in this paradigm does not leave development. The work moves upstream: writing and changing the vision, choosing the order of milestones, buying and signing, and, above all, reading what the river carries back. The study found the human well placed and under-used in exactly that last role. Agent product calls waited unreviewed, owner sign-offs sat at the deepest points of the plan, and the layer that translates the owner's words into briefs went unexamined. Shneiderman's framing of human-centred automation asks for high human control and high automation together rather than a trade between them (Shneiderman, 2020, abstract). This case had high automation. Whether it keeps high control depends less on the plan's structure than on whether the human keeps reading at the source.

The paradigm is therefore best described, on this evidence, as **not viable as first practised, and viable with conditions once its own failures were repaired**. The final word on the secondary verdict waits for the one act the paradigm reserves for the human: the owner's reading and sign-off of this manuscript.

## References cited in this chapter

- Brooks, F. P., Jr. (1986). No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.), *Information Processing 86* (pp. 1069–1076). Elsevier (North-Holland). (Full text; verification recorded in `references/research-notes/05-source.md`.)
- Royce, W. W. (1970). Managing the development of large software systems. *Proceedings, IEEE WESCON*, August 1970, 1–9. (Full text; verification recorded in `references/research-notes/02-background.md`.)
- Shneiderman, B. (2020). *Human-centered artificial intelligence: Reliable, safe & trustworthy* (arXiv:2002.04087). (Abstract only; verification recorded in `references/research-notes/02-background.md`.)
