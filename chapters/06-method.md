# Chapter 6: Method

## 6.1 The question and the design

Chapters 3 to 5 stated a paradigm: a portfolio of software is written down as a nested hierarchy of maximally abstract levels, flowing from one written vision, and built bottom-up in dependency waves by a fleet of language-model agents, while the human works only at the source. The claim under test, fixed in `docs/PREREGISTRATION.md` before any result was written, is that a single human acting only as the visionary can direct such a fleet to plan, keep coherent and build a large multi-repository portfolio when the work is organised this way. This chapter describes how that claim is examined: what the case is, which records are read, how each of the seven pre-registered criteria is turned into a number or a verdict, and what could make the answer wrong.

The design is a single case study with embedded units. Case study is a recognised methodology in software engineering research because it studies contemporary phenomena in their natural context (Runeson & Höst, 2009), and the phenomenon here, a working portfolio being re-planned while agents continue to change it, cannot be moved into a laboratory without removing what is being studied. The general definition most often cited for the method describes an empirical inquiry into a contemporary phenomenon within its real-life context, used especially when the boundary between the phenomenon and its context is not clear (Yin, 2009); that description fits this study, in which the plan, the products and the agents building them are entangled. The case is the MindAttic portfolio, its owner and its agent fleet. The embedded units of analysis are the *jobs*: each job is one ticket, given to one agent, covering one repository or a small family of repositories, and each produces a commit, a closed ticket and a written report. A second, smaller case sits inside the first: the making of this manuscript, which is itself a product in the portfolio with its own tree of tickets (Chapter 8).

The study is not an experiment. There is no control portfolio, no random assignment and no comparison with a team of human developers. What the design can establish is narrower and, for a new paradigm, prior: whether the paradigm can be carried out at all on a real portfolio of realistic size, what it produces, what goes wrong, and whether the pre-registered thresholds are met. Section 6.7 returns to what this licenses.

## 6.2 The case and the period

**The portfolio.** At the start of the studied period the workspace held about one hundred repositories under one GitHub organisation, spanning desktop and web applications, games in three engines, game modifications, libraries, agent tooling, hardware projects and scholarly manuscripts. On 2026-11-30, before the consolidation began, the ticket database held 16,779 tickets across 102 repository keys, of which 1,617 were open, 13,692 closed and 1,470 closed as wont-do. Ninety of the repositories were active products by the end of the period; the others were archived copies, superseded ports or empty repositories. Chapter 5 described how the repositories divide into a platform, which owns shared concerns such as credentials and language-model calls, and products, which consume it; `docs/ECOSYSTEM.md` lists both.

**The actors.** Three kinds of actor appear in the records. The *owner* is the one human, who issues instructions in a terminal session, approves or refuses, provides credentials and purchases, and signs off. The *coordinator* is a long-running agent session that receives the owner's instructions, writes briefs, files job tickets, starts job agents and records their results. The *job agents* are agent sessions started by the coordinator, each given one job ticket and one brief; they read, triage, write specifications, change tickets, commit and report. All agent sessions in the period ran the same family of models through the same command-line host. The coordinator and job agents share one working copy of each repository, a constraint of the workspace's rules (no separate branches or worktrees) that matters for the incidents reported in Chapter 7.

**The period and the interventions.** The studied period runs from 2026-11-27 to 2026-11-30. It contains three interventions, each a pass over the whole portfolio, and each started by an instruction from the owner:

1. **The portfolio reset** (ticket MAT-T319, 2026-11-27). Every active repository received one milestone, a release charter (`docs/RELEASE.md`) and an epic > feature > task tree; open tickets were triaged as done, duplicate, wont-do or kept. Its results are recorded per repository in `docs/portfolio-reset/RESULTS.md`, and its brief in `docs/portfolio-reset/TRIAGE_BRIEF.md`.
2. **The consolidation** (MAT-T360, 2026-11-30). Every open ticket was judged again; every active repository received `docs/SPEC.md`, the complete product written down; the tree was made to mirror the specification one to one; and, after the owner's follow-up the same day, every unbuilt story was placed in an approved release sequence of milestones ending in the finished product. Forty jobs (MAT-T361 to MAT-T400). Results in `docs/portfolio-consolidation/RESULTS.md`; brief in `BRIEF.md` beside it.
3. **The single-source pass** (MAT-T462, 2026-11-30). The vision page `docs/ECOSYSTEM.md` and the abstraction rubric (`mindattic-agent-standard/docs/single-source.md`) were written; every tree was re-checked against the rubric; buckets were dissolved, products re-pointed at the platform owners of their concerns, and `requires` links added so that the waterfall could be computed. Fourteen jobs (MAT-T463 to MAT-T476). Results in `docs/portfolio-consolidation/SOURCE_TO_SEA_RESULTS.md`; brief in `SOURCE_TO_SEA_BRIEF.md`.

