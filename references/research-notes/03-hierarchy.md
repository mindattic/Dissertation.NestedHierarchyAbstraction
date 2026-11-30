# Research notes: Chapter 3, The Nested Hierarchy (DNHA-T18)

Research pass 2026-11-30. Every work cited in chapter 3, what was opened, what is relied on, and the verification level.

## Dijkstra (1968)
- **Reference:** Dijkstra, E. W. (1968). The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346.
- **Locator:** EWD 196 transcription, E. W. Dijkstra Archive, https://www.cs.utexas.edu/~EWD/transcriptions/EWD01xx/EWD196.html (states it was published in CACM 11(5) 341–346 and reproduced by permission).
- **Opened:** the whole transcription.
- **Relied on:** the level structure (levels 0–5) and the repeated formulation that each level makes something "lose its identity": "Our first abstraction has been achieved, above level 0 the number of processors actually shared is no longer relevant"; "the actual processors having lost their identity, having disappeared from the picture". Bottom-up testing: "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested." The tester who "forgot its existence" (the clock interrupt) and the explosion of "relevant states" without levels. First major mistake: attention for too long to "a perfect installation", late to "the 'pathology'".
- **Note:** page numbers not cited because the transcription has none; quotations checked verbatim against it.
- **Level:** Full text read.

## Wirth (1971)
- **Reference:** Wirth, N. (1971). Program development by stepwise refinement. *Communications of the ACM, 14*(4), 221–227.
- **Locator:** author's copy, https://people.inf.ethz.ch/wirth/Articles/StepwiseRefinement.pdf (scan of the CACM pages).
- **Opened:** all seven pages.
- **Relied on:** p. 221: refinement "should be the principle to decompose decisions as much as possible, to untangle aspects which are only seemingly interdependent, and to defer those decisions which concern details of representation as long as possible"; "The possible solutions to a given problem emerge as the leaves of a tree, each node representing a point of deliberation and decision. Subtrees may be considered as families of solutions". p. 226 (Conclusions 1 and 4): "Program construction consists of a sequence of refinement steps. In each step a given task is broken up into a number of subtasks"; "Each refinement implies a number of design decisions based upon a set of design criteria." p. 227: students "must be taught to revoke earlier decisions, and to back up, if necessary even to the top."
- **Level:** Full text read.

## Parnas (1972)
- **Reference:** Parnas, D. L. (1972). On the criteria to be used in decomposing systems into modules. *Communications of the ACM, 15*(12), 1053–1058.
- **Locator:** https://www.win.tue.nl/~wstomv/edu/2ip30/references/criteria_for_modularization.pdf (scan of the CACM pages).
- **Opened:** all six pages.
- **Relied on:** p. 1054: "module" considered "a responsibility assignment rather than a subprogram". p. 1055: under decomposition 1 a change of storage "would result in changes in every module"; under decomposition 2 it is confined to one module. p. 1056: "Every module in the second decomposition is characterized by its knowledge of a design decision which it hides from all others." p. 1057: hierarchical structure exists "if a certain relation may be defined between the modules or programs and that relation is a partial ordering. The relation we are concerned with is 'uses' or 'depends upon'"; the benefits that parts "are benefited (simplified) because they use the services of lower levels" and that one can "'prune' off the upper levels of the tree and start a new tree on the old trunk". p. 1058: "hierarchical structure and 'clean' decomposition are two desirable but independent properties of a system structure."
- **Level:** Full text read.

## Erol, Hendler & Nau (1994)
- **Reference:** Erol, K., Hendler, J., & Nau, D. S. (1994). HTN planning: Complexity and expressivity. In *Proceedings of the Twelfth National Conference on Artificial Intelligence (AAAI-94)* (pp. 1123–1128). AAAI Press.
- **Locator:** https://www.cs.umd.edu/~nau/papers/erol1994htn.pdf (AAAI-94 proceedings pages 1123–1128).
- **Opened:** all six pages.
- **Relied on:** p. 1124–1125: task networks, primitive and compound tasks, methods as pairs (task, task network), planning by repeated reduction. p. 1126: rule R2, "if d' is a reduction of d, then any plan that achieves d' also achieves d"; the k-level-mapping under which "tasks can be expanded into only lower level tasks, establishing an acyclic hierarchy" and planning becomes decidable (Theorem 2). p. 1128 (Conclusion): "handling interactions among non-primitive tasks is the most difficult part of HTN planning. In particular, if subtasks in the expansions for different tasks can be interleaved, then planning is undecidable, even if no variables are allowed." Also p. 1128: compound tasks as an abstract representation of sets of primitive task networks, like non-terminals in context-free grammars (paraphrased in thought, not quoted in the chapter).
- **Caution:** the chapter uses the result to locate where difficulty lies, not to claim portfolio plans are HTN problems; it says so explicitly.
- **Level:** Full text read.

## NASA (2021)
- **Reference:** National Aeronautics and Space Administration. (2021). *NASA Work Breakdown Structure (WBS) Handbook* (NASA/SP-20210023927). NASA.
- **Locator:** https://www.nasa.gov/wp-content/uploads/2023/08/nasa-work-breakdown-structure-handbook.pdf (67 pages; title page reads NASA/SP-20210023927, November 2021). Text extracted with pypdf and searched; the cited pages were read in context.
- **Opened:** title page; the pages cited below, by keyword search ("product-oriented", "deliverable", "all work") and reading around each hit.
- **Relied on:** p. 9: "A WBS is a product-oriented family tree that identifies the hardware, software, services, and all other deliverables required to achieve an end project objective." p. 17 (2.4 Summary): "a WBS defines all work to be performed for project completion. It is a product-oriented structure, not an organizational structure." p. 20: the WBS "must also reflect all the effort that is in the approved scope of work", hence common elements by enabling organisations. p. 38 (3.5.2 Non-Product Elements): "WBS elements should be predominantly product oriented. For example, Design, Engineering, Manufacturing, Phase A, Pipe Fitters, and Direct Labor are not products and typically should not be used for WBS element sub-divisions"; they are "functions and/or organizations", Pipe Fitter "a skill type".
- **Not relied on:** the phrase "100% rule" does not appear in this handbook (searched); the chapter does not use it.
- **Level:** Full text read (the relevant sections).

## Internal sources (not in the reference list)
- `mindattic-agent-standard/docs/source-to-sea.md` (the rubric), `docs/ECOSYSTEM.md` (the concern table), `MindAttic.Agency/shared/waterfall/lint-hierarchy.ps1` and `build-waterfall.ps1`, `docs/PREREGISTRATION.md` measurement notes (baseline 1011/1079, 93.7%, code 57, bucket 10, verb 4, 37 single-feature epics), MindAttic.Tickets consolidation result (53 duplicate test-failure tickets, MAT-T363 report in `docs/portfolio-consolidation/RESULTS.md`), the 173 spurious cycles corrected in the waterfall generator (MAT-T462 session; `tickets db check` reported none).
