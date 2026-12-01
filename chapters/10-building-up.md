# Chapter 10: Building Up

Part I asked whether the paradigm can plan a portfolio. Its answer, in Chapter 9, ended on a limit the study could not get past: the period measured the plan, not the products, and "whether the 1,396 leaves of the waterfall become finished products, in the order the waves set, is the central question this study cannot answer" (Section 9.4). Part II takes up that question. It does not wait months for the plan to be worked off on its own. It states a method for building the portfolio from the plan, fixes criteria for that method before any repository is built (`docs/PREREGISTRATION-PART2.md`), and then builds, one repository at a time, recording as it goes.

This chapter states the method as it stood when it was pre-registered: the instruction (10.1), the order of repositories (10.2), the comb (10.3), membranes and the pyramid (10.4), the build (10.5), the record and its refinement loop (10.6), the owner of the plan (10.7), how the method enters the system agents work with (10.8), and how the work is divided among scoped CLIs and assembled (10.9). Section 10.10 names tensions visible before any results are counted. Refinements made after pre-registration appear here only as the mechanism by which the method changes; what they show belongs to Chapter 11.

## 10.1 The instruction

On 30 November 2026, after the single-source pass and its measurements, the owner turned from planning to building. The instruction is recorded in ticket MAT-T484 and quoted in the method page, `mindattic-agent-standard/docs/build-up.md`. It asked for the work to be organised into units, and to "pick one project and test it to make sure it works and refine it along the way". It asked for every project to be ordered "from simplest to most complex", with Prose, Gadfly, GridGame (Convergence) and SpaceGod at the end, "where they can benefit most from this paradigm shift". It asked agents to recognise, ticket and build the connective tissue between separate pieces, "from individual ticket interconnectivity to a tier higher interactivity so that you are building the pyramid of a feature, or of an epic". And it set the standard for code already written: "if anything appears unordered it must be abstracted and rebuilt no matter how modest it seems, code that isn't accounted for is tech debt so it must be a fine tooth comb."

Read against Chapters 3 to 5, the instruction adds three things. The first is an order over *repositories*: the waves of Chapter 4 say which leaves can run together, not which product to finish first, and a fleet working wave 0 of all 90 repositories at once finishes none of them soon. The second runs opposite to planning. Part I asked that every ticket trace to the source; the comb asks that every line of existing code trace *up* to a ticket. The third is a kind of work the rubric had no place for. Chapter 4 said that "a container has no work of its own" (Section 4.8); the instruction says that joining a container's parts is work, to be ticketed and built like anything else.

The method page translating the instruction into steps was written before any repository was built, together with three tools, under the same ticket (L1 in `docs/PART2_LOG.md`; root commit 6234973, MindAttic.Agency commit 5ded6c0). The pre-registration fixed those two commits as the method under test (aeec7e2). Everything in Sections 10.2 to 10.6 describes them.

## 10.2 The order of repositories

### 10.2.1 Simplest first

A repository is built in its place in the order, one at a time. The first is the pilot. The order is written by `MindAttic.Agency/shared/buildup/build-order.ps1` to `docs/buildup/BUILD_ORDER.md` at the workspace root. On 30 November it listed 89 numbered repositories. Repository 1 was Mods.GTFO.SkipDrop, a game modification of three source files and about 400 lines. Repository 82, the last before the pinned products, was MindAttic.Tickets (L1; `BUILD_ORDER.md`).

The reason is in the instruction: the method is to be refined along the way, so it should meet its first failures where they are cheap. On a three-file repository a broken assumption in the comb is one wrong row in a ledger, seen at a glance and paid for once; on a repository of two thousand files it is hundreds of wrong rows, worked by agents before anyone notices the assumption behind them. Simple repositories also separate the method's parts: one feature tests the comb without membranes, two features test membranes without much code. And an agent that later combs a large repository starts from a method page that has already met many small ones.

### 10.2.2 The four products last

The owner pinned four products to the end: Prose, Gadfly, GridGame and SpaceGod. The tool pins their satellite repositories with them, because those are pieces of the same products (Prose.Wiki.GLMZ, SpaceGod.Studio, GridGame.Studio, GridGame.Unity, SpaceGod.Unreal), so the pinned block holds places 83 to 89 (`BUILD_ORDER.md`). The owner's reason was that these products "can benefit most from this paradigm shift". The tool's doc comment gives the mechanism: they are pinned "where they gain most from the method being refined on the simpler repos first" (`build-order.ps1`).

The four are where the method's errors would cost most (Prose alone carries 1,964 source files and 88 open leaves, GridGame.Unity 844 files and 138 leaves; `BUILD_ORDER.md`) and where its claims matter most: Chapter 9 found the hierarchy's benefit "concentrated in the large ones" (Section 9.1.1). The cost of placing them last is declared in the pre-registration: "The early repos are small; P2 may say little about the four pinned products".

### 10.2.3 The complexity measure and its limits

The measure is deliberately crude. For a repository $r$,

$$c(r) = \mathrm{KLOC}(r) + n_{\mathrm{leaf}}(r),$$

