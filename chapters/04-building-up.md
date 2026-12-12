# Chapter 4: Building Up, and the Joints Between Parts

Chapter 3 described how NHA writes a product down from the vision. This chapter describes how the product is built back up from its leaves: the order in which work units are taken, the waves within them, the comb that accounts for every file, the membranes that join finished parts, the pyramid order in which tiers close, the scoped agents and handoffs that carry context between tiers, and the evidence each kind of work must leave. Section 4.5 states the method's central claim, that this arrangement is a plan-driven cascade with agile, iterative work confined to the joints, and sets out why the method is designed so that the pivot at a joint does not interrupt the cascade.

## 4.1 Waves and roll-up

The tree and the requires relation are two structures over one set of tickets. The tree says what must be done and what it adds up to; the requires relation says what must wait for what. Building is driven by the second and recorded in the first.

**Requirements on containers.** A requirement on a container stands for requirements on all of its open leaves, because a container is done only when they are. A requirement from an item to its own ancestor, or from an ancestor to one of its own descendants, orders siblings within one subtree; it is not a dependency of the whole subtree on itself. Both readings matter in practice: the first instrument built for this method treated an ancestor's link to its own descendant as a dependency of every leaf beneath the ancestor, and so reported 173 cycles that did not exist (Section 8.1.3). The converse hazard is a cycle that exists only when the two levels are combined: a feature that requires another feature as a whole, while a story inside the second requires a story inside the first. Each link is acyclic at its own level; together they loop. An instrument for the method must expand container requirements to leaves before it checks for cycles.

**Waves.** Let $R(t)$ be the set of open leaves that leaf $t$ must wait for, after container requirements are expanded. The wave of a leaf is

$$w(t) = \begin{cases} 0 & \text{if } R(t) = \varnothing,\\ 1 + \max_{u \in R(t)} w(u) & \text{otherwise.}\end{cases}$$

This is a layering of the directed acyclic graph by longest path from its sources, a refinement of topological sorting (Kahn, 1962). Every leaf in one wave can be worked in parallel, in any work unit, by any agent, because none waits on another in the same wave. The sequence of waves is the *waterfall*: every open leaf in the portfolio, in an order in which it can be built.

**Roll-up.** Only leaves are worked. When the last child of a container closes, the container closes, and so on up the tree. Covering (Section 3.4.3) is what makes the roll-up sound: if a parent's children were chosen so that finishing them makes the parent true, closing the parent when they close requires no further judgement. NHA adds one condition to roll-up, the pyramid order of Section 4.4.3: a container of two or more parts does not roll up unless one of its parts is its membrane.

## 4.2 The order of work units

A portfolio is built one work unit at a time (in software, typically one repository), in order of increasing complexity. Complexity is measured mechanically, for example as thousands of lines of tracked source (the code the comb must account for) plus the number of open leaves (the work still to build), so that the order is fixed before building starts and cannot be fitted to results. The first unit is the pilot, which tests the method itself. The largest products are pinned to the end of the order, on the hypothesis that they gain most from a method refined on the units before them; the evaluation did not reach them (Section 1.7).

The simplest-first order is a default, not a law, and one rule overrides it. **Pull forward**: when a leaf in one unit requires a leaf in another, the required leaf is built first, wherever its unit sits in the order. The same applies to any work the method itself requires (its tools and its views of the plan): that work is built first, in the product that owns it. Pulling forward lets the shared platform be built as products need it rather than all at once, and it makes explicit the one way a simple unit can depend on a complex one. Every pull forward is recorded, because each is a small counter-example to the order (Section 8.2.1 reports how often the order bent).

Each unit then passes through the same steps: *reason* (the design and gap passes of Section 3.6), *comb*, *membranes*, *build*, and *record*. Where the machine that hosts the agents cannot spare the resources to build, the steps split into a plan phase (reason, comb, membranes and plan check, which need only reads and ticket operations) and a build phase (debt, leaves and membranes, which need compilers, engines and browsers), so that the order keeps moving and the code stays accounted for while building waits (Section 5.6).

## 4.3 The comb: every file accounted for

### 4.3.1 The ledger

The comb is the step that makes the plan and the code agree. For a work unit with tracked source files $F$, a ledger assigns to each file the ticket in the unit's tree that accounts for it, $\ell : F \rightharpoonup T$. A file is *accounted* when $\ell(f)$ is defined and $\ell(f)$ is a seated ticket of the unit's own tree that is not closed as won't do. The comb is complete when

