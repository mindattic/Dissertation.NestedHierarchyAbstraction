# Abstract

Language-model agents can carry out well-specified software work, but a person directing many of them across many products risks either steering file by file or losing the thread. This dissertation defines Nested Hierarchy Abstraction (NHA), a method in which one human, the Visionary, owns a single written vision; agents write every product down whole as a hierarchy of maximally abstract outcomes, capabilities, behaviours and code changes; and the product is built from the leaves up, with every existing file accounted for against the plan. Its thesis is a hybrid: most of the work runs as a plan-driven cascade, pivoting to iterative work only at the joints between finished parts, built and proven last as *membranes*, and at changes the Visionary introduces. From 104 refinements recorded while building, eight principles are distilled, among them that claims are not evidence, that the joint is a first-class unit of work, and that a fix counts only once installed and observed. Two pre-registered evaluations on one portfolio of about one hundred repositories are reported as measured. Planning was **not viable** at its primary measurement (coverage 93.6 per cent against 95, one dependency cycle, two incidents unrecovered) and viable with conditions after repair through the method's own channel, pending the Visionary's sign-off. Building was **not viable** at its primary measurement of ten repositories: comb completeness (141 of 141 files), safety and inferred autonomy met their bars, while debt resolution (80 per cent against 90), membrane coverage (10 of 11) and pyramid order (two early closes against none) missed. A re-measure repaired coverage but found four early closes and remains not viable. An installer defect, since fixed, explains part of the shortfall. The dissertation then extends the method from the code to the hardware: the capacity that builds a portfolio is itself a nested hierarchy (a mesh of machines, each hosting agent sessions under model accounts, each running agents) that mirrors the plan level for level, hangs from the same single source, and meets it at the leaf, where a task is whatever one agent can hold. Decomposing work to that smallest unit is what lets any idle agent on any machine take any ready task, and the method's planning conditions are what make software tasks independent enough for the established mechanisms of leases, fencing tokens and a single serialised writer to suffice. A mesh of the portfolio owner's own computers is described against those standards as a design under construction, with no measured result claimed. The study is one case, measured by the system it describes.

**Keywords:** large language models; LLM agents; multi-agent software development; software process; plan-driven development; agile development; hybrid development approaches; distributed computing; work breakdown structure; stepwise refinement; abstraction; technical debt; dependency graphs; human-in-the-loop; pre-registration; case study; design science

# Statement on Authorship and Method

This dissertation was written by language-model agents under the direction of the owner of the MindAttic portfolio, who played the Visionary in the case it reports, by the method it describes. The owner supplied the question and the vision, asked for the revision that gave the manuscript its present form (ticket DNHA-T46), and holds the final sign-off (ticket DNHA-T29). An orchestrating agent wrote the specifications, the two pre-registrations (`docs/PREREGISTRATION.md`, `docs/PREREGISTRATION-PART2.md`) and the briefs; separate agent sessions wrote the chapters and took the measurements; and the measurements of Part II were taken by a read-only analyst agent working from the ticket store and the version history rather than from the orchestrating agent's record. Section 10.1 records what the record cannot show, including that every agent and the owner worked under one login and one version-control identity.

No source is cited as checked unless it was. Every cited work is recorded in the verification ledger (Appendix A) at the level at which it was read: full text, abstract or publisher page, or record located. Claims rest only on what was read at that level, and quotations appear only where the exact text was seen.

Every number about the case names its source. Part I's measures are in Appendix B and `docs/measures/`; Part II's are in the measurement reports cited below and summarised in Appendix C. The raw build-up log is kept unedited as supplementary data and is cited by entry.

# Supplementary Data

| Label | Content | Location in the repository |
|---|---|---|
| S1 | The Part II build-up log, entries L1 to L50, with refinements R1 to R104, written as the work happened and never edited except to add entries | `docs/PART2_LOG.md` |
| S2 | Part II measurement P1, the pilot | `docs/measures/part2/P1.md` |
| S3 | Part II measurement P2, the first ten repositories, with its re-measure | `docs/measures/part2/P2.md` |
| S4 | Part I measurement outputs (coverage, lint, waterfall, coding, jobs, incidents) | `docs/measures/`, `docs/measures/m2/` |
| S5 | The per-repository build-up results record and the build order | workspace `docs/buildup/RESULTS.md`, `docs/buildup/BUILD_ORDER.md` |
| S6 | The mesh design record, with its decisions, rejected alternatives and "Built so far" | MindAttic.Orchestrator `docs/MESH_ARCHITECTURE.md` |
| S7 | The work-unit rule (only leaves are worked; a task fits a token budget) and the run costs that motivated it | MindAttic.Orchestrator `docs/WORK_UNITS.md` |
| S8 | The mesh build status and definition of done, 2 December 2026 | workspace `docs/plans/mesh-build-status.md` |

Citations of the form "(S1, L36)" refer to entry L36 of the build-up log; "(S3, B4)" refers to criterion B4 of the P2 report; "(S6, section f)" refers to section f of the mesh design record.

# Abbreviations and Terms

| Term | Meaning |
|---|---|
| NHA | Nested Hierarchy Abstraction, the method this dissertation defines |
| Visionary | The one human role: owns the vision and the decisions it does not settle (Section 3.2) |
| Orchestrating agent | The agent session that holds the plan between sessions and translates the vision into it |
| Building agent, assembly agent | Agents bound to an explicit scope that build leaves, and that build a container's membrane |
| Membrane | The story, one per container of two or more parts, that joins the parts and proves the joined flow (Section 4.4) |
| Comb, ledger | The step that accounts for every source file against the plan, and its record (Section 4.3) |
| Change intake | Stop, decompose, resume: the handling of a change the Visionary introduces mid-build (Section 4.6) |
| Wave | A layer of the dependency graph; every leaf in one wave can be built in parallel (Section 4.1) |
| C1–C7 | The seven pre-registered criteria of Part I (planning) |
| B1–B7 | The seven pre-registered criteria of Part II (building) |
| M1, M2 | Part I's first and second measurements |
| P1, P2 | Part II's pilot and primary measurements |
| R1–R104 | The numbered refinements of the build-up (S1) |
| Mesh, node, session, agent | The levels of the capacity hierarchy: all the machines, one machine, one agent host under one model account, one sub-agent holding one task (Section 6.2) |
| Placement | The record of which agent holds which task (Section 6.2) |
| Lease, fencing token | A time-limited claim, and the number that rises with each grant so that a stale holder's write is refused (Section 6.5.2) |
| DAG | Directed acyclic graph |
| HTN | Hierarchical task network |
| INVEST | Independent, Negotiable, Valuable, Estimable, Small, Testable (story criteria) |
| SPEC | A product's complete specification |
| WBS | Work breakdown structure |