where $\mathrm{KLOC}(r)$ is thousands of lines of tracked source and $n_{\mathrm{leaf}}(r)$ is the number of open leaf tickets. The first term is "the code the comb must account for", the second "the work still to build" (`build-order.ps1`). Source is recognised by file extension, and a vendor pattern excludes third-party folders, build output and minified files. Three limits are visible in the order it produced.

First, the terms are added in arbitrary units: one open leaf weighs as much as a thousand lines. MindAttic.Relay, with 0.1 KLOC, ranks 69th on its 60 open leaves; MindAttic.Tickets ranks 82nd on 316.9 KLOC and 18 leaves. Weights would only move the arbitrariness. Second, lines are not complexity. Prose's 1,833.8 KLOC across 1,964 files averages more than 900 lines per file, which suggests much of it is generated or data, not logic; pinning hides this for Prose, but the same distortion can move unpinned repositories. Third, the measure reads each repository alone. It does not count the cross-repository `requires` links that decide whether simplest-first can be kept; a separate rule handles those (Section 10.2.4).

These limits are tolerable because the order does not have to be the true order of difficulty. It has to put small, separable repositories first and large, entangled ones last, mechanically, in one table the owner can read. It would fail at that if a repository placed early needed one placed late, and the pre-registration names that as a finding against the method: "the simplest-first order breaking because a simple repo needs a complex one built first".

### 10.2.4 Pulling work forward, and the rows that are not built

Two rules complete the order. The first is **pull forward**: "When a leaf requires a leaf in another repo, that leaf is built first, wherever its repo sits in the order" (`build-up.md`, Section 1). The order governs which repository is finished next; the `requires` graph still governs leaves, and wins when the two disagree. Hence "the platform is therefore built as products need it, not all at once": platform stories are built early when a product needs them, the single-source rule of Chapter 5 expressed as scheduling.

The second rule leaves some rows unnumbered: dissertations, whose writing has its own tree; repositories with no open work or archived on GitHub; empty folders; and repositories with code and no tickets at all, an owner decision ("plan them or archive them"). Nine folders with code and no open plan were listed apart (L1). The comb applies only where there is a plan to account against; code with no plan is a question for the owner, not debt.

## 10.3 The comb

### 10.3.1 What "accounted" means

The comb is the first of four steps applied to every repository, and the step that the owner's "fine tooth comb" names. `MindAttic.Agency/shared/buildup/code-ledger.ps1 -Repo <repo>` writes `<repo>/docs/CODE_LEDGER.md`: "every tracked source file, and the ticket in the repo's tree that accounts for it" (`build-up.md`, Section 2.1). The step is done when the ledger reads 100 per cent.

Let $F(r)$ be the tracked source files of repository $r$, under the same extension and vendor patterns as the order. Call a ticket $t$ **seated** if it has a level and sits in the repository's tree: it is an epic, or it has a parent. This is the tree of Chapter 3, which reaches the milestone, the product's specification and the vision above the epics. A file $f$ is **accounted** if some seated ticket owns it:

$$\mathrm{acc}(f) \iff \exists\, t \in \mathrm{owner}(f) : \mathrm{seated}(t), \qquad \mathrm{ledger}(r) = \frac{|\{f \in F(r) : \mathrm{acc}(f)\}|}{|F(r)|}.$$

The ledger script gives every file one of three statuses. *Accounted*: a seated ticket, open or closed, owns it. *Unseated*: only tickets outside the tree touched it, the pre-tree history of a repository whose old tickets were never given a place. *Unaccounted*: no ticket at all.

The seating condition does the work. A file whose every commit names a ticket is still unaccounted for if those tickets are fixes filed before the tree existed, tracing to no outcome and no vision. Accounting against a seated ticket means accounting against the whole chain of Chapter 3, up to `docs/ECOSYSTEM.md`. The comb completes the single-source requirement in the direction Part I never checked: not whether every ticket traces to the source, but whether every line of code traces to a ticket that does.

### 10.3.2 Attribution by history, and assignment

The ledger places each file in two ways, in order. The first is an **assignment**: a row an agent has written into the ledger itself, naming a path, or a folder ending in `/`, and the ticket that accounts for it. Assigned rows are kept verbatim each time the ledger is regenerated, and a longer path overrides a folder that contains it (`code-ledger.ps1`). The second is **history**: every commit that touched the file, matched to tickets "by the ticket ID in a commit subject, or the commit hash in a ticket's `ref`" (`build-up.md`, Section 2.1).

History answers *which tickets touched this file*: a mechanical record of work, reliable because the standard's commit hook refuses a commit whose subject names no existing ticket. Assignment answers *which story this file serves*: a judgement about meaning, made by an agent who has read the file and the specification. History is a cheap first approximation of assignment. The two part company in three situations.

The first is a plan written after the code. When the consolidation of Part I wrote a product down whole, it filed existing behaviour as closed stories that no commit names. In the pilot repository, Mods.GTFO.SkipDrop, the consolidation (MAT-T399) had filed the built stories G.SD-T36 to T40 without commits, and the commits that built the code named older fix tickets that were never seated. The ledger therefore read 0 of 3 files accounted before the comb, although the code was "real and planned" (L2). History saw only the unseated fixes. Assignment, made by an agent, put the code where it belonged.