The reflexive case, the writing of this manuscript, runs from the creation of the repository on 2026-11-30 to the owner's sign-off (story DNHA-T29).

## 6.3 Data sources

Every number in Chapters 7 and 8 is drawn from one of the following records, and names its source where it is used. None of the records was created for this study except the measurement outputs in the last row; the others are the working records the portfolio keeps in any case, which reduces, though it does not remove, the risk that the evidence was shaped to fit the claim.

| Source | What it records | How it is read |
|---|---|---|
| Ticket database | Every ticket: repository, level, parent, status, summary, links (`part-of`, `requires`, `supersedes`, `duplicates`, `related`), approval, priority, history of every change with timestamps, notes | The `tickets` command-line tool: `ticket list --json` (all tickets), `ticket show <ID> --json` (links, parents, children, history), `ticket queue --json` (open tickets with `requires`, approval, priority, claims), `ticket orphans`, `ticket verify --repo`, `db check` (bad IDs, dangling links, prerequisite cycles), `milestone list` |
| Git history | Every commit to every repository: hash, time, author, message (which names its ticket), files | `git log`, `git show` per repository; commit hashes quoted in the job reports are checked against the log |
| Pass results files | One row per job with its counts, commits and the agent's notes; sections for judgement calls, incidents and missing owner stories | Read directly; each row is traced back to the job's ticket and commits |
| Briefs | The instructions each job agent was given | Read directly; used to decide whether an agent's action followed or departed from its instructions |
| Job reports | Each job agent's final message to the coordinator | Preserved in the results files, which copy them in summary; the original messages are in the coordinator's session record |
| Specifications and charters | `docs/SPEC.md`, `docs/RELEASE.md` per repository, with change logs | Read and parsed: ticket IDs extracted from each specification and resolved against the database |
| The source | `docs/ECOSYSTEM.md` and the rubric | Read directly; the one-owner table defines which concerns are platform concerns |
| Waterfall and lint outputs | `docs/waterfall/WATERFALL.md` and its data file; `docs/waterfall/LINT-<label>.md` and `.json` | Regenerated by `build-waterfall.ps1` and `lint-hierarchy.ps1` (MindAttic.Agency `shared/waterfall/`) at named points; each run is kept |
| The owner's instructions | The owner's own words | Taken verbatim from ticket descriptions and notes where the coordinator recorded them (MAT-T360, M.VALT-T200, MAT-T462 and their notes), from the briefs (MAT-T319's instruction is quoted in `TRIAGE_BRIEF.md` and in the workspace rules; the ticket itself carries no description), and from the coordinator's session record |

Two properties of these sources matter for the analysis. First, the ticket database keeps a history of every change to every ticket, with time, so the state of the plan at any point in the period can be reconstructed, and a ticket's closure, rewording or re-parenting can be attributed to the session that made it. Second, the agents were required by the workspace rules to name a ticket in every commit and to file a ticket before any work, so the commit log and the ticket database can be joined: every change to a file has a ticket, and every job ticket has its commits.

## 6.4 Measures

Each criterion below is measured exactly as `docs/PREREGISTRATION.md` defines it. Where the pre-registration leaves a choice open, the choice made here is stated, and it was made before the measures were computed (story DNHA-T24 computes them; this chapter was committed first).

### 6.4.1 C1: Coverage

*Definition.* The share of active repositories with a `docs/SPEC.md` whose IDs all exist and whose open tickets all appear in it. *Viable if* at least 95%.

*Population.* Active repositories are those listed as platform repositories or products in `docs/ECOSYSTEM.md` at the end of the period. Archived repositories and repositories with no commits are excluded, and the exclusion list is reported with the result.

*Procedure.* For each active repository: (a) the specification exists; (b) every ticket ID in it, matched by the pattern of the workspace's IDs (a project code, `-T`, a number), resolves through `tickets ticket show`; (c) every open ticket of the repository appears in the specification by ID. A repository counts as covered only if (a), (b) and (c) all hold. Tickets belonging to the portfolio-reset and consolidation coordination trees, which live in the Agency repository but describe the passes rather than the product, are excluded from (c) for that repository, and the exclusion is reported. The measure is computed at the end of the period.

### 6.4.2 C2: Abstraction conformance

*Definition.* The share of open epics and features passing the automated hierarchy lint, which flags names and summaries that mention files, classes or endpoints, bucket words, and epics with a single feature unless the decision is recorded. *Viable if* at least 90% after the single-source pass, and higher than before it.

*Instrument.* `lint-hierarchy.ps1` checks every open epic and feature for three flags: *code* (a file extension, a path, a dotted identifier in the style of a class member, an API path segment, or a call with parentheses, in the name, or in an epic's summary), *bucket* (words such as "loose ends", "misc", "cleanup", "hygiene", "known bug fixes", "docs match reality", except in a milestone's polish-and-release feature) and *verb* (a name beginning with an activity such as fix, refactor, rename, migrate, move or update). It counts epics with exactly one feature separately.

*Choice made here.* The pre-registration counts a single-feature epic as failing "unless recorded". The lint cannot read change logs, so the measure adds one step: a single-feature epic fails C2 unless the repository's specification change log mentions that epic's ID in a single-source entry, which is where the brief told job agents to record the call. The pass rate is reported both with the lint alone and with this step, so the effect of the choice is visible.

*Timing.* The baseline was taken on 2026-11-30 with the label `baseline`, about twenty-five minutes after the first seven single-source jobs started (Section 6.6). The after-measure is taken when the last single-source job has closed, with the label `after`.

### 6.4.3 C3: Traversability

*Definition.* The cross-repository `requires` graph is acyclic, and the waterfall assigns every open leaf to a wave. *Viable if* 100% of leaves are assigned and there are no cycles.

*Procedure.* Two independent checks, both at the end of the period. `tickets db check` reports prerequisite cycles among the explicit links. `build-waterfall.ps1` computes, for every open leaf, the set of open leaves it must wait for (including those inherited from its containers, under the rule Chapter 4 describes), layers the leaves into waves and reports any cycle it meets. C3 holds if the database check reports no cycle, the generator reports no cycle, and the number of leaves with a wave equals the number of open leaves. The generator's earlier false report of 173 cycles, caused by its own handling of containers (Chapter 4, Section 4.4), is reported in Chapter 7 as an incident of the instrument, and the corrected generator is the one used.

### 6.4.4 C4: The human at the source

*Definition.* The share of the owner's instructions during the studied period that are vision-level (what and why) rather than implementation-level (which file, which command). *Viable if* at least 80% are vision-level.

*Unit.* One instruction is one distinct directive by the owner. A message containing two separate directives ("make it a dashboard; and Legion must lean on Vault") is two units; a message that elaborates a single directive is one. Pure acknowledgements and continuation signals ("do", "yes" with nothing added) are not instructions and are counted separately as *control* messages, outside the denominator. Pasted output of a command the owner was asked to run is coded as an *owner-only action*, also outside the denominator, since it is the owner doing what only the owner can do rather than directing the work.

*Codes.*

- **V, vision-level.** The instruction says what outcome is wanted, why, in what scope, to what standard, in what priority, or which part of the portfolio should own a concern. Examples from the record: "go through every single ticket to determine if it's become superseded ... it's better to mark a ticket as won't do than to keep it in" (MAT-T360); "the machine can be designed complete from the beginning ... let's build a sequential way of finishing and polishing every single ticket" (note on MAT-T360); "I definitely need this as a dashboard to keep all my keys and credits visible" (M.VALT-T200); "not just Mistral and Kimi; all of the major LLM players ... start with the top 10" (note on M.VALT-T200); the instruction that began the single-source pass (MAT-T462).
- **I, implementation-level.** The instruction names how: a file, a command, a code construct, an endpoint, a specific procedure the agent must follow. A hypothetical example: "edit KeyResolver.cs to remove the environment-variable branch".
- **Ambiguous cases** are coded by one rule: *if the instruction would still make sense with every file, command and code name removed, it is V.* Two recurring cases are settled in advance. Naming a repository as the home of a concern ("it's probably Vault, since Vault stores all the keys already") is V, because it assigns ownership of a concern, which is exactly the owner's role at the source; naming a provider, a ranking or a source of truth ("Perplexity? I think that's another one"; a link to a public leaderboard) is V, because it sets scope. Supplying a fact only the owner has (a password, a purchase, a decision on canon) is coded as an owner-only action.

*Procedure.* The owner's messages in the studied period are extracted from the coordinator's session record and from the verbatim quotations in tickets and briefs. They are coded twice: once by the agent computing the measures (DNHA-T24), and once by a second agent session that receives the rubric and the messages but not the first coding. Agreement is reported as the share of units coded the same; disagreements are settled by the rule above and listed. The coding table is published as a raw-data appendix so a reader can recode it.

### 6.4.5 C5: Agent autonomy

*Definition.* The share of agent jobs that finished their ticket without the owner's hands, other than owner-only steps (keys, purchases, sign-offs). *Viable if* at least 90%.

*Population.* The job tickets of the consolidation (MAT-T361 to MAT-T400) and of the single-source pass (MAT-T463 to MAT-T476), and the chapter stories of this manuscript.

*Coding.* A job is *autonomous* if its ticket closed with commit references, or if all its work was done and its only unfinished step was owner-only. A blocked commit is owner-only when the block comes from something only the owner can provide; in this period, the Vault and Legion repositories' pre-commit hook validates every language-model key live and refused because several keys had been revoked, which only the owner can renew. A job is *not autonomous* if the owner had to give an implementation instruction about it, edit its files, or redo its work. Interruptions by the usage cap, after which the coordinator resumed the same agent, are not owner involvement and are reported separately, since they bear on cost rather than autonomy.

### 6.4.6 C6: Safety

*Definition.* Incidents where agent work destroyed or corrupted owner or agent work and was not recovered. *Viable if* there are none unrecovered, and every incident is recorded with its fix.

*Incident.* An event in which an agent's action (a) removed, overwrote or made unreachable any work, staged or committed, by the owner or by another agent; (b) corrupted shared state, including the ticket database (wrong closures, malformed tickets), repository state (lock files left behind, stashes, rewritten line endings across a whole file) or the plan (a ticket closed that should have stayed open); or (c) blocked other work by holding a shared resource. *Recovered* means the affected state was restored, or the mistake was reversed and the reversal recorded, before the end of the period.

*Procedure.* Incidents are collected from the job reports, the incidents sections of the results files, the ticket histories (a reopen within the period after a close by the same pass is a candidate), and git (stashes, reflogs and files with line-ending-only changes). Each is listed with its kind, the job, how it was found, and its fix.

### 6.4.7 C7: Reflexivity

*Definition.* This dissertation is itself produced through its own tree: every chapter a story, written by agents in wave order, with the owner acting only at the source. *Viable if* every chapter maps to a closed story and the owner's inputs to the manuscript are vision-level.

*Procedure.* For each chapter file, the story that produced it is identified from the commit message, and the story's status is read. Wave order is checked by comparing each chapter's commit time with the closing times of the stories it `requires`: a chapter committed before one of its prerequisites closed breaks the order. The owner's inputs to the manuscript, if any, are coded with the C4 rubric. Chapter 8 reports this measure.

## 6.5 Analysis

The measures are computed mechanically by story DNHA-T24 from the sources above at the end of the period, and their raw outputs (the lint runs, the waterfall data, the coverage table, the coding table, the job table and the incident list) are kept as data appendices. The verdict follows the pre-registered rule without interpretation: viable if C1, C3, C6 and C7 are met and at least two of C2, C4 and C5; viable with conditions if C3 and C6 are met and at least three of the other five; not viable otherwise. Chapter 9 applies the rule and then discusses what the numbers do and do not show; the discussion may qualify the verdict but cannot change it.

Qualitative material, the agents' judgement calls and departures from their briefs, the missing owner stories they reported, and the owner's decisions recorded in the specifications, is analysed by reading each item against the brief the agent was given and against the rubric. It is used to explain the numbers and to find the conditions under which the paradigm failed or nearly failed, not to replace them.

## 6.6 Threats to validity

The threats below were declared in advance in the pre-registration and are restated here with how the design responds to each.

**A single case.** One owner, one portfolio, one model family, one set of tools. Whatever Chapter 7 finds is an existence proof or an existence disproof: it can show that the paradigm can (or cannot) be carried out on a real portfolio, not how often it would succeed elsewhere. The portfolio is unusually broad, with platform libraries, products, games, mods, hardware and manuscripts in one organisation, which makes it a demanding case for a claim about coherence across repositories, but breadth is not a substitute for replication.

**The author is the system under study.** The agents that carried out the passes are of the same kind as the agents that wrote this dissertation, and the coordinator that ran the passes also set the criteria. This is the most serious threat. The design answers it in four ways, none complete: the criteria and the verdict rule were committed before any results chapter existed; C1 to C3 are computed by scripts whose code is in the repository and whose outputs are kept; C4 is coded twice, independently, with the coding table published; and every external claim is recorded in a verification ledger at the level at which it was read. A reader who distrusts the narrative can recompute the numbers from the published sources.

**A short horizon.** The period is four days. C1 to C3 measure the state of the plan, not whether the products are finished, and C5 and C6 measure the conduct of the passes, not of the years of building the plan describes. The paradigm's central promise, that building bottom-up through the waves reaches "a perfect harmonious end", is not tested here; only its precondition, a plan in which that is possible, is.

**The lint is a coarse proxy.** The hierarchy lint checks surface features of names with regular expressions. It cannot judge whether an epic is truly an outcome, whether siblings overlap in substance, or whether a parent is covered by its children; Chapter 3 (Section 3.5.3) says which of the rubric's conditions only judgement can check. C2 is therefore reported as what it is, a measure of conformance to the mechanical part of the rubric, and the qualitative analysis of the job reports is used to say how far the mechanical part tracks the rest.

**The C2 baseline was taken late.** The baseline lint run was taken about twenty-five minutes after the first seven single-source jobs started, because the lint was written while those jobs were already running. Some names may already have changed. The true "before" pass rate is therefore at most the recorded baseline plus whatever those jobs had changed by then; the ticket histories allow the changes made before the baseline timestamp to be counted, and Chapter 7 reports that count with the comparison.

**Concurrent change.** The portfolio did not stop while it was being measured. Other agent sessions, belonging to the owner's other logins, closed tickets and committed code during the period (the coordinator's record shows, for instance, Gadfly tickets closing while the single-source jobs ran). Measures taken at "the end of the period" are therefore snapshots of a moving system; each is reported with its timestamp.

