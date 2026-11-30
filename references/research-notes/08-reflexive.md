# Research notes: Chapter 8, The reflexive case (DNHA-T26)

No external source is cited in Chapter 8. Every claim rests on the case's own record, listed here with the command or
file that produces it.

| Claim | Source | How read |
|---|---|---|
| The owner's instruction, verbatim | MAT-T462 description; `docs/measures/c4-owner-instructions.csv` units U20-U24 | `tickets ticket show MAT-T462`; CSV read 2026-11-30 |
| MAT-T462 filed 18:18:45Z | MAT-T462 history | `tickets ticket show MAT-T462` |
| Tree filed 18:31:22Z-18:34:28Z; probe DNHA-T30 18:35:27Z | histories of DNHA-T2..T30 | `tickets ticket show DNHA-T<n>` for n = 2..31 |
| Claim, close and link times per story | `working`, `status` and `link` history lines | `tickets ticket show DNHA-T18..T25, T31, T22, T26` |
| MAT-T478 closed 20:02:03Z | MAT-T478 history | `tickets ticket show MAT-T478` |
| Commit times (local, UTC-6) | `git log --reverse --format='%h %ad %s'` of this repository | run 2026-11-30 |
| Pre-registration committed with the spec; reporting rule commit 397f869 | commits 801302d, 397f869 | `git log` |
| Chapter word counts | whitespace split of each `chapters/*.md` | PowerShell count 2026-11-30 |
| C7 definition | `docs/PREREGISTRATION.md`; `chapters/06-method.md` §6.4.7 | read |
| Intra-rater C4 coding | `chapters/91-appendix-data.md` B.4 | read |
| Source-access differences between chapter agents | final reports of the Chapter 2-6 stories as relayed in the session; chapters 4 and 6 state their limits in text | read |
| Content of chapter agents' prompts | session record of agent launches (not a public artefact) | coordinator transcript |

Verification level: all items are primary records of the case, read directly. The one item not publicly checkable is
the content of agent prompts (last row), which the chapter flags.
