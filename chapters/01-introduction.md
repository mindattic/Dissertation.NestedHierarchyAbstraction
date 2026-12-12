# Chapter 1: Introduction

## 1.1 The problem

Language-model agents can now read a codebase, file and close tickets, write and review commits and keep documentation current across many repositories at once. A single person can start dozens of them. What that person cannot easily do is keep them on one course. Each agent session begins with no memory of the last, does what its brief says rather than what its author meant, and works in parallel with others that may be changing the same files. In the portfolio studied here, sessions left to themselves opened their own paths: tickets accumulated that no longer described anything wanted, the same failure was filed many times over, products each built their own copy of a concern another product already owned, and specifications described products that the tickets no longer matched (Chapters 7 and 8). The person directing such a fleet is pulled in one of two directions: down to the ground, steering file by file, or away from it, losing the thread as the plans multiply.

The difficulty is old. The waterfall, the work breakdown structure, stepwise refinement, agile epics and stories, hybrid processes and hierarchical planning are all ways of keeping many hands working toward one end (Chapter 2). What is new is the workforce. Methods built for teams of people can rely on continuity, memory and a shared sense of purpose; an agent session retains only what is written down for it. We hypothesise that this difference is what makes those methods insufficient as they stand for a fleet of agents; the present study does not compare NHA with them. The question this dissertation addresses is what must be written down, in what form, and enforced by what tools, for such a fleet to build a large body of software from one person's vision while that person stays at the vision.

## 1.2 The method

The dissertation defines and evaluates a method for that purpose, **Nested Hierarchy Abstraction (NHA)**, summarised in its subtitle, *Vision Down, Build Up*. One human, the **Visionary**, owns a single written vision and the decisions it does not settle. From the vision down, every product is written down whole, as a complete specification mirrored in a hierarchy of epics (outcomes), features (capabilities), stories (behaviours) and tasks (code changes), each level as abstract as it can be and never naming the level below it, every shared concern owned by exactly one product, and the plan reasoned about (its design, its gaps, its completeness) before it is built on. From the leaves up, work units are built simplest first; every existing file is accounted for against the plan, and code that cannot be accounted for is filed as debt; leaves are built in dependency waves by agents bound to explicit scopes; and the joint between the finished parts of each container is built last, as its **membrane**, by an assembly agent that proves the joined flow with a recorded run before the container may close.

The method's central claim concerns the relation between those two directions. NHA is a plan-driven cascade for most of its length: the product is on paper before it is built, and the building follows the paper. It pivots to agile, iterative work at two places only: the joints between parts that neither the plan nor the coding flow had surfaced, which become membranes, and the changes the Visionary introduces during the build, which are placed against the vision, decomposed into the plan's own units and resumed from where the build left off (**change intake**). The method is designed so that neither pivot stops the cascade, because both are expressed in the plan's own terms and scheduled by the same dependency rule as everything else; of the two, only the membrane was measured (Section 4.6). Chapters 3 and 4 define the method; Chapter 5 states the principles its first application forced.

The method has one picture, drawn by the Visionary of the case (Figure 1.1). The finished product is a pyramid, the **Vision Pyramid**, and its parts are smaller pyramids: the Epic stands on features, each feature on stories, each story on tasks. The Visionary conceives the top; agents write it down level by level to the smallest unit of work, a task one agent can complete in one session; and the build runs the other way, so that the cumulative effort of the smallest tasks assembles the features, and the finished features assemble the Epic the Visionary conceived. The same relation holds between every parent and its children, so one set of rules governs every level. Chapter 6 examines that self-similarity: what repeats, where it stops, and what the method gains from it.