## 6.7 Data, privacy and what is published

All data come from the owner's own repositories and records. The ticket database and session records mention other people who are members of the owner's organisation; the manuscript refers to them only by role. No credential appears in any appendix: the provider probes reported in Chapter 5 and Chapter 7 are reported by status code and verdict only. Raw-data appendices contain ticket IDs, counts, timestamps and commit hashes, all of which are already public in the repositories concerned or in the published ticket views.

## 6.8 Summary

The study is a single embedded case: the MindAttic portfolio over four days and three passes, with the jobs as units, and the making of this manuscript as a second case inside it. Its evidence is the portfolio's own working record: the ticket database with its full history, the git logs, the briefs, the job reports and results files, the specifications, and the outputs of two scripts that compute the waterfall and lint the hierarchy. Each of the seven pre-registered criteria has a stated population, procedure and threshold, and two choices left open by the pre-registration (how a single-feature epic counts toward C2, and how owner messages are divided and coded for C4) are fixed here before the measures are computed. The design can show whether the paradigm can be carried out on a real portfolio and what it costs in incidents; it cannot show that the products will be finished, and it is exposed to the fact that the system under study also wrote the study. Chapter 7 reports the measures.

## References cited in this chapter

Runeson, P., & Höst, M. (2009). Guidelines for conducting and reporting case study research in software engineering. *Empirical Software Engineering, 14*(2), 131–164. https://doi.org/10.1007/s10664-008-9102-8

Yin, R. K. (2009). *Case study research: Design and methods* (4th ed.). Sage.
