# Research notes

The working notes from the citation-verification and source-expansion passes. Each file records, for every source, its full reference, the level at which it was verified (full text, abstract or publisher page, or record only), what it actually establishes, and how the manuscript uses it. Each ends with "Corrections to the draft" and "Synthesis notes".

Entry form:

```
### AuthorYear
- Author, A. A. (Year). Title. *Journal*, vol(issue), pages. https://doi.org/...
- Verification: full text read | abstract read | record located (what was opened, where)
- Content: what the work actually establishes.
- Use: how the manuscript uses it, and in which chapter.
```

If the notes refer to working-draft chapter numbers that differ from the final manuscript, map them here:

| Working draft | Final manuscript |
|---|---|
| Chapters 6 to 10 of the DNHA-T46 revision (case, results, discussion, threats, conclusion) | Chapters 7 to 11 after DNHA-T50 inserted Chapter 6, "Hardware Is a Level Too" |

| File | Domain |
|---|---|
| `00-transcript-digest.md` | Ideas, decisions and open items from the session transcripts not yet in the draft |
| `50-hardware.md` | Chapter 6: architecture description, leases and fencing, partitions and consensus, zero trust, distributed scheduling and the limits of speed-up (DNHA-T50) |

The consolidated verification status of every cited work is in `chapters/90-appendix-verification-ledger.md`.
