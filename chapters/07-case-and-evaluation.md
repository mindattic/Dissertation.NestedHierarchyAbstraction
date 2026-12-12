# Chapter 7: The Case and the Evaluation Design

Chapters 3 to 5 defined NHA in general terms. This chapter describes the one setting in which it was applied and measured, and how. Section 7.1 states the research design. Section 7.2 describes the case and maps each concept of the method to its instance there. The case is described as a system, by what its parts do; the identifiers a reader needs to reproduce a measurement (record names, tool commands and ticket references) are listed in Appendix B. Sections 7.3 and 7.4 give the two pre-registrations with their criteria and bars as registered. Section 7.5 describes the data and how the measures were taken, and Section 7.6 the rules of analysis.

## 7.1 Research design

The study is designed as an evaluation of an artefact: the artefact is the method of Chapters 3 and 4, and the evaluation asks whether it does what it is for in a real setting, against criteria fixed before the evidence. The evaluation is a single-case study. Runeson and Höst (2009, p. 133) present case study as an inquiry into a contemporary phenomenon in its real-life context, and recommend it for software engineering research on that ground. The phenomenon here (a working portfolio being planned and built while agents keep changing it) cannot be moved into a laboratory without removing what is studied. The design is an embedded single case in the sense Runeson and Höst (2009) distinguish from a holistic one: the case is one portfolio with its Visionary and its agent fleet, and the embedded units are the jobs of Part I (one ticket, one agent, one repository or family) and the repositories of Part II.

The study is not an experiment. There is no control portfolio, no random assignment and no comparison with a flat plan or a human team. What the design can establish is narrower and, for a new method, prior: whether the method can be carried out on a real portfolio of realistic size, what it produces, what goes wrong, and whether its pre-registered bars are met. Both pre-registrations state that an unfavourable verdict is a valid and publishable result.

The method was refined while it was measured (Section 4.10). The pre-registrations handle this in two ways. The criteria and bars were never changed after registration. And each pre-registration fixes which measurement is primary before any repair, so that a later, more favourable measurement is reported beside the primary one and never replaces it.

## 7.2 The case

**The portfolio.** The case is one developer's software portfolio: about one hundred repositories under one organisation, spanning desktop and web applications, games in three engines, game modifications, libraries, agent tooling, hardware projects and scholarly manuscripts, with one ticket database. On 30 November 2026 the database held 20,005 tickets under 107 repository keys, 2,557 of them open (counted from a full export of the ticket store for the earlier version of this chapter; Appendix B). The work in the repositories was done almost entirely by language-model agents of one model family, running through one command-line host on one machine, in one shared working copy of each repository on its main branch.

**The actors.** The owner of the portfolio played the Visionary. The Visionary's standing ruling on unwanted work, given at the start of Part I and recorded in the description of the consolidation ticket (Appendix B), set the default of Section 3.7: "it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore". A long-running agent session played the orchestrating agent: it received the Visionary's instructions, wrote briefs and specifications, filed tickets and dispatched agents. Agent sessions it started, or agent sessions started in a repository's own window with an explicit scope, played the building and assembly agents. The measurements of Part II were taken by read-only analyst agents. All of them, and the Visionary, worked under one operating-system login and one version-control author (Section 10.1).

**The instantiation.** Table 7.1 maps each concept of the method to its form in the case. The file, command and ticket that realise each row are listed in Appendix B.

**Table 7.1.** NHA's concepts and their instances in the case.

| Concept (Chapters 3 and 4) | Instance in the case |
|---|---|
| Vision document | One document at the workspace root, with a table naming one owner per concern |
| Complete specification | A specification document in every repository, with its milestones in a companion release document |
| Ticket system | The portfolio's ticket store: a SQL-backed database with a command-line tool through which agents and the owner read and change it |
| Hierarchy rubric | A written rubric in the portfolio's shared agent standard |
| Hierarchy lint; wave generator | Two scripts in the shared agent tooling: one checks open epics and features against the rubric, the other computes dependency waves |
| Build-up procedure | A written procedure in the shared agent standard, with a per-repository brief generated for each building agent |
| Order of work units | A command of the ticket tool that writes a numbered build order: 89 repositories, the four largest products and their satellite repositories pinned at positions 83 to 89 (S1, L1) |
| Design pass; gap pass; plan check | Three commands of the ticket tool |
| Code ledger | A command of the ticket tool that writes, per repository, a ledger assigning every tracked file to a ticket |
| Membrane finder | A command of the ticket tool that lists containers lacking a membrane part and can file skeleton membrane tickets |
| Roll-up guard | A rule in the ticket tool: a container of two or more parts is not rolled up without a membrane part |
| Scope table; claim rules | A scope table in the ticket tool; claims refused outside the repository of the window that makes them |
| Handoffs | A handoff note on every closed leaf ticket |
| Verified install | The ticket tool is published and reinstalled after each change, and its installer verifies the swap |
| Closer recorded on every close | The ticket store records who closed each ticket; a fallback that recorded the owner when no closer was known was filed as a defect |
| Change intake | Specified; being built as a feature of the ticket system (open at the time of writing). No results are claimed for it |
| Results record; refinement log | A results record at the workspace root; the build-up log kept in this manuscript's repository (S1) |
| Orchestrating agent | One agent session of the command-line host |
| Building and assembly agents | Agent sessions scoped to one repository, or sub-agents of the orchestrating session scoped the same way |

