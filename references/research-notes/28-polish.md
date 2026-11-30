# Polish pass notes (DNHA-T28, 30 November 2026)

## Corrections applied
- Ledger Z.1 to Z.6 applied to Chapters 2 and 4 with the ledger's fix wording (Z.1 in its first form); the ledger's
  Section Z records them as applied.
- Chapter 9 erratum (recorded in `01-introduction.md` notes): R2 now cites M.TIX-T538 / M.TIX-T539 and R7 cites
  MAT-T482.
- Chapter 9 §9.2.1 headline aligned with Chapter 1 and the abstract: "viable with conditions, pending the owner's
  sign-off (C7; Section 9.2.3)". A dated note in §9.2.2 records that Chapter 1 and the ledger have since closed in
  wave order, leaving only DNHA-T29.
- Chapter 7 §7.6: "provisional on C7, which Chapter 8 measures" became "which Chapter 8 measures to date and Chapter 9
  settles", resolving the ordering Chapter 8 flagged.

## Consistency checks
- **Ticket IDs:** all 80 distinct IDs cited in Chapters 1 to 9 exist in the ticket database (checked against
  `tickets ticket list --json`, including former IDs).
- **Section cross-references:** every "Section N.M" reference resolves to one of the 128 numbered headings.
- **Repeated numbers:** figures that differ between chapters are distinct snapshots, each labelled where it appears,
  and were left as they are: open leaves 1,321 (first waterfall, Chapter 4), 1,387 (measurement 1) and 1,396
  (measurement 2); waves 27 (before the false-cycle fix) and 15 (after it), then 29 (measurements 1 and 2); total
  tickets 16,779 (start of MAT-T360), 19,720 (end of MAT-T360) and 20,005 (when Chapter 1 was written). Within each
  snapshot the chapters agree (C1 93.6 / 98.9 per cent, C2 93.7 → 94.8 per cent lint and 92.5 per cent with the
  single-feature rule, 53 duplicate tickets, 173 false cycles). No number was changed.
- **Citations:** every author-year citation in Chapters 1 to 9 has an entry in `80-references.md`; the list holds the
  32 works of the ledger and nothing else.

## Front matter and export
- `00-front-matter.md`: abstract (about 330 words) stating both verdicts in the chapters' wording, keywords,
  statement on authorship and method, abbreviations. Title, subtitle and author come from `export.json`.
- `export.json`: description and keywords filled; the versioned bundle goes to `ePub\MindAttic\SOURCE-TO-SEA` like the
  sibling dissertations, and `-Publish` copies the PDF, Word and Markdown into `exports/`.
