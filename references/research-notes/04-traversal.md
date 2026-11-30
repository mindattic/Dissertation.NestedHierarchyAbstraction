# Research notes: Chapter 4, Reverse traversal (DNHA-T19)

Research pass of 30 November 2026, web search only (no full-text fetch was available to the author). Every source is
cited in Chapter 4 at the level recorded here and no further.

## Kahn (1962)
- **Reference:** Kahn, A. B. (1962). Topological sorting of large networks. *Communications of the ACM, 5*(11),
  558–562. https://doi.org/10.1145/368996.369025
- **Opened:** bibliographic records (scilit.com, cacm.acm.org author page) and the abstract as reported there.
- **Relied on:** the abstract describes topological sorting as a procedure needed for network analysis, with PERT
  networks as an example, and presents a general method for obtaining a topological order that handles larger networks
  than earlier procedures. Secondary sources (Wikipedia "Topological sorting"; MIT Algorithm Wiki) attribute "Kahn's
  algorithm" to this paper; the chapter does not rely on them for any detail.
- **Level:** abstract or publisher page read.

## Malcolm, Roseboom, Clark & Fazar (1959)
- **Reference:** Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for
  research and development program evaluation. *Operations Research, 7*(5), 646–669.
  https://doi.org/10.1287/opre.7.5.646
- **Opened:** the INFORMS record and the RePEc/IDEAS abstract page.
- **Relied on:** the paper describes PERT, developed for the Polaris Fleet Ballistic Missile programme, characterising an
  R&D programme as a network of interrelated events to be achieved in a proper ordered sequence.
- **Level:** abstract or publisher page read.

## Kelley & Walker (1959)
- **Reference:** Kelley, J. E., Jr., & Walker, M. R. (1959). Critical-path planning and scheduling. In *Proceedings of
  the Eastern Joint Computer Conference*. Boston, 1–3 December 1959. (Page range not verified.)
- **Opened:** search records pointing to a scan hosted by Mosaic Project Services
  (mosaicprojects.com.au/PDF/PM-History_Critical_Path_Planning_&_Scheduling_Kelley_and_Walker_1959.pdf) and PMI's
  history pages ("The origins of CPM"; "They wrote the book"). The scan itself was not read.
- **Relied on:** only that the paper is the first publication of the critical-path method, developed at DuPont and
  Remington Rand UNIVAC. The chapter uses it for that historical point alone.
- **Level:** record located.

## Graham (1966)
- **Reference:** Graham, R. L. (1966). Bounds for certain multiprocessing anomalies. *Bell System Technical Journal,
  45*(9), 1563–1581. https://doi.org/10.1002/j.1538-7305.1966.tb01709.x
- **Opened:** the Nokia Bell Labs publication page and bibliographic records; the archive.org text copy was located but
  not read.
- **Relied on:** the abstract: with identical processing units working in parallel, increasing the number of units can
  increase the total time to process a fixed set of tasks; the paper derives bounds on such anomalies under natural
  operating rules. The model includes precedence relations among tasks (per the record's summary). No specific bound
  is quoted in the chapter.
- **Level:** abstract or publisher page read.

## Brooks (1975)
- **Reference:** Brooks, F. P., Jr. (1975). *The Mythical Man-Month: Essays on Software Engineering*. Addison-Wesley.
- **Opened:** secondary sources only (Wikipedia articles on the book and on Brooks's law; CACM blog pieces). The book was
  not opened.
- **Relied on:** only the commonly stated form of Brooks's law ("adding manpower to a late software project makes it
  later") and its usual rationale (coordination cost). The chapter says explicitly that it cites the book for its
  commonly stated claim only.
- **Level:** record located.

## Internal sources (not in the reference list)
- `MindAttic.Agency/shared/waterfall/build-waterfall.ps1` (commits 2e29000 and later): the generator described in
  Sections 4.3 to 4.5, including the subtree exclusion added on 30 November 2026.
- `docs/waterfall/WATERFALL.md` at the workspace root, generated 2026-11-30 12:25: the wave table in Section 4.5.
- The first generator run (same day) reported 1,321 leaves, 27 waves and 173 cycles; after the fix, 15 waves and 0
  cycles. `tickets db check` reported no prerequisite cycles at the time.
- `mindattic-agent-standard/AGENTS.md`, "Work in minnows" (M.ORCH-T1901): the 80k-token unit budget and the owner's
  2026-11-21 quotation.
- `docs/portfolio-consolidation/RESULTS.md` and the MAT-T363 report: the autostash incident and its recovery.