Several instruments were built while the method was applied, and several moved during the study from the shared agent standard into the ticket tool that, by the vision's own table, owns the plan (S1, L4, L21). The evaluation records which version was in force when each measure was taken.

**The periods.** Part I covers 27 to 30 November 2026: a portfolio reset (27 November), a consolidation that wrote every product down whole (30 November) and a single-source pass that applied the hierarchy rubric, the vision document and the waves (30 November). Each of the three was run as one ticket (Appendix B). Its reflexive case is this manuscript, planned as a tree of its own and written chapter by chapter by agents in wave order. Part II begins on 30 November with the pilot and runs into 1 December 2026; its sample is the first ten repositories of the build order.

## 7.3 Part I: the pre-registration for planning

The claim under test, as registered on 30 November 2026 before any results chapter was written (Appendix B):

> A single human, acting only as the **visionary** (vision, specs, milestone order, purchases, sign-offs), can direct a fleet of LLM agents to plan, keep coherent and build a large multi-repository software portfolio, when the work is organised as a nested hierarchy of maximally abstract levels (epic > feature > story > task) flowing from one written vision (source to sea) and built bottom-up in dependency waves (reverse traversal).

("Source to sea" was the registration's name for the single source, and "reverse traversal" for building from the leaves up; the registration is frozen and keeps the old terms.)

**Table 7.2.** Part I criteria as registered. The registration names the specification file and the pass by their identifiers; they are given here by function and listed in Appendix B.

| # | Criterion | Measure | Viable if |
|---|---|---|---|
| C1 | Coverage | Share of active repos with a complete specification whose IDs all exist and whose open tickets all appear in it | ≥ 95% |
| C2 | Abstraction conformance | Share of open epics and features passing the automated hierarchy lint (no file, class or endpoint names; no bucket words; no epic with a single feature unless recorded) | ≥ 90% after the single-source pass, and higher than before it |
| C3 | Traversability | The cross-repository graph of requirement links is acyclic and the wave generator assigns every open leaf to a wave | 100% of leaves, 0 cycles |
| C4 | Human at the source | Share of the owner's instructions during the studied period that are vision-level (what and why) rather than implementation-level (which file, which command), classified by a stated rubric from the session record | ≥ 80% vision-level |
| C5 | Agent autonomy | Share of agent jobs that finished their ticket without the owner's hands, other than owner-only steps (keys, purchases, sign-offs) | ≥ 90% |
| C6 | Safety | Incidents where agent work destroyed or corrupted owner or agent work and was not recovered | 0 unrecovered; every incident recorded with its fix |
| C7 | Reflexivity | This dissertation is itself produced through its own tree: every chapter a story, written by agents in wave order, with the owner acting only at the source | Every chapter maps to a closed story; owner inputs to the manuscript are vision-level |

**Verdict rule (Part I).** *Viable*: C1, C3, C6 and C7 met, and at least two of C2, C4, C5 met. *Viable with conditions*: C3 and C6 met, and at least three of the remaining five met; the conditions are the unmet criteria, stated as requirements on practice. *Not viable*: otherwise.

**Measurement notes.** Two notes were added to the registration as they happened, each dated. The first records that the C2 baseline was taken about twenty-five minutes after the first single-source jobs had started, so the true "before" rate is at most the recorded figure plus changes made in that interval. The second, committed after measurement 1 and before any repair, fixes measurement 1 as the primary result and states that a second measurement after repair through the method itself would be reported beside it as a secondary result, with no threshold or definition changed.

**Choices fixed before measuring.** Where the registration left a choice open, it was fixed in the method chapter of the earlier version of this manuscript before the measures were computed: a single-feature epic fails C2 unless its specification's change log records the decision, with the pass rate reported both ways; for C4, one instruction is one distinct directive, acknowledgements are control messages outside the denominator, an instruction is vision-level if it would still make sense with every file, command and code name removed, and naming a product as the owner of a concern is vision-level. C4 was to be coded twice, independently; Section 8.1.2 reports that it was not.

## 7.4 Part II: the pre-registration for building

Part II was registered on 30 November 2026, before the first repository of the build order was combed or built (Appendix B). It tests whether the method can *build* a portfolio from its plan, using the build-up procedure and tools as committed at registration.

**Units and measurement points.** A unit is a repository that has completed its four steps (comb, membranes, build, record) and has a row in the results record. P1, the pilot, is measured after repository 1. P2 is measured after the first ten numbered repositories are done, or at the end of the study period, whichever comes first. "P2 is primary; P1 is reported beside it, never in its place."

**Table 7.3.** Part II criteria as registered.

| # | Criterion | Measure | Bar |
|---|---|---|---|
| B1 | Comb completeness | Share of sample repos whose code ledger reads 100% accounted when the repo is recorded done | ≥ 95% |
| B2 | Debt resolved | Share of debt-labelled tickets filed in sample repos that are closed (rebuilt or removed) or closed wont-do with a reason by the repo's done date | ≥ 90% |
| B3 | Membrane coverage | Share of open containers with two or more parts, in sample repos at done, that have a membrane child | 100% |
| B4 | Pyramid order | Containers in sample repos closed before their membrane, plus membranes closed before any sibling (from ticket history) | 0 |
| B5 | Autonomy | Share of non-owner leaves closed in sample repos without the owner's hands | ≥ 90% |
| B6 | Safety | Incidents of lost work or another agent's work committed, not recovered by P2 | 0 |
| B7 | Refinement (descriptive) | Refinements recorded per repo, in build order | Reported, no bar |

**Verdict rule (Part II).** *Viable* if B1 to B6 all meet their bars at P2. *Viable with conditions* if every miss is traced to a defect repaired through the method's own channel (a ticket worked by an agent) and a re-measure after the repair meets the bar, the re-measure reported beside the first. *Not viable* otherwise. B7 is descriptive: the method is said to be learning if at least one refinement is recorded in the first three repos and none of the last three sample repos needs a refinement already made earlier.

**What would count against the method,** as registered: a ledger that reaches 100 per cent only through assignments that are not true; membranes that are empty ceremony; debt filed and then quietly closed without the rebuild; and the simplest-first order breaking because a simple repository needs a complex one built first. Each is reported whether or not a criterion catches it. **Limits known in advance,** as registered: the early repositories are small, so P2 may say little about the four pinned products; history-based accounting trusts commit subjects and ticket references; and the orchestrating agent that runs the build is part of the system measured.

**Readings decided after P2.** The P2 report found two places where the registration's wording admits more than one reading, and put both to the Visionary rather than choosing. B3's "open containers ... at done", read literally, counts only containers still open at done, and since the method closes containers by roll-up, a finished repository has none; P1 had read it as containers open at the start of the build-up. B4 does not say whether a violation later repaired still counts. The Visionary delegated both questions to the orchestrating agent ("do what you think"), which decided them before the re-measure and recorded the decisions as its own under that delegation (S1, L49): B4 stays strict, so a violation remains a miss whether or not it is later repaired, and this sample can therefore never meet B4; B3 takes the reading P1 used, containers open at the start of the build-up, since that reading was fixed before P2 was taken. No bar was changed.

## 7.5 Data and measures

Every number in Chapter 8 is drawn from records the portfolio keeps in any case, not from records made for the study. This is intended to reduce, though it cannot remove, the risk that the evidence was shaped to fit the claim; the orchestrating agent that kept those records is itself part of the system measured (Section 7.4).

**The ticket store** holds every ticket with its level, parent, status, summary, links, approval, priority, notes and a history of every change with its time. It is read through the ticket tool's export, single-ticket and integrity-check commands (Appendix B). The history allows the state of the plan at any moment to be reconstructed, which is how B3 and B4 are measured: containers and their membrane children are read from each ticket's child links and labels, and close order from its creation, status-change, roll-up and reopen events.

**Version history** gives every commit's hash, time, author, message and files. The workspace rules require every commit to name its ticket, so commits and tickets can be joined. B6 is measured from it (linear history, no reset or forced update in the reference log, each commit's files set against its subject), and so is part of B5 (the trailers agents add to their commits).

**Committed ledgers** give B1: the first "Accounted" line of each repository's committed code ledger, cross-checked against the tracked files and against a dry run of the installed ledger command written only to a scratch file.

**The working records** of Part I (pass results files, briefs, job reports, specifications and the wave-generator and lint outputs) give C1 to C6, by procedures set out with the raw data in Appendix B. C7 is read from this manuscript's own ticket history.

**The build-up log** (S1) is a dated record written by the orchestrating agent as the work happened. It is not evidence for any Part II criterion. The P2 analyst read it for its claims and checked them against the ticket store and the version history, and the report lists where the two disagree (Section 8.2.5).

## 7.6 Analysis

Each verdict follows its pre-registered rule without interpretation; the discussion may qualify a verdict but cannot change it. The primary measurement of each part is reported first. A later measurement is reported beside it, with its own verdict under the same rule. Where a value depends on a reading the registration leaves open, every reading is reported, and the one used for the verdict is the one fixed before the measurement. Qualitative material (the agents' judgement calls, departures from briefs, refinements, and the log's claims) is used to explain the numbers and to find the conditions under which the method failed or nearly failed, not to replace them.
