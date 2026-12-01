# Research notes: Chapter 10, Building up (DNHA-T37)

Research pass of 2026-11-30. Each entry: full reference, locator, what was opened, what the chapter relies on, and the
verification level. Works already in the ledger (Appendix A) and reused here are listed at the end with their ledger
level; they were not re-verified.

## New external sources

### Cunningham (1992)
- Cunningham, W. (1992). The WyCash portfolio management system. Experience report, *OOPSLA '92* (dated 26 March
  1992 on the page). https://c2.com/doc/oopsla92.html
- Opened: the whole page (author's own copy), text extracted.
- Relied on: "Shipping first time code is like going into debt. A little debt speeds development so long as it is paid
  back promptly with a rewrite." "The danger occurs when the debt is not repaid. Every minute spent on not-quite-right
  code counts as interest on that debt. Entire engineering organizations can be brought to a stand-still under the debt
  load of an unconsolidated implementation, object-oriented or otherwise." Also: the product was developed "by
  incremental growth from a working prototype", and mature sections "have been revised or rewritten many times
  providing the consolidation that is key to understanding and continued incremental development".
- Level: **full text read**. The page gives no proceedings page numbers; none are cited.

### Kruchten, Nord & Ozkaya (2012)
- Kruchten, P., Nord, R. L., & Ozkaya, I. (2012). Technical debt: From metaphor to theory and practice. *IEEE Software,
  29*(6), 18–21. https://doi.org/10.1109/MS.2012.167
- Opened: an index record with the abstract (manuscript.isc.ac/Inventory/49/1324820.htm). An author-side PDF copy
  refused automated access; IEEE Xplore not opened.
- Relied on (abstract only): the metaphor was introduced about two decades earlier to explain to non-technical
  stakeholders the need for what is now called refactoring; the term has come to cover a wide range of phenomena; the
  paper proposes an organisation of the technical-debt landscape and introduces the special issue.
- Not relied on: the landscape figure's categories (seen only in secondary slides, so not cited).
- Level: **abstract or publisher page read**.

### Gotel & Finkelstein (1994)
- Gotel, O. C. Z., & Finkelstein, A. C. W. (1994). An analysis of the requirements traceability problem. In
  *Proceedings of the First International Conference on Requirements Engineering* (pp. 94–101). IEEE Computer Society
  Press. Copy: UCL Discovery eprint 749 (https://discovery.ucl.ac.uk/id/eprint/749/1/2.2_rtprob.pdf), 8 pages.
- Opened: full PDF, text extracted; read abstract, Section 1, Sections 5.1 to 5.4. Page numbers of the proceedings from
  the UCL record as reported by search, not checked against the volume; no page is cited for a quotation.
- Relied on: "Requirements traceability refers to the ability to describe and follow the life of a requirement, in both
  a forwards and backwards direction (i.e., from its origins, through its development and specification, to its
  subsequent deployment and use, and through all periods of on-going refinement and iteration in any of these
  phases)." Pre-RS traceability "is concerned with those aspects of a requirement's life prior to its inclusion in the
  RS (requirement production)"; post-RS with "those aspects of a requirement's life that result from its inclusion in
  the RS (requirement deployment)". Abstract: most problems attributed to poor traceability are due to inadequate
  pre-RS traceability; existing support mainly provides post-RS traceability (Section 5.3).
- Level: **full text read** (relevant sections).

### Cockburn (n.d.)
- Cockburn, A. (n.d.). *Bio* [author's web page]. Retrieved 30 November 2026, from https://alistaircockburn.com/Bio
- Opened: whole page.
- Relied on: the timeline entry "(1996) Walking Skeleton: A thinly connected functioning architecture." Cockburn's
  books (Crystal Clear, 2005, per the page) were not opened; the frequently quoted definition ("a tiny implementation
  of the system that performs a small end-to-end function") was found only in secondary sources and is NOT quoted.
- Level: **full text read** (of the page; the original work describing the idea is not read, and the chapter says so).

## Sources reused from the ledger (not re-verified here)
- Dijkstra (1968): full text (ledger A.1). Quotation reused from Chapter 3: "Starting at level 0 the system has been
  tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested".
- Conway (1968): full text (ledger A.1). Used only by reference to Chapter 5.
- Royce (1970): full text (ledger A.1). Used only by reference to Chapter 9's quotation.

## Portfolio evidence used
- `docs/PART2_LOG.md` entries L1 to L5 (this repo, commits 2f81505, ef928dc).
- `docs/PREREGISTRATION-PART2.md` (aeec7e2).
- `mindattic-agent-standard/docs/build-up.md` (workspace root, 6234973).
- `docs/buildup/BUILD_ORDER.md`, `docs/buildup/RESULTS.md` (workspace root).
- `MindAttic.Agency/shared/buildup/build-order.ps1`, `code-ledger.ps1`, `membranes.ps1` doc comments (5ded6c0;
  refinements 3a49d30 R2/R3, a057c46 R5).
- `Mods.GTFO.SkipDrop/docs/CODE_LEDGER.md` (pilot ledger after the comb).
- `MINDATTIC_AGENT.md` ("GOLDEN RULE: build up, and no code goes unaccounted"); `mindattic-agent-standard/AGENTS.md`
  ("Build up"); `docs/ECOSYSTEM.md` row "The plan".
- Tickets: MAT-T484 (description), M.TIX-T396, T540, T543, T549 to T554, M.ORCH-T2525 (`tickets ticket show`).