The second is a commit that touches many files for one reason, such as a repository's first import. The pilot's ledger had credited every file in the repository's first commit to the ticket whose `ref` named that commit. Refinement R2 now lets a ticket ID in a commit subject outrank a match through a ticket's `ref` hash (L3; MindAttic.Agency 3a49d30).

The third is a file that serves several stories, the normal case for a module at the centre of a feature. History may name any or all of them. The method page, as pre-registered, asked for "an `assigned` row: path ... -> that story", in the singular. Refinement R1 changed this: "A file that serves several stories of one feature is assigned to the lowest ticket that covers all of it, here the feature" (L3). In the pilot, `Plugin.cs` implements all five stories of feature G.SD-T35 and is assigned to the feature (`Mods.GTFO.SkipDrop/docs/CODE_LEDGER.md`).

Assignment is software traceability in the backward direction. Gotel and Finkelstein defined requirements traceability as "the ability to describe and follow the life of a requirement, in both a forwards and backwards direction (i.e., from its origins, through its development and specification, to its subsequent deployment and use ...)", and distinguished traceability *before* a requirement enters the specification (pre-RS, "requirement production") from traceability *after* it (post-RS, "requirement deployment") (Gotel & Finkelstein, 1994). The code ledger is a post-RS trace, from deployed code back to the story that accounts for it, and only that. Their central finding was that most problems attributed to poor traceability come from inadequate pre-RS traceability (Gotel & Finkelstein, 1994). The comb can show that a file serves a story, not that the story was the right one. That question is answered from the other end of the chain, by the specification's tracing to the vision (Chapter 5) and by the reasoning commands of Section 10.7.

### 10.3.3 The four dispositions

A file the ledger does not account for is worked by an agent until it is. The method gives the agent a table of five rows (`build-up.md`, Section 2.1). Four of them are dispositions of real source code; the fifth sets aside what is not source.

1. **Assign.** If the file is "part of a behaviour a seated story already covers (open or closed)", the agent adds an assigned row naming that story, recording a relation that already held.

2. **Built story.** If the file is "a behaviour the product should keep, but no story covers it", the agent files the missing story under the right feature with status closed, its `ref` the commit that built it, adds the story to Section 4 of the specification marked built, and assigns the file to it. This is a gap in the plan, a behaviour the specification "on paper" missed. In the pilot, no story covered the build script `build.ps1`, so the comb filed built story S1.2.2 (G.SD-T42) and assigned the script to it (L2).

3. **Debt.** If the file is disordered, "it mixes concerns, duplicates something, re-implements a platform concern, or does not fit one story", the agent files a story labelled `debt` under the feature it belongs to: "abstract and rebuild <behaviour>", with "one owner, one story". The file is assigned to the debt story, which is built in the build step "like any other leaf". This is the disposition the owner's instruction names: "abstracted and rebuilt no matter how modest it seems".

4. **Removal.** If the file is not wanted, being dead, superseded or outside the specification, the agent files a task to remove it, also labelled `debt`, and assigns the file to it.

The fifth row covers generated, vendored or data files. They are assigned to the repository's tooling or build story with the note `generated` or `vendor`, and a pattern that recurs is added to the scripts' vendor pattern instead. The rule above the table is the one that makes it a comb rather than a survey: "No file is too small."

Assignment changes the ledger only; a built story changes the plan to match the code; debt and removal change the code to match the plan. The third carries the judgement that makes the comb more than bookkeeping: a file that fits a seated story is still debt if it re-implements a concern the platform owns, such as a product's own model client in the credential case of Chapter 5. The comb is where the ownership rule (Section 3.3.4), checked in Part I only in plans, is checked against code.

### 10.3.4 Why unaccounted code is debt

The owner's sentence, "code that isn't accounted for is tech debt", extends a familiar metaphor. Its origin is Cunningham's experience report on the WyCash portfolio system: "Shipping first time code is like going into debt. A little debt speeds development so long as it is paid back promptly with a rewrite." The danger lay in not repaying it: "Every minute spent on not-quite-right code counts as interest on that debt. Entire engineering organizations can be brought to a stand-still under the debt load of an unconsolidated implementation, object-oriented or otherwise" (Cunningham, 1992). Cunningham's debt is code that no longer fits the developers' understanding and must be rewritten. Twenty years later, Kruchten, Nord and Ozkaya observed that the metaphor, introduced to explain to non-technical stakeholders the need for what is now called refactoring, had come to cover a wide range of phenomena, and proposed an organisation of that landscape (Kruchten et al., 2012, abstract; the body of the paper was not read for this chapter).

The owner's use adds one more kind to that range: unaccounted code is debt whether or not it is well written, because no story covers it. An agent knows the product only through its specification and tree (Chapter 5, Section 5.2). Code no story covers is invisible to it: the agent cannot tell whether a change breaks a behaviour the product should keep, and may build a second copy of what the code already does. The owner, reading the specification, sees a product that is not the one on disk. Unaccounted code is where plan and system disagree without either showing it, which is the failure the single-source principle exists to prevent.