$$\frac{|\{f \in F : f \text{ accounted}\}|}{|F|} = 1.$$

A ledger may be seeded from history, by crediting each file to the ticket named in the commits that touched it. NHA treats such a credit as a claim, not an account (Section 5.1): the comb reads every file and either confirms the credit or replaces it with an assignment whose reason is stated.

What counts as a source file is itself a decision. A pattern that misses a product's real code (build-kit files, static pages, a game modification's install layout, a plug-in's own source inside a folder the pattern treats as vendored) produces a ledger that reads complete while the product is invisible to it. The comb therefore states the tool's count beside the count obtained by reading whenever they differ.

### 4.3.2 What the comb does with each file

Each file that is not yet accounted falls into one of five cases:

| The file is... | The comb... |
|---|---|
| Part of a behaviour a seated story already covers | assigns it to that story |
| A behaviour the product should keep, but no story covers it | files the missing story as already built, adds it to the specification, and assigns the file to it |
| Disordered: it mixes concerns, duplicates something, re-implements a shared concern, or does not fit one story | files a *debt* story, "abstract and rebuild" the behaviour, under the feature it belongs to, and assigns the file to it |
| Not wanted: dead, superseded or outside the specification | files a removal task, labelled debt, and assigns the file to it |
| Generated, vendored or data | assigns it to the unit's tooling story with a note, or adds the pattern to the vendor rule |

No file is too small for the comb. The rule that settles most borderline cases is **one reason to change**: a file may be assigned to the lowest ticket covering everything it serves only if everything it serves sits under that ticket and the file has one reason to change. A file serving stories in two features, or mixing two concerns, is debt however small, unless it is the composition root that joins those features, in which case it is recorded as their container's built membrane (Section 4.4.4). After a debt story moves code, the rows it assigned return to the feature that owns the behaviour, and the debt keeps only the files it created.

The comb is the step where NHA meets technical debt. Cunningham (1992), who introduced the metaphor, wrote that "shipping first time code is like going into debt", that a little debt speeds development "so long as it is paid back promptly with a rewrite", and that whole organisations can be brought to a standstill "under the debt load of an unconsolidated implementation". The term has since come to cover a wide range of phenomena (Kruchten et al., 2012, abstract). The comb is designed to make the debt enumerable: every unaccounted or disordered file becomes a ticket with an owner and a place in the waves, rather than a judgement about the codebase as a whole.

## 4.4 Membranes: the connective tissue

### 4.4.1 Definition

A **membrane** is the one story, per container of two or more parts, whose work is to make the parts work as one. It wires the siblings together (state they share, events they pass, data one hands the next, the single flow a user takes through them) and proves the container's own acceptance end to end. Structurally, a membrane is a story labelled as such, part of its container, and it requires every sibling:

$$m \in C(p), \quad \forall s \in C(p) \setminus \{m\} : m \rightarrow s.$$

So the membrane is the last leaf of its container, by the same wave rule that orders every other leaf, and the container closes when the membrane does. A container with a single part needs no membrane: its part is its acceptance. The agent that builds a membrane first rewrites the membrane's summary to say which parts meet and how.

### 4.4.2 Why membranes are needed

Covering (Section 3.4.3) says that finishing the children makes the parent true. It is a property of how the children were chosen, and it is assumed, not checked, when a parent rolls up. But the children of a container are chosen before any of them is built, and the plan cannot be expected to name every interaction its parts will turn out to have. Two sibling stories may both need to edit one registration point; a leaf may widen an input that its sibling consumes; two features may share state that neither owns. In each case each sibling can be done, correctly, and the container still not work. The membrane is the place where that residue is built and where covering is checked rather than assumed. Erol et al. (1994, p. 1128) located the corresponding difficulty in hierarchical task network planning, concluding that "handling interactions among non-primitive tasks is the most difficult part"; the membrane places that work at one point per container.

The requirements-traceability literature frames the underlying need. Gotel and Finkelstein (1994) define requirements traceability as the ability to follow the life of a requirement forwards and backwards, "through all periods of on-going refinement and iteration". A container's acceptance is such a requirement, and a roll-up that closes it on its children alone leaves no trace from the acceptance to evidence that it holds. The membrane's design note and recorded run are intended to be that trace, written where the parts meet.

