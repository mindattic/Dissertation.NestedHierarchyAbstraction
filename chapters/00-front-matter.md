# Abstract

Language-model agents can carry out well-specified software work, but a person directing many of them across many products risks either steering file by file or losing the thread. This dissertation defines Nested Hierarchy Abstraction (NHA), a method in which one human, the Visionary, owns a single written vision; agents write every product down whole as a hierarchy of maximally abstract outcomes, capabilities, behaviours and code changes; and the product is built from the leaves up, with every existing file accounted for against the plan. Its thesis is a hybrid: most of the work runs as a plan-driven cascade, pivoting to iterative work only at the joints between finished parts, built and proven last as *membranes*, and at changes the Visionary introduces. From 104 refinements recorded while building, eight principles are distilled, among them that claims are not evidence, that the joint is a first-class unit of work, and that a fix counts only once installed and observed. Two pre-registered evaluations on one portfolio of about one hundred repositories are reported as measured. Planning was **not viable** at its primary measurement (coverage 93.6 per cent against 95, one dependency cycle, two incidents unrecovered) and viable with conditions after repair through the method's own channel, pending the Visionary's sign-off. Building was **not viable** at its primary measurement of ten repositories: comb completeness (141 of 141 files), safety and inferred autonomy met their bars, while debt resolution (80 per cent against 90), membrane coverage (10 of 11) and pyramid order (two early closes against none) missed. A re-measure repaired coverage but found four early closes and remains not viable. A defect in the tool that installed the plan, since fixed, is offered as a post-hoc and partial explanation of the shortfall; it does not change the verdict. The dissertation then examines the shape of the hierarchy itself. Drawn as the Visionary drew it, the finished product is a Vision Pyramid whose parts are smaller pyramids: the structure, the contract between a parent and its children, and the process that plans each level down and builds it up are the same at every level, bounded below by the smallest unit of work, one task sized to one agent session, and above by one vision held by one Visionary. The dissertation argues that this bounded self-similarity is what lets one decomposition rule, one ticket schema and one recursive roll-up govern a whole portfolio; in the case it held at the levels measured, and whether it holds elsewhere is stated as a hypothesis. The study is one case, measured by the system it describes.

**Keywords:** large language models; LLM agents; multi-agent software development; software process; plan-driven development; agile development; hybrid development approaches; work breakdown structure; hierarchical decomposition; self-similarity; stepwise refinement; abstraction; technical debt; dependency graphs; human-in-the-loop; pre-registration; case study; design science

# Statement on Authorship and Method

This dissertation was written by language-model agents under the direction of the owner of the software portfolio it studies, who played the Visionary in the case it reports, by the method it describes. The owner supplied the question and the vision, asked for the revision that gave the manuscript its present form, and holds the final sign-off. An orchestrating agent wrote the specifications, the two pre-registrations and the agents' briefs; separate agent sessions wrote the chapters and took the measurements; and the measurements of Part II were taken by a read-only analyst agent working from the portfolio's ticket store and version history rather than from the orchestrating agent's own record. A later editorial pass, also carried out by agents, brought the text to a single academic register, completed the citations and moved every record identifier into Appendix B. Section 10.1 records what the record cannot show, including that every agent and the owner worked under one login and one version-control identity.

No source is cited as checked unless it was. Every cited work is recorded in the verification ledger (Appendix A) at the level at which it was read: full text, abstract or publisher page, or record located. Claims rest only on what was read at that level, and quotations appear only where the exact text was seen.

Every number about the case names its source. Part I's measures are in Appendix B and Part II's are summarised in Appendix C. The supplementary data sets S1 to S6, among them the build-up log kept unedited and cited by entry, are described in Appendix B, Section B.10, which also lists every record identifier, file and revision needed to reproduce a measurement. Citations of the form "(S1, L36)" refer to entry L36 of the build-up log; "(S3, B4)" refers to criterion B4 of the primary Part II measurement.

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
| Vision Pyramid | The finished product drawn as the Visionary conceives it: a whole built from parts that are themselves wholes built from parts, down to the smallest unit of work (Figure 1.1, Chapter 6) |
| Self-similarity | The repetition of one structure, one parent-child contract and one process at every level of the hierarchy, bounded by the task below and the vision above (Section 6.2) |
| C1–C7 | The seven pre-registered criteria of Part I (planning) |
| B1–B7 | The seven pre-registered criteria of Part II (building) |
| M1, M2 | Part I's first and second measurements |
| P1, P2 | Part II's pilot and primary measurements |
| R1–R104 | The numbered refinements of the build-up (S1) |
| DAG | Directed acyclic graph |
| HTN | Hierarchical task network |
| INVEST | Independent, Negotiable, Valuable, Estimable, Small, Testable (story criteria) |
| SPEC | A product's complete specification |
| WBS | Work breakdown structure |
