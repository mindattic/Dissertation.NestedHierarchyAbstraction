# Research notes: Chapter 5, Source to sea (DNHA-T20)

Research pass of 2026-11-30. Each entry: full reference, locator, what was opened, what the chapter relies on, and the
verification level.

## External sources

### Conway (1968)
- Conway, M. E. (1968). How do committees invent? *Datamation, 14*(4), 28–31. Reprint on the author's site:
  https://www.melconway.com/Home/Committees_Paper.html
- Opened: the full reprinted text, including the author's 2010 note.
- Relied on: the thesis, "organizations which design systems (in the broad sense used here) are constrained to
  produce designs which are copies of the communication structures of these organizations"; the criterion "a design
  effort should be organized according to the need for communication"; the stages of design, beginning with
  "Drawing of boundaries according to the ground rules" and "Choice of a preliminary system concept", then delegation,
  coordination and consolidation; "the very act of organizing a design team means that certain design decisions have
  already been made"; "there is no such thing as a design group which is both organized and unbiased"; communication
  paths grow as "approximately half the square of the number of people".
- Level: **full text read** (author's reprint; page numbers of the Datamation original not checked).

### Parnas (1972)
- Parnas, D. L. (1972). On the criteria to be used in decomposing systems into modules. *Communications of the ACM,
  15*(12), 1053–1058. Copy used: https://www.win.tue.nl/~wstomv/edu/2ip30/references/criteria_for_modularization.pdf
  (scan of the CACM pages; the ACM landing page refused automated access).
- Opened: abstract, introduction, conclusion (text extracted from the scan).
- Relied on: "it is almost always incorrect to begin the decomposition of a system into modules on the basis of a
  flowchart. We propose instead that one begins with a list of difficult design decisions or design decisions which are
  likely to change. Each module is then designed to hide such a decision from the others."
- Level: **full text read** (abstract, introduction and conclusion; the KWIC worked example skimmed only).

### Brooks (1986)
- Brooks, F. P., Jr. (1986). No silver bullet: Essence and accident in software engineering. In H.-J. Kugler (Ed.),
  *Information Processing 86* (pp. 1069–1076). Elsevier (North-Holland). Copy used:
  https://worrydream.com/refs/Brooks_1986_-_No_Silver_Bullet.pdf (16-page UNC typescript of the paper).
- Opened: full text extracted.
- Relied on: the essence of a software entity "is a construct of interlocking concepts"; "the hard part of building
  software [is] the specification, design, and testing of this conceptual construct, not the labor of representing it";
  on repeated parts, "If they are [alike], we make the two similar parts into one, a subroutine"; "Great designs come
  from great designers"; software that "excited passionate fans" is the product "of one or a few designing minds".
- Level: **full text read**. The proceedings page numbers are from the record, not checked against the volume.

### Thoughtworks (2015)
- Thoughtworks. (2015). Inverse Conway Maneuver [Technology Radar entry, Trial, January 2015; first published July
  2014]. https://www.thoughtworks.com/radar/techniques/inverse-conway-maneuver
- Opened: the whole entry.
- Relied on: "The 'Inverse Conway Maneuver' recommends evolving your team and organizational structure to promote your
  desired architecture. Ideally your technology architecture will display isomorphism with your business
  architecture."
- Level: **full text read** (the entry is two sentences long).

### Team Topologies (n.d.)
- Team Topologies. (n.d.). Key concepts. https://teamtopologies.com/key-concepts (accessed 2026-11-30).
- Opened: the whole page.
- Relied on: four team types, including "Platform teams create services that accelerate stream-aligned teams,
  removing complexity"; interaction modes including "X-as-a-Service: Consuming or providing with minimal interaction";
  "Thinnest Viable Platform": "platforms that provide just enough capability without unnecessary complexity".
- Level: **full text read** (web page). The underlying book (Skelton & Pais, 2019) was **not** opened and is not
  cited.

## Portfolio evidence (internal; every item checked on 2026-11-30)
- Owner's words on drift: ticket MAT-T360 description ("everything is getting too many different paths and it's not
  consolidating"); owner's words on credentials and the dashboard: M.VALT-T200 description and notes 33081, 33082.
- `MindAttic.Vault/MindAttic.Vault/Resolution/KeyResolver.cs` lines 9–14: documented precedence
  "explicit DI > env var > vault providers.json > database / fallback"; environment reads at lines 93 and 115.
- Kimi endpoint split: `MindAttic.Legion/MindAttic.Legion/Services/LegionClient.cs:139` uses
  `https://api.moonshot.cn/v1/chat/completions`, `LlmProviderCatalog.cs:219-220` uses `platform.moonshot.cn`;
  `MindAttic.Vault/MindAttic.Vault.Desktop.Wpf/Services/KeyTester.cs:56` uses `https://api.moonshot.ai/v1/models` and
  `MindAttic.Vault/MindAttic.Vault/Credentials/ProviderCatalog.cs:37` uses `platform.moonshot.ai`.
- Four provider lists: Vault `ProviderCatalog.cs` 26 entries; Legion `LlmProviderCatalog.cs` 13; Vault `KeyTester.cs`
  13; Legion `LegionClient.cs` 13 endpoint entries (counted with a pattern match on 2026-11-30).
- Live key probe, 2026-11-30 (coordinator session): claude 401, openai 401, gemini 400 "API key not valid", groq 401,
  openrouter 401 "User not found", deepseek valid with balance -0.01 USD, mistral/cohere/xai/together/fireworks OK;
  user environment variables OPENAI_API_KEY, OPENAI_TUTOR_API_KEY, OPENAI_IDIOTPROOF_API_KEY and DEEPSEEK_API_KEY held
  the same dead or empty-balance keys as Vault. Recorded in `MindAttic.Vault/docs/research/llm-provider-catalog.md`.
- Repair tree: epic M.VALT-T200 with features M.VALT-T201..T204 and tasks T205..T214; Legion M.LEGN-T129..T131
  (T131 requires M.VALT-T208); Prose PRS-T1405 (requires M.LEGN-T130); Hardware.Claudia HC-T45.
- Reconciliations by the coordinator: Orchestrator spec commit df906e53 (hub-and-spoke stays, owned by Relay MS-115);
  MAT-T221 reopened as Agency MS-94; `docs/portfolio-consolidation/RESULTS.md` "Reconciliation by the coordinator".
- Four repos missing from the source until mid-pass: AssetForge, MindAttic.Docs, MindAttic.Docs.Wiki, SendToYouTube
  (added to the ticket database by `tickets repos rollout tickets --apply` on 2026-11-30; MAT-T476).