### 4.4.3 The pyramid order

Membranes stack. A feature's membrane joins its stories. An epic's membrane joins its features, and so requires their membranes. A milestone's acceptance checks join its epics. Each tier is built only on the tier below it, so that the finished product is a pyramid in which every level has been proven to work as one before the level above it is built on it.

The pyramid order is a constraint on closing: no container of two or more parts closes before its membrane, and no membrane closes before any of its siblings. The requires links make the second half automatic. The first half needs a guard in the tool that performs roll-ups, because a container whose last ordinary part closes before its membrane has been filed would otherwise roll up on that part alone. The guard refuses the roll-up and reports the missing membrane. The evaluation measures this constraint directly (criterion B4, Section 7.4), and the sample missed it: two containers closed before their membranes at the primary measurement and four at the re-measure (Section 8.2).

### 4.4.4 Built membranes

Not every joint is new work. A product that already exists has composition roots (an entry point, a registration file, a shared configuration) that join its features. The comb records such a file as its container's *built membrane*: a membrane story filed as already closed, naming the file and the parts it joins. Where a composition root joins several epics and no ticket sits above an epic, it is recorded under the core epic, naming every epic it joins. Debt found under a closed container is filed under it without reopening it, because reopening would cascade new membranes onto built work.

### 4.4.5 Recognising joints during the flow

Membranes are filed in two ways. Before building, a tool lists every open container of two or more parts that has no membrane and files a skeleton membrane for each, for approval. During building, joints that the plan did not name are recognised as they surface: when a leaf turns out to need another leaf's output, or two siblings turn out to share state, or a run of one leaf exposes a defect in a sibling. Each is handled the same way: a requires link between the leaves that are actually ordered, and the joining work placed in the container's membrane (or in a new leaf), never inside one of the siblings. An edit that two sibling leaves must both make to one shared file belongs to their membrane for the same reason.

The membrane's evidence is the build plus one recorded run of the joined flow that is not a test suite: the application launched, the command-line tool run on real input, the published artefact checked, the documents cross-read so that every link resolves and every code reference names real source. The run is written in the membrane's close note. Where only the Visionary can make the run (it needs a game, paid access or hardware the Visionary holds), the membrane stays open as a Visionary step with the exact run written down. A membrane closed with no change and no recorded run is empty ceremony, and the evaluation counts it as such.

## 4.5 The central claim: a waterfall body with two agile pivots

The method's central claim can now be stated precisely. In NHA, an epic is executed mostly as a plan-driven cascade, and it pivots to iterative, discovery-driven work at only two places: at the joints between its parts that neither the plan nor the coding flow had surfaced (the membrane), and at a change the Visionary introduces while the build is under way (change intake, Section 4.6). The method is designed so that the cascade is not abandoned to make either pivot: a membrane is scheduled by the dependency rule like any other leaf, and a change is decomposed into the plan's own units before work resumes where it left off.

**The waterfall body.** Everything above the leaves is fixed in advance: the vision, the complete specification, the tree, and the requirements between leaves. The leaves are built in waves by agents that do not need to discuss their work with each other, because each works from a written ticket in a known order. This is the plan-driven half, and it is a waterfall in the sense Royce (1970) described: a whole system documented before it is built, with iteration expected between adjacent steps but not across remote ones (Section 2.2.1).