The comb treats the two kinds of debt differently. Accounting debt, code with no story, is cleared by the first two dispositions without touching the code. Cunningham's debt, code in an unfit state, is cleared only by the third and fourth. The pre-registration guards against confusing the two. Among the findings that would count against the method it lists "a repo whose ledger cannot reach 100% without assignments that are not true (a file assigned to a story it does not serve)" and "debt filed and then quietly closed without the rebuild". A ledger can always be brought to 100 per cent by assignment alone. The method is only worth something if agents choose the third disposition when it applies, and criterion B2 measures whether the debt they file is then paid.

## 10.4 Membranes and the pyramid

### 10.4.1 Definition

The second step finds and files the connective tissue that the owner asked for. `MindAttic.Agency/shared/buildup/membranes.ps1 -Repo <repo>` "lists every open feature or epic with two or more parts and no `membrane` child; `-Apply` files one for each" (`build-up.md`, Section 2.2). The method page defines the term:

> A **membrane** is the one story that makes a container's parts work as one: it wires the siblings together (state they share, events they pass, data one hands the next, the one flow a user takes through them) and proves the container's own acceptance end to end.

Formally, for a container $p$ with children $C(p)$ and $|C(p)| \ge 2$, the method requires a child $m \in C(p)$ with level story and label `membrane` such that

$$\forall s \in C(p) \setminus \{m\} : \; m \rightarrow s.$$

The membrane requires every sibling. The script files it with a skeleton name, "<container name> works as one", and the agent who works it "rewrites its skeleton summary to say which parts meet and how before building it" (`membranes.ps1`; `build-up.md`, Section 2.2). A container with a single part needs no membrane: "its part is its acceptance".

### 10.4.2 Why a container with two or more parts needs one

Chapter 3 required a container's children to cover it and siblings to be disjoint (Sections 3.3.1 and 3.3.2). Together the two conditions leave a gap. If siblings are disjoint, none owns the work *between* them: the event one emits and the other handles, the state both read, the screen through which a user passes from one to the next. Then finishing every sibling does not make the container true, and covering fails. Either one sibling absorbs the joining work, breaking disjointness and hiding a behaviour in a story that does not name it, or nobody does it and roll-up closes the container on parts that each work alone and not together.

Chapter 4's rule that "anything a feature needs (documentation, a final integration, a sign-off) must be a child of it" (Section 4.8) already pointed the way, and the milestone's polish-and-release feature was its sanctioned form at one tier. The membrane generalises it to every tier, named for what it makes true: "works as one". The stories cover the parts, the membrane covers the joints, and covering holds again.

The joining work is also where parallel agents collide. Chapter 4 recorded that waves guarantee independent tickets but not "independent *effects*" (Section 4.9). The membrane gives the meeting point an owner and a time: one story, worked after the siblings it joins.

### 10.4.3 How `requires` links make them last

The method does not order membranes by any rule of their own. "Membranes come last in their container because of their `requires` links; nothing else orders them" (`build-up.md`, Section 2.3). The wave function of Chapter 4 does the rest. Since $m \rightarrow s$ for every sibling $s$, and a requirement on a container stands for all of its open leaves (Section 4.3), the prerequisites of $m$ include every open leaf beneath every sibling. Hence

$$w(m) \;>\; \max_{s \in C(p) \setminus \{m\}} \; \max_{\ell \in \mathrm{leaves}(s)} w(\ell),$$

so the membrane is the last leaf of its container, and roll-up closes the container when it closes. The repair of Chapter 4's 173 false cycles does not interfere: it skips requirements an *ancestor* holds on its own subtree, while a membrane's requirements are held by a leaf on its siblings, and "a requirement stated on the leaf itself is still taken at face value" (Section 4.4). The dispatcher of Chapter 4 needs no new logic, and a membrane too large for one budget is split into tasks that inherit its prerequisites, like any story (Section 4.7).

### 10.4.4 The pyramid

Membranes stack. "A feature's membrane joins its stories. An epic's membrane joins its features, and so requires their membranes. A milestone's acceptance checks join its epics. Each tier is built only on the tier below" (`build-up.md`, Section 2.2). An epic membrane $m_E$ requires each feature $F$ of the epic. Each feature with two or more parts contains its own membrane $m_F$ among its leaves, so $w(m_E) > w(m_F)$ for every such feature. The waves therefore build a pyramid: stories, then feature tissue, then epic tissue, then the milestone's acceptance checks (Section 4.8). This is the shape the owner asked for: "from individual ticket interconnectivity to a tier higher interactivity so that you are building the pyramid of a feature, or of an epic".

The pyramid gives roll-up a meaning it did not have in Part I: a closed container is now evidence that its parts work together, not only that each is finished.

When to integrate is an old question. Dijkstra's account of the THE system described a strictly bottom-up order of construction and testing: "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested" (Dijkstra, 1968). The pyramid follows that pattern at the scale of a plan. A contrary tradition puts integration first. Cockburn's "walking skeleton", which his own summary describes as "a thinly connected functioning architecture" (Cockburn, n.d.; the texts in which he set out the idea were not read for this chapter), points the other way: the joints are made to work before the parts are complete. The pyramid makes the opposite choice, parts first and joints last, because it is cheap to schedule. It carries the risk the integration-first tradition avoids: a joint that cannot be made is found only after its parts are built, the risk Royce named for a plan whose testing comes last (Chapter 9, Section 9.4). The membrane confines that risk to one container rather than one product, and recognising tissue during the build (Section 10.4.5) is the method's partial answer.