![The Vision Pyramid, the Visionary's sketch: one large triangle standing on three middle triangles, each standing on three small triangles.](../figures/vision-pyramid-00.png)

*Figure 1.1. The Vision Pyramid (the Visionary's sketch). Each parent spans its three children; height stands for abstraction, width for scope.*


## 1.3 Research questions

The dissertation asks four questions.

**RQ1 (planning).** Can a multi-product portfolio be written down from one vision as a nested hierarchy that meets checkable abstraction conditions, kept coherent by a fleet of agents, with the Visionary acting only at the source?

**RQ2 (building).** Can that plan then be built from its leaves up, with every file accounted for, the joints between parts built as membranes before their containers close, and the Visionary still acting only at the source?

**RQ3 (repair).** Where the method falls short of its own pre-registered bars, are the failures detectable and repairable through the method's own channel (a ticket worked by an agent), without the Visionary's hands?

**RQ4 (refinement).** What does applying the method force it to learn, and can those lessons be stated as general principles rather than as a list of local fixes?

RQ1 and RQ2 are answered by two pre-registered evaluations, each with criteria and a verdict rule fixed before any result was written (Chapter 7). RQ3 is answered by the repair-and-re-measure provisions of both pre-registrations. RQ4 is answered by the distillation in Chapter 5. The self-similarity of the hierarchy (Chapter 6) is not among the questions: it is an analysis of the method's own definitions, not a measured result.

## 1.4 The case

The method was developed and evaluated on one portfolio of about one hundred repositories of applications, games, game modifications, libraries, tools, hardware guides and manuscripts under one owner, worked almost entirely by language-model agents, with a single ticket database holding about 20,000 tickets (Section 7.2). The owner of the portfolio played the Visionary. A long-running agent session played the orchestrating agent; agent sessions it started played the building and assembly agents; and the measurements were taken by read-only analyst agents working from the ticket store and the version history.

Two evaluations were run. **Part I** (27 to 30 November 2026) tested planning: three passes rebuilt the portfolio's plan, the last of which applied the hierarchy, the single source and the dependency waves to all active repositories, and seven criteria (C1 to C7) measured coverage, abstraction, traversability, the Visionary's place, agent autonomy, safety and the reflexivity of this manuscript's own making. **Part II** (30 November to 1 December 2026) tested building: repositories were taken in order of complexity and combed, membraned, built and recorded, and six criteria with bars (B1 to B6) and one descriptive measure (B7) were taken on the first ten repositories built.

## 1.5 The answer in brief

The answers are stated here exactly as Chapter 8 reports them.

**Part I, planning.** At the first measurement the method was **not viable** under its pre-registered rule: coverage of the plan by its specifications was 93.6 per cent against a bar of 95, because specifications drifted behind a tree that other sessions kept extending; the dependency graph held one cycle that existed only when two levels of links were combined; and two safety incidents were not yet shown to be recovered. That is the primary result for planning. Every defect was then repaired through the method's own channel on the same day, and a second measurement, reported beside the first and never in its place, met six of the seven criteria, giving **viable with conditions**. The seventh, the reflexivity of this manuscript, is complete only with the Visionary's sign-off, which is still open.

**Part II, building.** At the primary measurement (P2) the method was **not viable** under its pre-registered rule. It met its bars for comb completeness (141 of 141 files accounted in all ten repositories), safety (no unrecovered incident in 63 commits) and autonomy (60 of 60 leaves, but by inference only, because the ticket store recorded no closer). It missed three: debt resolved (12 of 15, 80 per cent, against 90), membrane coverage (10 of 11 containers, against 100 per cent) and pyramid order (two containers closed before their membranes, against zero). A re-measure after repair, reported beside the first, repaired membrane coverage (11 of 11) but left debt unchanged and raised the pyramid-order count to four, because filing the missing membranes exposed two early roll-ups the missing membranes had masked. The verdict at the re-measure is still **not viable**.

The data point to three causes. One installer defect, an installer that reported success when it had failed to replace the running tool, left the roll-up guard and the recording of closers uninstalled while the record said they were in force; it has since been fixed and verified. The build-up's own log, written by the system measured, missed both membrane-coverage gaps, which only the independent measurement found. The three open debts wait on decisions that belong to the Visionary. Two questions of reading were delegated by the Visionary to the orchestrating agent and decided before the re-measure: the pyramid-order bar stays strict, so the early roll-ups remain misses and this sample can never meet it; and membrane coverage is read as it was at the pilot.

**What was met.** The unmet bars stand as reported, and neither verdict is revised here. Beside them, the evaluation records what was met: the comb accounted for every file in every repository of the sample; no safety incident was left unrecovered in Part II, nor in Part I once its repair was made; defects were found by reading code and by recorded joined runs that builds and tests had missed; and every repair the measurements called for went through the method's own channel, a ticket worked by an agent. Of these, autonomy rests on inference, and all of Part II rests on the ten simplest repositories (Section 1.7).

## 1.6 Contributions

The dissertation makes seven contributions.

1. **A definition of NHA as a method** (Chapters 3 and 4): its roles, artefacts, hierarchy conditions, plan passes and building procedure, stated independently of any particular ticket system or agent platform, so that it can be applied and tested elsewhere.

2. **A hybrid with a structural rule for where agility belongs** (Section 4.5): a plan-driven cascade with iterative work confined to two pivots, the membrane, which handles the joints the build surfaces, and change intake, which handles the changes the Visionary introduces, both scheduled by the plan's own dependency rule. The hybrid literature reports that practitioners commonly combine plan-driven and agile practice (Section 2.4.1); this dissertation proposes where in a plan the agile part goes. Only the membrane pivot was measured.

3. **Eight principles** (Chapter 5), distilled from 104 refinements recorded during the build-up, each with the failure it is meant to prevent and evidence from the case; they are drawn from one case and are untested beyond it: claims are not evidence; the joint is a first-class unit of work; proof is a recorded run of the behaviour claimed; scope binds agents, not priority; a fix counts only once installed and observed; the machine is part of the build; every concern has one owner, and work moves to it; and what only the Visionary can decide is routed, never guessed or forced.

4. **Two pre-registered evaluations on a real portfolio** (Chapters 7 and 8), with their unfavourable verdicts reported first and their causes traced in the data.

5. **Instruments** for the method's checks (a dependency-wave generator, a hierarchy lint, a code ledger, a membrane finder, a plan check and a roll-up guard), described in general terms in Chapter 4 and as implemented in Chapter 7.

6. **A methodological observation about self-measuring systems** (Sections 8.2 and 10.2): in this case, the record written by the system under study reported the failures it noticed and missed both membrane-coverage gaps, which only the independent measurement found; and repairing one criterion exposed misses in another that the first had masked. That the same holds for self-measuring systems generally is a hypothesis the present data do not test.

7. **The self-similarity of the hierarchy** (Chapter 6): an account of what repeats at every level of the Vision Pyramid (the structure, the contract between a parent and its children, and the process that plans each level down and builds it up), where the repetition stops (the task below, the vision above, the joint each level adds), why "fractal" fits only as an analogy, and the rules the method draws from it: recursive decomposition, one ticket schema for every level, and roll-up as a sum over children.

## 1.7 Limits, briefly

Chapter 10 sets out the threats to validity in full. Five shape how everything else should be read. This is one case: one Visionary, one portfolio, one family of models, over days. The orchestrating agent that ran the work is part of the system measured. Every agent and the Visionary shared one login, so the record cannot by itself separate an agent's action from the Visionary's, which is why autonomy is inferred. Accounting for files relies on version history and ticket references as well as on reading. And Part II's sample is the ten simplest repositories; the four largest products, pinned to the end of the build order, have not been reached. Both evaluations ran on one machine; running the method across many machines is outside this dissertation.

## 1.8 Structure of the dissertation

Chapter 2 reviews the work NHA inherits from: the waterfall and the work breakdown structure, stepwise refinement and levels of abstraction, agile and hybrid processes, hierarchical planning, language-model agents, the human's place in automated work and Conway's law. Chapters 3 and 4 define the method, planning down and building up. Chapter 5 states its principles. Chapter 6 examines the self-similarity of the hierarchy, the property the Vision Pyramid draws. Chapter 7 describes the case and the two pre-registered evaluation designs. Chapter 8 reports the results of both. Chapter 9 discusses what they show about the method's central claim, and Chapter 10 sets out the threats to validity. Chapter 11 concludes and states the remaining work. Appendix A is the source verification ledger; Appendix B holds the Part I measurement data; Appendix C summarises the Part II data and maps every refinement to the principle that absorbs it. The raw build-up log and the Part II measurement reports are supplementary data, cited by entry.
