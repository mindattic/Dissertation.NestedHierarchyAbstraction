# Research notes: Chapter 1, Introduction (DNHA-T17)

No external sources are cited in Chapter 1. Every claim traces to the case record or to later chapters.

## Case figures and where they come from
- 20,005 tickets, 107 repository keys, 2,557 open: `tickets ticket list --json`, run 2026-11-30 while the chapter was
  written (closed 15,811; wont-do 1,637).
- 94 active repositories: Chapter 7 and Appendix B (C1 denominators).
- Owner's words: MAT-T319 via `docs/portfolio-reset/TRIAGE_BRIEF.md`; MAT-T360 description and its note (the
  mid-pass redirection); MAT-T462 description. Quotations correct typing errors, as Chapter 8, Section 8.2 does.
- Verdicts, values and conditions: Chapter 9, Sections 9.2 and 9.3, restated without change.
- Contributions and requirement tickets: M.TIX-T535, M.TIX-T536, M.TIX-T537, M.TIX-T538, MAT-T480, MAT-T481, MAT-T482
  (checked with `tickets ticket list --status open --json`, 2026-11-30).

## Erratum for the polish story (DNHA-T28)
- Chapter 9, Section 9.3 says R2 ("every new ticket is seated at filing time") and R7 ("the owner's review is
  scheduled, not assumed") have no ticket. Both were filed after Chapter 9 was written: R2 is M.TIX-T538 "Every ticket
  seated when filed" (MindAttic.Tickets), R7 is MAT-T482 "Owner reviews agents' product calls" (MindAttic.Agency).
  The polish story should add these IDs to R2 and R7 in Section 9.3. Chapter 1, Section 1.6 already cites them.
