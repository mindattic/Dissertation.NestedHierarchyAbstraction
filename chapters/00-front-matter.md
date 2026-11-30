# Abstract

Language-model agents can now write, review and ship software across many repositories at once. The person who directs them risks being pulled back to the ground, steering file by file, or losing the thread entirely as plans multiply and drift. This dissertation states and tests a development paradigm meant to keep one human at the source: the owner writes the vision, the specifications, the milestone order and the sign-offs, and agents do everything below. The paradigm has three parts. *Nested-hierarchy abstraction* plans every product as epics (outcomes), features (capabilities), stories (behaviours) and tasks (code), each level as abstract as it can be and never naming the level below. *Reverse traversal* builds bottom-up in parallel waves computed from one dependency graph across every repository. *Source to sea* derives every repository's plan from a single written vision with one owner per concern. Seven criteria and a verdict rule were committed before any results were written. The test is a single-case study of the MindAttic portfolio (more than 90 active repositories and about 20,000 tickets) over 27 to 30 November 2026, across three re-plans by agent fleets, with an embedded reflexive case: this manuscript, planned as a tree of its own and written chapter by chapter by agents in wave order. **Primary verdict: not viable.** At the first measurement, coverage of the plan by its specifications (93.6 per cent against 95), the acyclicity of the dependency graph (one cycle) and safety (two incidents not yet recovered) fell short. **Secondary verdict: viable with conditions, pending the owner's sign-off.** Every defect was then repaired through the paradigm's own channel on the same day, and a second measurement, reported beside the first and never in its place, met six of the seven criteria; the seventh, the manuscript's own reflexivity, completes only with the owner's sign-off. The paradigm, as first practised, did not meet its own bar; its failures were detectable and repairable from within it. The study is one case, measured by the system it describes, over days rather than the life of the products, and it says so.

**Keywords:** large language models; LLM agents; multi-agent software development; software planning; work breakdown structure; hierarchical decomposition; stepwise refinement; abstraction; dependency graphs; topological scheduling; human-in-the-loop; human-AI collaboration; Conway's law; pre-registration; case study

# Statement on Authorship and Method

This dissertation was written by large language-model agents under the direction of the owner of the MindAttic portfolio, by the method it describes. The owner supplied the question and the vision in one instruction (quoted in Chapter 8, Section 8.2) and holds the final sign-off (ticket DNHA-T29). A coordinating agent wrote the specification, the pre-registered criteria (`docs/PREREGISTRATION.md`), the writing brief and the briefs for each story. Each chapter was then written by a separate agent session as one story ticket, claimed only after the stories it depends on had closed. Chapter 8 records who did what, when, and what the record cannot show, including that every agent worked under the same login and git identity.

The verification rule is that no source is cited as checked unless it was. Every cited work is recorded in the verification ledger (Appendix: Source Verification Ledger) at the level at which it was read: full text, abstract or publisher page, or record located. Claims rest only on what was read at that level, and quotations appear only where the exact text was seen. The ledger pass found six misstatements in the draft chapters; all six were corrected before export and are listed in the ledger's Section Z.

Every number about the portfolio names its source in the ticket database, the git history or the workspace documents, and the raw data are kept in Appendix: Data and in `docs/measures/`.

# Abbreviations

| Abbreviation | Meaning |
|---|---|
| C1–C7 | The seven pre-registered criteria (Chapter 6) |
| DAG | Directed acyclic graph |
| HTN | Hierarchical task network |
| INVEST | Independent, Negotiable, Valuable, Estimable, Small, Testable (story criteria) |
| LLM | Large language model |
| MS-n | A milestone in the ticket database |
| PERT | Program evaluation and review technique |
| SPEC | A repository's `docs/SPEC.md`, the whole product on paper |
| WBS | Work breakdown structure |