**The agile joints.** The membrane is where the method admits that the plan is incomplete. A joint discovered during building is not treated as a failure of the plan to be corrected by replanning; it is an expected residue, recorded as a membrane, built iteratively (design from the parts' handoffs, build, run the joined flow, fix what the run shows, run again), and closed only on evidence. Within a membrane, work proceeds in short cycles judged by working software, following the agile principle that "working software is the primary measure of progress" (Beck et al., 2001, principle 7); outside it, work proceeds by plan.

**Why the pivot is designed not to interrupt the cascade.** Three properties of the method are meant to keep the joint from stalling the flow. First, a membrane requires every sibling, so it is scheduled after them by the same rule that orders every other leaf: recognising a joint adds a ticket at the end of its container's subtree, not a stop in the middle of it. Second, the joint's work belongs to the membrane, not to any sibling, so a building agent that discovers a joint does not widen its own leaf; it records the joint and finishes the leaf it was given. Third, a membrane is scoped to its container, so iteration at one joint does not reopen siblings elsewhere: a defect a membrane run finds in a closed leaf is fixed under the membrane as joining work, and a defect found before the membrane exists is filed as its own fix leaf (Section 5.2). These are properties of the design; whether they hold in practice is a question for the evaluation.

**What the claim does not say.** The claim is not that the plan is right, nor that joints are rare. It is the hypothesis that joints are local: that the interactions a plan misses are, for the most part, between siblings of one container, and can be repaired where those siblings meet without revising the plan above them. If that is false, membranes will keep reaching upward, reopening containers and revising specifications, and the cascade will in effect be replanned at every tier. Chapter 8 reports what the evaluation can say about this, and Chapter 9 weighs it against the literature on hybrid processes, which reports that most surveyed companies use hybrid methods (Klünder et al., 2019, abstract) and that most such combinations take a traditional process as the framework with agile practices inside it (Kuhrmann et al., 2017, abstract).

## 4.6 Change intake: stop, decompose, resume

Membranes cover the gaps that building surfaces. The second pivot covers the changes the Visionary introduces. The method's goal, in the words of the Visionary of the case, is "a 100% working system of building that allows a Visionary to direct and the LLM to code and no room for miscommunication because it was all built with the end goal in mind and if something needs to be added, it stops breaks things down into the correct lego pieces again and resumes where it left off, adding any tickets that need to be created to respond to gaps in the initial logic." Change intake is the mechanism that statement describes. It has four steps.

**Place the change against the source.** A change that arrives during building is first read against the vision document and the affected product's specification. The question is not yet how to build it but whether it fits the vision as written, and where in the hierarchy it belongs: a new outcome (an epic), a new capability under an existing outcome (a feature), a new behaviour (a story), or a correction to something already planned.

**A change that conflicts goes back as one question.** If the change conflicts with the vision, or the vision does not settle where it belongs, it is returned to the Visionary as one precise question, stating the conflict and the alternatives, and it is never resolved by an agent's guess. This is the step meant to leave no room for miscommunication. We hypothesise that an agent's interpretation is the main path by which an instruction is misread into the plan, and that replacing interpretation with a question wherever the source does not decide closes that path; the case provides no measurement of either.

**A change that fits is decomposed into the plan's own units.** The change is broken down by the same rubric as the original plan (Chapter 3): epics, features, stories and tasks, each as abstract as it can be, seated in the tree and mirrored in the specification. The decomposition also looks sideways: where the change reveals a gap in the initial logic (a joint the original plan did not name, a prerequisite it did not record), the gap is filed as a ticket, a membrane or a requires link, exactly as a gap found by building would be.

**The order is restamped and work resumes.** The new leaves and links change the dependency graph, so the waves are recomputed. Leaves in flight finish under their own scopes; leaves that the change makes wait are held by their new requires links rather than stopped by hand; and every agent resumes from the handoffs and the tree, which now include the change, rather than from a summary of it.

Change intake and the membrane are the method's two agile pivots. Both admit that the plan is incomplete, and both repair the incompleteness in the plan's own terms (tickets, links and membranes) rather than by replanning from the top or by letting a building agent widen its leaf. The difference is where the incompleteness comes from: the membrane handles what the build surfaces, and change intake handles what the Visionary adds. Of the two, the membrane is the one the evaluation measured. Change intake is specified here as the step that completes the system; in the case it is being built as a feature of the ticket system and has no results yet (Sections 7.2 and 11.2).

## 4.7 Scoped agents, handoffs and assembly

Building agents in NHA are bound to scopes, not to the queue. A building agent receives one work unit or an explicit list of tickets, and works only those. It never takes the next ticket by priority from the general queue, because the general queue mixes siblings that share files and containers whose parts are still being built, and in the case agents that took sibling stories by priority in one shared checkout collided on the files their stories shared (Section 5.4).

Within a scope, prerequisite-free leaves are built by separate agents in parallel, provided their files are disjoint and their requires links are set before dispatch. When a leaf closes, its agent writes a handoff note: what was built, its interfaces, where it lives, and what the tier above needs. When every part of a container has closed, an assembly agent scoped to the container's unit reads the container's design (from the design pass) and its parts' handoffs, builds the membrane, proves the joined flow and closes it. The handoff notes are the method's means of carrying context between tiers, in place of a summary passed by message; that such a summary loses detail at each transfer is an assumption of the method, not a measured result.

Binding agents to scopes is enforced, not requested. The ticket system keeps a scope table (which agent may take which tickets); the queue and any automatic allocation leave out tickets scoped to another agent; a claim from a session that no longer exists lapses; and a claim from an agent working in a different unit's window is refused. Agents in one session write scratch files only to their own folders.

## 4.8 Evidence proportionate to the claim

NHA asks every leaf to leave evidence, and it grades the evidence by what the leaf claims. A leaf that adds code that compiles and does not claim a behaviour is verified by its build. A static page, which has no build, is verified by a measured render: screenshots compared before and after, overflow measured. A refactor that claims "no change in behaviour" is verified by running the previous and the new version on the same input and comparing outputs, not by asserting it. A refactor of user-interface code is verified by a run that exercises the moved behaviour, or the gap is named as a step for the Visionary. Where no compiler exists for the language on the machine, a build check is a parse, an undefined-name pass and a lost-line comparison, with a negative control that proves the parser rejects broken input. A membrane is verified by a recorded joined run. And a run that only the Visionary can make (play the game, make the paid call) is left as a Visionary step with the exact run written down.

The test suite is deliberately not the default evidence: it is run when the Visionary asks for it. The reasons given are cost and independence. A test suite is written by the same agents whose work it checks, and runs in seconds whether or not it covers the joint; a recorded run of the joined flow is cheap to read, and the method assumes it is harder to satisfy without the behaviour being present. Section 5.3 states this as a principle, and Section 8.2.6 reports defects that runs found and builds and tests had not; the case offers no comparison of how many defects each kind of evidence missed.

## 4.9 Safeguards the tooling enforces

The method's working assumption is that a rule stated only in a brief does not bind an agent that did not read the brief, so that a method executed by agents depends on the rules its tools enforce. NHA's instantiation therefore moves its rules into the tools as they are found, and a lesson met while building one unit becomes a rule in the brief, then a story in the product that owns the tool, then a constraint enforced for every unit after it. The safeguards, stated generally, are:

- **Roll-up guard:** a container of two or more parts does not close unless one part is its membrane, and it does not close while its own requires links are open.
- **Scope table:** tickets are bound to agents; the queue does not offer them to others.
- **Claim hygiene:** a claim names its agent and session, lapses when the session ends, and is refused outside the agent's own unit.
- **Plan check:** a deterministic gate between planning and building (Section 3.6).
- **Read-back:** every filed ticket's labels, links and approval are read back before the commit that records them.
- **Commit by path:** an agent commits only the files of its own ticket, by path, with the ticket's identifier in the subject; it never stashes, resets or discards another agent's work in a shared checkout.
- **Tools never write into what they measure:** measurement and plan checks write to a scratch location or compute in memory; only the unit's own build-up step writes its ledger.
- **Verified install:** a change to a tool every agent runs is not done until the installed tool has been run and shown to have it; the installer verifies its own swap.

The last safeguard was added after the evaluation's primary measurement traced two of its misses to a guard that had been built but not installed (Sections 5.5 and 8.2.5).

## 4.10 Recording and refining

Each completed unit adds a results row and enters every refinement it forced, numbered, in the refinement log. A refinement is anything about the method that did not work in that unit, together with the change made to the method page or the tools. The next unit uses the refined method. This is how the pilot tests the method and how the method is meant to improve along the order. It is also a risk to the evaluation, because the method under test is not fixed while it is measured; Chapter 7 says how the pre-registration handles that, and Chapter 10 counts the cost.

## 4.11 Summary

Building up in NHA takes work units simplest first, pulling forward what another unit or the method itself requires. Within a unit, the comb accounts for every file against the tree and turns disorder into debt tickets; leaves are built in waves by agents bound to scopes; each container's joint is built and proven by an assembly agent as its membrane; and tiers close in pyramid order, guarded by the tool that performs roll-ups. Evidence is proportionate to the claim, and a membrane closes only on a recorded joined run. A change the Visionary introduces is placed against the vision, returned as one question if it conflicts, decomposed into the plan's units if it fits, and the build resumes from its handoffs. The result is designed as a cascade that follows the plan for most of its length and iterates only where finished parts meet and where the Visionary changes the plan; Chapter 8 reports that, at the primary measurement, the sample met the comb's bar and missed the bars for debt, membrane coverage and pyramid order. Chapter 5 states the principles that the method's refinements converged on.
