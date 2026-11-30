# Research notes: Chapter 9 (DNHA-T27)

## External sources

This chapter opened no new external source. It cites three works whose verification was done for earlier chapters,
and quotes only passages those chapters' notes record:

- **Brooks (1986)**, "No silver bullet". Full text, per `05-source.md`. Quoted: "the specification, design, and testing
  of this conceptual construct, not the labor of representing it" (as recorded in 05-source.md).
- **Royce (1970)**, "Managing the development of large software systems". Full text, per `02-background.md`. Quoted:
  "is risky and invites failure" (from the sentence "I believe in this concept, but the implementation described above
  is risky and invites failure", as recorded in 02-background.md).
- **Shneiderman (2020)**, *Human-centered artificial intelligence*. Abstract only, per `02-background.md`. Used only
  for the abstract's framing of high human control together with high automation.

## Case evidence

Every number comes from Chapters 7 and 8, Appendix B (`chapters/91-appendix-data.md`), `docs/PREREGISTRATION.md`, or
the ticket database, as cited inline. Checked directly for this chapter on 2026-11-30:

- `tickets ticket show GAD-T958`, `GAD-T961`, `GAD-T975`: Gadfly features opened and closed on 2026-11-30 by a session
  this study did not direct (status closed).
- `tickets ticket show M.TIX-T536`, `MAT-T480`, `MAT-T481`: open, approved requirement tickets cited in Section 9.3,
  with M.TIX-T535 and M.TIX-T537 named by the coordinator; the hook rule is in
  `mindattic-agent-standard/AGENTS.md` and applied in TT-T165, M.VALT-T218 and M.LEGN-T143.

## Choices made

- C7 settled as "met for eight of nine chapters, not yet for the whole manuscript", with the secondary verdict stated
  conditionally on Chapter 1, the ledger and exports, and the owner's sign-off DNHA-T29. The ledger and exports are not
  chapters, so C7's wording does not strictly cover them; the chapter says so.
- R2 and R7 have no ticket at the time of writing; they are stated as requirements, and R8 (independent C4 coder) is
  deliberately left without a ticket because it concerns future studies.
