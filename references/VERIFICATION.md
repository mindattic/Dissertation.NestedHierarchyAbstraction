# Citation verification status

**Last updated:** 2026-12-15 (nightly pass, ledger Section A.10: Miller (1956) added at full text, with its DOI confirmed). Previously 2026-12-11 (writing-standard pass, ledger Section A.9: 17 sources added, 19 DOIs added and all 33 confirmed, locators added; the open items before submission are listed at the end of Section A.9). Previously 2026-12-03 (self-similarity chapter, DNHA-T54), the hardware chapter (DNHA-T50) and the ledger pass (DNHA-T22).

Every work cited in the manuscript is located in a research pass, and its verification level is recorded in the verification ledger appendix (`chapters/90-appendix-verification-ledger.md`):

- **Full text read**: the cited content was checked against the work itself, or against its relevant sections.
- **Abstract or publisher page read**: claims are confined to what the abstract or publisher page establishes.
- **Record located**: the bibliographic record was confirmed but the content was not read. These are cited only for their central, widely documented claims and are flagged for a library check.

The source-by-source notes, with what each work actually establishes and how it is used, are in `research-notes/`.

## Summary

Thirty-two works are cited in Chapters 2 to 9 (Chapter 1 not yet drafted; Chapters 7 and 8 cite none).

| Level | Before the ledger pass | After |
|---|---|---|
| Full text read (relevant sections) | 15 | 21 |
| Full text opened, cited passages only | 0 | 7 |
| Abstract or publisher page read | 14 | 2 |
| Record located | 3 | 2 |

Upgraded: Graham (1966), Kelley & Walker (1959), Runeson & Höst (2009), Sacerdoti (1975), Shneiderman (2020), Jimenez et al. (2024); and, at the cited passages, Yao et al. (2023), Wang et al. (2023), Shen et al. (2023), Hong et al. (2024), Wu et al. (2023), Yang et al. (2024), Hou et al. (2024).

## Hardware as a level (DNHA-T50, 2 December 2026)

Chapter 6 ("Hardware Is a Level Too") adds seventeen works, and the chapters after it are renumbered (former 6 to 10 are now 7 to 11). Sixteen were read in full or in their relevant sections, from PDFs downloaded and text-extracted or from the web page itself, with every quotation found in that text: Abadi (2012), Amdahl (1967), Anderson (2004), Blumofe & Leiserson (1999), Brown (n.d.), Burrows (2006), Dean & Ghemawat (2004), Gilbert & Lynch (2002), Gray & Cheriton (1989), Gustafson (1988), Kleppmann (2016), Kruchten (1995), Lamport (2001), Ongaro & Ousterhout (2014, extended version), Rose et al. (2020, NIST SP 800-207) and Thain, Tannenbaum & Livny (2005). One, ISO/IEC/IEEE 42010:2022, was read only in its publisher's preview through Clause 5.2.3 and is cited for its scope and definitions only; it is listed in `UNRETRIEVED.md`. Details are in ledger Section A.7 and `research-notes/50-hardware.md`.

## Self-similarity chapter (DNHA-T54, 3 December 2026)

The hardware chapter above was moved to *Lease-Fenced Agent Mesh* with its seventeen works, and the new Chapter 6 ("One Shape at Every Level") cites twenty-eight works of its own. Eight were opened and the cited claim located (Agre; Koestler 1969; four Wikipedia articles; Zhou et al.; Prasad et al.). Three are known only through a quotation on an opened page (Simon 1962 and 1969, Hapgood 2016). Fourteen are at abstract or bibliographic-record level. Three (Mandelbrot 1982; Beer 1972 and 1979) were not opened and are cited only as stated on a Wikipedia article. The chapter's strict claims therefore rest on a small number of opened pages, and Section 6.6 says so where it matters. Details are in ledger Section A.8 and `UNRETRIEVED.md` Section 5. The counts in the table above were not recomputed.

## Corrections made to the working draft

The ledger appendix, section Z, lists the errors that verification found; the polish story applies them. The most significant:

- Z.1: a ReAct quotation in Section 2.6.1 joins two parts of a sentence without an ellipsis.
- Z.2: Kahn (1962) gave PERT as an example; it was not written for PERT networks (Section 4.5).
- Z.6: Section 2.10 says Brooks's essays are not cited, but Chapters 4, 5 and 9 cite them.

Minor: Z.3 (PERT as a network of events), Z.4 (Graham's "natural", not "simplest", rules), Z.5 (the SWE-bench 1.96% is for BM25 retrieval).

## Items still to confirm before submission

See the open items at the end of section A.5 of the ledger appendix. In short: read Kahn (1962), Malcolm et al. (1959), Brooks (1975) and Yin (2009) through a library; read the bodies of the seven agent papers checked only at the cited passages if reliance grows; add Chapter 1's sources when it is drafted.