### 10.4.5 Recognising tissue as it appears, and the shared file

Membranes filed by the script are skeletons, one per container. The method also asks agents to find tissue as they build: "When a leaf turns out to need another leaf's output, or two siblings turn out to share state, that is tissue: link `requires` between them, and put the joining work in the container's membrane (or file a new leaf for it), never inside one of the siblings" (`build-up.md`, Section 2.2).

The record already holds an instance found the hard way, which produced refinement R6. When three agents worked MindAttic.Tickets at once, two sibling command stories each had to edit one registration file (`Program.cs`) and one documentation page. Committing by path takes a whole file, so one agent's commit swallowed the other's lines, main briefly referred to commands with no code, and one commit was absorbed into another's (df5b95a holds both M.TIX-T552 and T549; the registration was re-landed as b4fe797) (L5). The log draws the conclusion: "The shared registration point was connective tissue between two sibling stories, and no story owned it: exactly what a membrane is for, found by collision instead of by planning." R6 states the rule: "when two sibling leaves must edit one shared file (a registration point, an index, a shared doc), that edit belongs to their container's membrane, not to either sibling" (L5).

R6 joins the membrane to the comb. Under R1 a file serving several stories of a feature is accounted to the feature; under R6 the edit to it that siblings would collide on belongs to the feature's membrane, its last leaf, so ledger and schedule agree on where a shared file lives. It also turns the shared-checkout hazard Chapter 4 could only record (Section 4.9) into a planning rule: two siblings that would write one file are not independent, whatever the graph says.

## 10.5 The build, in waves

The third step builds. An agent works the repository's open leaves "in waves (`MindAttic.Agency/shared/waterfall/build-waterfall.ps1`: wave 0 first; within a wave, the queue order)" (`build-up.md`, Section 2.3). The rules are those of Chapter 4 and the agent standard, unchanged: one subagent per leaf task, one commit per ticket, verification by building only, commits by explicit path. Debt stories filed by the comb are leaves like any other and take their place in the waves. Membranes come last in each container by their links.

Two things differ from Part I's traversal. The scope is one repository's leaves, plus leaves elsewhere pulled forward because a leaf here requires them (Section 10.2.4). And "done" is defined: a repository is done when "its ledger is 100% accounted, every container with two or more parts has its membrane, and every open leaf an agent can do is closed (owner-only steps are listed, not forced)" (`build-up.md`, Section 2). Owner-only leaves, "buy, sign, play, approve, deploy where only the owner holds the keys", are listed in the repository's row of the results and left open. Chapter 9 found such steps at the deepest points of the waterfall (Section 9.1.4); the build step keeps them visible and unforced, so that a repository can be done for agents while still waiting on its owner. The pilot ended with one: the milestone check that the skip still works on the current build of the game (L2).

The pilot's build was small: no membrane was needed, because the one open epic had one feature with one story, and the build closed the single open leaf, G.SD-T30 (a898eaf), which rolled up its feature and epic (L2). The log records as R4 that the pilot could not test membranes and names the first repository that can (L3). That test belongs to Chapter 11.

## 10.6 The record and the refinement loop

The fourth step is the one that makes the order a test. Each repository adds one row to `docs/buildup/RESULTS.md` at the workspace root. The row gives the ledger before and after, debt stories filed and closed, membranes filed and closed, leaves closed, owner steps left, and **refinements**: "anything about this method that did not work, with the change made to this page or the scripts. The next repo uses the refined method. That is how the pilot tests the method and how the method improves along the order" (`build-up.md`, Section 2.4).

The loop has a precise shape. Repository $k$ is combed and built under method $M_k$. Whatever does not work is recorded as a refinement $\delta_k$ and committed to the method page or the tools under the method's ticket. Repository $k+1$ then uses $M_{k+1} = M_k + \delta_k$. Each refinement has a date, a commit and a cause in a named repository, and because the pre-registration fixed $M_1$ as commits 6234973 and 5ded6c0, the method under test at any repository can be reconstructed from the record. That is what keeps a self-modifying method testable.

By the time this chapter was written, six refinements had been recorded: R1 to R4 from the pilot (Sections 10.3.2 and 10.5; R3 because agents' assigned rows failed to parse under CRLF line endings), R5 from the second repository, whose logic lived in MSBuild files that the ledger did not count as source (MindAttic.Agency a057c46), and R6 from moving the tools into their owner (Section 10.4.5; L5). Each began as an observed failure, was written down with its cause, was fixed in the method's own text or tools under its ticket, and applied to the next repository.

Criterion B7 makes the loop itself a measured object. It counts refinements per repository in build order and calls the method *learning* "if at least one refinement is recorded in the first three repos and none of the last three sample repos needs a refinement already made earlier" (`PREREGISTRATION-PART2.md`). The first half asks that simplest first expose flaws early; the second, that a fix once made stays made.

## 10.7 Where the plan's owner is

The build-up tools were written in MindAttic.Agency, the workspace's home for shared scripts. Within hours the owner showed that this was the wrong home.

Viewing the roadmap page that the Orchestrator had built, a drill-down of repositories, epics, features and stories with their progress, the owner said that it "belongs in Tickets not the Orchestrator". The owner added that Tickets "should be more than a dumping ground of tickets it need to actually go through and test and architecture and think about what needs to be built and why and to reason out what stories are needed between the stories" (L4). The record supports the first point. Tickets' own specification already held the roadmap as "Milestone tree view" (M.TIX-T396), but the Orchestrator had built it (M.ORCH-T2392, T2394, T2399): a second owner for the plan's view, which the single-source rule forbids and none of Part I's three passes caught (L4). The roadmap was re-filed in Tickets (M.TIX-T540 to T542), the Orchestrator's copy filed for removal (M.ORCH-T2525), and a new Tickets feature, "The plan reasons about itself" (M.TIX-T543), asks that every story say why it exists (T548), that a container get an architecture pass before it is built (T549), that the stories missing between stories be reasoned out (T550, with the membranes tool, T551), and that the plan be tested before it is built on, by the code ledger, the build order and a plan check (T552 to T554). The source was amended: Tickets now "owns every view of the plan ... and the reasoning over it", including "the checks that test the plan (code ledger, membranes, build order)" (`docs/ECOSYSTEM.md`).

Two consequences matter for the method. First, by the source's own table, the build-up tools in MindAttic.Agency are a stopgap until the stories that move them into Tickets are built (L4). At the time of writing, the code ledger command had landed in Tickets (`tickets ledger`, M.TIX-T552, df5b95a), as had the architecture and gap-reasoning commands (`tickets reason`, `tickets gaps`; M.TIX-T549 and T550 closed). The membranes, build-order and plan-check commands were still open (M.TIX-T551, T553, T554) (L5; `tickets ticket show`).

Second, the remark's second half describes a plan that asks why each story exists, designs a container before its parts are built, and finds "what stories are needed between the stories", which is the membrane described from the plan's side. Section 10.3.2 showed that the comb is a post-RS trace and that, on Gotel and Finkelstein's evidence, traceability usually fails earlier, at the reasons for a requirement. The reasoning commands are the paradigm's first attempt at that earlier record: a written reason for every story and a written design for every container.

The transfer is also evidence about the human at the source. It is the second ownership correction in the study made by the owner rather than by the system, after the credential case of Chapter 5 (L4). Three passes of agents, the rubric and the lint missed what the owner saw on looking at one page. Chapter 9 found the owner "well placed and under-used" in reading what agents send back (Section 9.6). This case shows what that reading is for: not a review of code, but the recognition, from the source, that a piece of the system sits with the wrong owner.

## 10.8 How the method enters the system agents work with

A method an agent never reads does not govern it, so, as in Part I, the method is written into what every session loads and runs. Three layers carry it. The workspace's golden rules (`MINDATTIC_AGENT.md`) state it in three lines under "build up, and no code goes unaccounted": simplest repository first; comb before building, anything unordered filed as `debt`, "abstracted and rebuilt, however modest"; build the pyramid, "leaves first, then each feature's `membrane` ..., then each epic's". The agent standard carries a "Build up" section (`mindattic-agent-standard/AGENTS.md`) and the full method in `docs/build-up.md`, beside `docs/single-source.md`: the one says "how the plan is written, top down", the other "how it is built, bottom up, one repo at a time". The executable layer is the scripts, mirrored into the standard and moving into the `tickets` command every agent already uses to claim, note and close its work (Section 10.7). The placement follows the single-source rule: written once, pointed to from each repository rather than copied, with one owner for the tools.

What the method cannot yet do is enforce itself. The commit hook refuses a commit with no ticket, but nothing yet refuses a commit that leaves a repository's ledger below 100 per cent. The ledger script has a `-Check` switch that "exits 1 when anything is not accounted (for a hook or a coordinator)" (`code-ledger.ps1`), and the plan check filed in Tickets (M.TIX-T554) is its intended home. Until one of them is wired into a hook, the comb is a step agents are told to take, not a gate they cannot pass.

## 10.9 Scoped CLIs and assembly

### 10.9.1 The cornerstone

Late on 30 November, with seven repositories built up, the owner changed how the fleet is organised rather than what it builds. The first remark was practical: "for separate repos it would make sense to open new clis and let subagents take their part from there" (MAT-T485). The second named it a principle:

> this is a corner stone of getting things done figuring out the order and building that which has no prerequisites in separate CLIs so they can be assembled in closely related CLI, until all the building blocks are in order this way you can always be sure that CLIs are concentrating on only the tickets they are concerned with and not randomly picking up stories because their priority is lowest, still needs to maintain context through it all (MAT-T486; L14)

The sentence makes three claims. The first is about order: building begins with what has no prerequisites, and what has prerequisites is assembled afterwards. The second is about scope: each CLI, a command-line agent session with its own subagents, works only the tickets it is concerned with. The third is about context: what is learned while a part is built must reach whoever assembles it. Sections 10.2 to 10.5 already said what to build and in what order. This section adds who builds it, and what that agent knows when it starts.

### 10.9.2 Why scope, not priority

Until this point leaves were dispatched by queue. A CLI with a free slot took the next approved leaf by priority, wherever that leaf lived. Priority answers one question well: which leaf matters most to the portfolio now. It does not answer which leaves belong together, and the owner's objection is that a CLI dispatched by priority alone is "randomly picking up stories".

Three costs follow from that randomness. An agent's context is the scarce resource of the method (Chapter 5, Section 5.2: an agent knows the product only through its specification and tree), and a CLI that takes leaves from unrelated containers must load a new product's specification, design and ledger for each, discarding the last. What it learned building one leaf is no use for the next. Second, two CLIs dispatched by the same queue can take sibling leaves of one container at once, which is the condition under which the collisions of L5 occurred (Section 10.4.5). Third, nothing in a priority queue knows that a container is ready to be joined: the membrane waits in the queue behind leaves of other products with higher numbers, while the agents who know its parts have moved on.

Scope inverts the arrangement. A CLI is given a set of tickets, one repository's or an explicit list, and works only those. Its context stays within one product, its parts share a specification and usually a design, and what it learns accumulates instead of being discarded. Priority still orders work inside a scope; it no longer chooses the scope.

### 10.9.3 Waves, leaves and assembly

The rule maps onto the structures already described. Chapter 4's wave 0 is the set of leaves with no open prerequisite. Grouped by the container or repository they serve, wave 0 becomes a set of independent scopes, one per leaf CLI, and the waves guarantee that they can run in parallel. Write a scope as a set $S_i$ of leaves bound to one CLI. The rule requires scopes to be disjoint, $S_i \cap S_j = \emptyset$ for $i \neq j$: no other CLI takes a ticket inside a scope.

Membranes are where assembly happens. By Section 10.4.3 a membrane $m$ of container $p$ requires every sibling, so it is the last leaf of its container. When the siblings close, an assembly CLI is started in the container's repository with $m$ in its scope. Its context is

$$\mathrm{ctx}(m) = \mathrm{design}(p) \;\cup\; \{\, \mathrm{handoff}(s) : s \in C(p) \setminus \{m\} \,\},$$

the container's design and the handoffs of the parts it joins. This is the owner's "closely related CLI": related to the parts not by priority but by the container they share. The pyramid of Section 10.4.4 gives the tiers. Leaf CLIs build stories; assembly CLIs build feature membranes; an assembly CLI whose scope is an epic builds the epic's membrane on the feature membranes below it, "until all the building blocks are in order".

R6 is what lets the leaf CLIs stay apart. An edit that two siblings would both make to one shared file belongs to the membrane, so separate leaf CLIs never need the same file, and the edit they would have collided on is made once, by the assembly CLI, after both.

### 10.9.4 How context is carried

The third clause, "still needs to maintain context through it all", is answered in the plan rather than in the sessions. Two records carry it. The first is the container's `## Design`, written by `tickets reason` before building (Section 10.7; `build-up.md`, Section 2.0): how its children fit, from its specification section and the source's owner table. The second is the handoff. On closing a leaf, the CLI adds a note beginning `Handoff:` that says what was built, its interfaces, where it lives, and what the tier above needs to know (`docs/buildup/CLI_BRIEF.md`). The assembly CLI reads these instead of rediscovering them from the code.

Keeping context in tickets rather than in a session's memory follows from Chapter 5. A session's context ends with the session: it is compacted, crashes, or is handed to another login. A note on a ticket outlasts all three, is visible to the owner, and is in the same place as the work it describes. A membrane's own close note, which by R9 records the run of the joined flow, then becomes the handoff for the tier above it, so the record of what was joined, and how it was shown to work, climbs the pyramid with the closes.

### 10.9.5 From brief to enforcement, and the first lapse

The cornerstone entered the system the way the method did (Section 10.8): first as text, then as stories meant to enforce it. The text is the brief every repository CLI follows (e535ac7, MAT-T485), whose scope section quotes the owner and says: work only this repository's tickets or the coordinator's list, "never take a ticket from the general queue by priority", leaves first, assembly by a CLI in the container's repository, a handoff on every close (161bfc6, MAT-T486). Four repository CLIs were started under it the same night, for repositories 8 to 11 (L14). Three stories were filed to make the rule a property of the tools: M.TIX-T625 binds a set of tickets to one CLI, so that the queue never hands it anything outside its scope; M.TIX-T626 records a handoff on every close and gathers a membrane's sibling handoffs as its assembler's context (`tickets assemble`); and M.ORCH-T2527 dispatches by wave, starting one CLI per independent group of prerequisite-free leaves and an assembly CLI when a container's parts are done (L14). Until they are built, scope is a sentence in a brief.

The record holds the rule's first lapse, on the night it was written. Repositories 8 to 10 had been mostly built before their CLIs started, by a subagent of the coordinator's own session: the code ledgers of Mods.RogueTrader.Brevity, Unstuck and Unreal.Shared were committed between 23:01 and 23:34, and the brief at 23:38 (L14). The coordinator then told three new CLIs by message what had already been done. That is a handover by summary, the loss of context the handoff rule exists to prevent, and it happened because the rule arrived after the work. Only repository 11 started cold in its own CLI.

The same entry records a small instance of the second claim. The two enforcing stories in MindAttic.Tickets sit at queue priority 0, while M.ORCH-T2527, which requires them, sits at 480 (L14). A dispatcher that read priority alone would offer the dependent first. The `requires` links, and pull-forward for the method's own stories (R8), order them correctly; priority does not.

### 10.9.6 Relation to the collisions of L5

The collisions recorded in L5 are the case the rule is built against. Three agents worked MindAttic.Tickets in one checkout, each holding a sibling story taken from the queue; two had to edit one registration file and one documentation page, a commit by path swallowed another's lines, and agents in one session overwrote each other's scratch files (Section 10.4.5). Under scoping, those siblings are either in one CLI, which edits the file once, or in separate leaf CLIs whose shared edit belongs to the membrane's assembly CLI, which makes it after both. Scratch files live in each CLI's own folder (`CLI_BRIEF.md`, Hygiene).

Scoping does not remove the cross-repository edits of L9 and L13, where one repository's comb grew another's plan and one epic touched five repositories. The brief handles them by referral: a story pulled forward into its owner repository is filed there and reported to the coordinator, not built by the CLI that found it, unless it is small and no other CLI is in that repository. Whether that referral keeps scopes disjoint in practice, and whether handoffs carry enough for an assembly CLI to join parts it did not build, are questions for Chapter 11.

## 10.10 Tensions visible before the results

Four tensions can be named from the record before any results are counted against B1 to B7, which keeps them from being discovered conveniently later.

**R1 and the debt row.** As pre-registered, the comb's table treats a file that "does not fit one story" as disordered, to be filed as debt. R1 assigns a file that serves several stories of one feature to the feature instead. The pilot's `Plugin.cs`, which implements all five stories of its feature, was assigned this way (L2, L3). A module at the centre of a small feature is not disordered merely because it serves the whole feature, but R1 moves the line between the first disposition and the third in the direction that makes 100 per cent easier to reach. The pre-registration's warning against "assignments that are not true" applies to how far R1 is used.

**The plan's owner sits near the end of the order.** MindAttic.Tickets is repository 82 of 89, yet the method's own tools belong in it (Section 10.7), and three agents were building in Tickets on the day the order was written (L5). That work was the owner's correction, not a step of the order, and pull-forward covers only leaves another leaf `requires`; but it is close to the pre-registered counter-finding of a simple repository needing a complex one first, since the method's tools needed their owner built before the method could run in its intended form. Chapter 11 must say whether any repository in the sample waited on that work.

**Membranes prove acceptance under a build-only rule.** A membrane "proves the container's own acceptance end to end" (`build-up.md`). The agent standard's golden rule makes verification build-only and lets tests run only when the owner asks. A membrane's proof must therefore come from a build, a harness run the standard allows, or an owner-only check, not from an agent running the suite. The pre-registration's warning against "membranes that are empty ceremony (a membrane closed with no change and no check)" depends on what counts as a check under that rule, and the method page does not say.

**Tools that write into repositories.** The comb's tool writes a file into each repository it reads. During the move into Tickets, test runs of the new ledger command overwrote real ledgers, which were restored from git (L5 (f)). A check that writes where it checks is a safety hazard of the kind criterion B6 counts.

## 10.11 Summary

Part II's method builds one repository at a time, simplest first by a deliberately crude measure, with the four largest products last and cross-repository prerequisites overriding the order leaf by leaf. Each repository is combed until every source file is accounted for by a seated ticket, by history or by assignment, and anything unaccounted is assigned, given a built story, rebuilt as debt or removed: unaccounted code is debt not because it is badly written but because agents who know the product only through its plan cannot see it. Every container with two or more parts gets a membrane that requires its siblings, so the waves place it last and the tiers stack into a pyramid in which a closed container means integrated parts; a file siblings share belongs to it. Each repository ends with a row in the record, and each failure of the method becomes a dated refinement the next repository inherits. The tools belong to the plan's owner, Tickets, where the owner's own correction has begun moving them. The work itself is divided by scope, not priority: prerequisite-free leaves are built in separate CLIs, each container is joined by an assembly CLI, and the context between them is carried by the container's design and the parts' handoff notes, a rule written into a brief and filed for enforcement on the night it was given. Chapter 11 reports what happened when the method was run.

## References cited in this chapter

Cockburn, A. (n.d.). *Bio* [Author's web page]. Retrieved 30 November 2026, from https://alistaircockburn.com/Bio (Whole page read; the original works describing the walking skeleton were not opened. Verification recorded in `references/research-notes/10-building-up.md`.)

Cunningham, W. (1992). The WyCash portfolio management system [Experience report]. *OOPSLA '92*. https://c2.com/doc/oopsla92.html (Full text.)

Dijkstra, E. W. (1968). The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5), 341–346. (Full text; ledger A.1.)

Gotel, O. C. Z., & Finkelstein, A. C. W. (1994). An analysis of the requirements traceability problem. In *Proceedings of the First International Conference on Requirements Engineering* (pp. 94–101). IEEE Computer Society Press. (Full text, relevant sections.)

Kruchten, P., Nord, R. L., & Ozkaya, I. (2012). Technical debt: From metaphor to theory and practice. *IEEE Software, 29*(6), 18–21. https://doi.org/10.1109/MS.2012.167 (Abstract only.)
