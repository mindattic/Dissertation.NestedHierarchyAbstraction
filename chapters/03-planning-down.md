# Chapter 3: Nested Hierarchy Abstraction, Planning Down

This chapter and the next define Nested Hierarchy Abstraction (NHA) as a method, independently of any one set of tools. This chapter covers the half that runs from the vision down: the roles, the artefacts, the hierarchy and the conditions that make it well formed, and the passes that reason about the plan before anything is built on it. Chapter 4 covers the half that runs from the leaves up, including the membrane, the method's agile joint. Chapter 5 states the principles that govern both halves, and Chapter 6 shows that the hierarchy has the same shape at every level. The instantiation in which the method was measured, with its particular ticket system, agents and repositories, is described only in Chapter 7, and the concepts below are deliberately stated in terms of roles and artefacts ("a ticket system", "the vision document", "an orchestrating agent") so that they can be carried to another setting.

## 3.1 The method in one page

NHA rests on one premise and one hypothesis. The premise is that a language-model agent keeps nothing between sessions except what is written down, and does what its brief says rather than what its author meant (Chapter 1); it is assumed further, and not tested here, that such agents can carry out most well-specified units of software work. The hypothesis is that, if the whole product is written down once as a hierarchy of maximally abstract descriptions flowing from one vision, most of the work can then be executed as a plan-driven cascade by agents, and the human can stay at the top, as the *Visionary*, rather than descend into the code.

The method has two directions. **Vision down**: the Visionary writes the vision once; each product's specification states the whole finished product; the specification is mirrored one to one in a tree of epics, features, stories and tasks; and the plan is reasoned about (its design, its gaps, its completeness) before it is built on. **Build up**: work units are taken in order of increasing complexity; within each, every piece of existing code is accounted for against the tree; the leaves are built in dependency waves; and the joints between finished sibling parts, the *membranes*, are built and proven last, tier by tier, so that each container closes on evidence that its parts work as one.

The method's central claim is about the relation between those two directions. The descending plan is a waterfall in the strict sense: the whole product is on paper before it is built, and most of the building follows the paper. But a plan written in advance cannot be expected to name every joint between its parts. NHA therefore pivots to iterative, discovery-driven work at two places only, and is designed to do so without abandoning the cascade. The first is the joint: a joint discovered during building becomes a membrane ticket that requires the parts it joins, so it is scheduled after them by the same dependency rule that orders everything else. The second is change: a change the Visionary introduces mid-build stops the affected work, is placed against the vision (and returned to the Visionary as one precise question if it conflicts), is decomposed into the plan's own units with the gaps it reveals filed as tickets, and the build resumes from where it left off. The bulk of each epic is plan-driven; the gaps that neither the plan nor the coding flow had surfaced, and the changes the Visionary adds, are handled as they arrive. Sections 4.5 and 4.6 develop this claim, and Chapters 8 and 9 test what can be tested of it.

## 3.2 Roles

NHA distinguishes four roles. They are roles, not people or programs: one person or one agent session may hold more than one, and the evaluation in Chapter 7 records which actor held which role in the case.

**The Visionary.** The Visionary is the architect in charge of the finished product, epic or feature, and the one human the method keeps in the loop. The Visionary owns the vision document, the single source from which every plan descends, and is its only editor. The Visionary signs off what the method routes to a person: milestones and their acceptance; decisions the plan cannot settle from the source, such as whether to fold a single-feature epic into its feature or to plan it further, or when to move a shared dependency to a new version; purchases, accounts and keys; and the runs that only a person can make, such as playing a game or making a paid call. The Visionary does not choose files, commands or implementations. The autonomy measures of the evaluation count the Visionary's hands: a unit of work is autonomous if it finished without them, other than for the steps reserved to the role. The subtitle of this dissertation, *Vision Down, Build Up*, names the two directions of the method from the Visionary's position: the vision descends from the Visionary, and the product is built back up to meet it.

**The orchestrating agent.** One agent session holds the plan for the Visionary between sessions. It turns the Visionary's words into specifications and briefs, files and links tickets, sets the order of work units, dispatches scoped building agents, records results, and decides questions that the vision settles, recording each decision where the Visionary can read and reverse it. It is the first translator of the vision. Because nothing in the method's own instruments checks that translation, the orchestrating agent is also the method's least-examined component (Section 9.4).

**Scoped building agents.** A building agent is given an explicit scope: one work unit (a repository, say) or an explicit list of tickets. It works only inside that scope, never the general queue by priority. It claims a leaf, builds it, verifies it by the evidence the leaf calls for, records the result, and leaves a *handoff* note: what it built, the interfaces it exposes, where the work lives, and what the tier above will need.

**The assembly agent.** When every part of a container has closed, an assembly agent, scoped to the container's work unit, builds the container's membrane. It starts from the container's design and its parts' handoff notes, not from a summary passed by message. It proves the joined flow by a recorded run and closes the membrane, which closes the container.

A fifth function, measurement, is deliberately kept outside these roles in the evaluation: the measures of Chapter 8 were taken by a read-only analyst agent working from the ticket store and the version history, not from the orchestrating agent's record. That separation is part of the evaluation design (Chapter 7), not of the method.

## 3.3 Artefacts

NHA keeps the state of the work in seven kinds of artefact. Each is a written record that survives any session; none depends on an agent's memory.

**The vision document.** One short document for the whole portfolio states what it is for, which products serve that purpose, and, for every shared concern, the one product that owns it (credentials, model calls, logging, deployment, the plan itself). The Visionary edits it; agents edit everything below it. It is the *single source*: every other artefact traces to it, and a conflict between two products is settled by reading it.

**The complete specification.** Each product carries one specification that states the whole finished product: which part of the vision the product serves, its epics, features and stories with their acceptance, its interfaces with the products it uses, and its milestones in release order, the last being the finished product. It is complete in the sense that nothing the product will become is missing from it. It is not frozen; it changes by recorded addition, and every change is logged.

**The work hierarchy.** The specification is mirrored one to one in a tree of tickets held by a ticket system (Section 3.4). The tree, not the specification, is what agents work from; the specification is the tree in prose. Because a document written at a moment drifts behind a tree that keeps growing, the method prefers that the specification's list of items be rendered from the tree rather than written beside it (Section 8.1.2 reports the drift that motivated the rule).

**The dependency graph.** Independently of the tree, a ticket may *require* another. The requires relation crosses products and levels. Layered, it yields the build waves (Section 4.1).

**The code ledger.** For each work unit, a ledger lists every tracked source file and the ticket in the unit's tree that accounts for it (Section 4.3). A file no ticket accounts for is unaccounted code.

**Membranes and handoffs.** A membrane is a ticket, one per container of two or more parts, whose work is the joint between those parts (Section 4.4). A handoff is a note written on a leaf when it closes, carrying the context the tier above needs (Section 4.7).

**The results record and the refinement log.** Each completed work unit adds one row to a results record (ledger before and after, debt filed and closed, membranes filed and closed, leaves closed, steps left for the Visionary), and every change to the method that the unit forced is entered, numbered, in a refinement log. The next unit uses the refined method.

## 3.4 The hierarchy

The hierarchy is the Vision Pyramid of Figure 1.1 written down: a whole covered by parts that are themselves wholes covered by parts, from the vision to the task. This section defines it formally; Chapter 6 examines why the same rules hold at every level.

### 3.4.1 Levels, parents and requirements

Let $T$ be the set of tickets at a given moment. Every ticket carries one level $\lambda(t)$ from the ordered set

$$L = \{\textit{vision} \succ \textit{product} \succ \textit{milestone} \succ \textit{epic} \succ \textit{feature} \succ \textit{story} \succ \textit{task}\}.$$

The top three levels need not be tickets: the vision is a document, a product is a work unit with its specification, and a milestone is a record that epics join. They belong in $L$ because the chain from vision to task is meant to be unbroken. Every ticket below the top of its tree has one parent $\pi(t)$ with $\lambda(\pi(t)) \succ \lambda(t)$; a level may be skipped where nothing would sit in it, so the inequality is strict but not necessarily adjacent. The parent relation makes $T$ a forest, and the vision makes it one tree. Every ticket is open, closed, or closed as *won't do*, the last being a recorded decision that the work will not be built. Separately, $t \rightarrow u$ means that $t$ cannot be worked until $u$ is closed. A partial function $\omega$ assigns each shared concern to the product that owns it.

### 3.4.2 Each level answers a different question

The levels are not sizes. Each answers a different question about the same body of work, in its own vocabulary:

| Level | Question it answers | Its vocabulary |
|---|---|---|
| Vision | What is the portfolio for? | Purposes, concerns, products |
| Product | What finished thing serves that purpose? | Users and the problem solved |
| Milestone | Where is a sensible place to stop and ship? | Releases and their acceptance checks |
| Epic | What outcome does the product deliver? | Outcomes a user would recognise |
| Feature | What capability makes that outcome true? | Capabilities |
| Story | What behaviour does someone see? | Roles, actions, observable results |
| Task | What code changes, in one session? | Files, classes, functions, commands |

The governing rule is that a level never names what lives below it. With $V_\ell$ the vocabulary proper to level $\ell$ and $V_{\prec \ell}$ the union of the vocabularies below it, the **vocabulary condition** is

$$\forall t \in T: \quad \mathrm{words}(\mathrm{name}(t)) \cap \big(V_{\prec \lambda(t)} \setminus V_{\lambda(t)}\big) = \varnothing.$$

An epic in which a file name appears has failed to make the file disappear, and so is a task with an epic's label. The condition carries over to plans the property Dijkstra (1968) described for the levels of a system, at each of which something below has "disappeared from the picture" (Section 2.3.2). It applies to names, not descriptions: a description may point downward as a note to whoever works the ticket, but the name is what the rest of the hierarchy reads.

### 3.4.3 Structural conditions

Four further conditions relate an item to its children or to other trees.

**Covers.** For every ticket $p$ with children $C(p)$, finishing every child makes the parent true: $\big(\bigwedge_{t \in C(p)} \mathrm{done}(t)\big) \Rightarrow \mathrm{done}(p)$. This is the condition that allows a parent to close automatically when its last child closes. It corresponds to the rule for task reduction in hierarchical task network planning that any plan achieving a reduction of a task network also achieves the network itself (Erol et al., 1994, p. 1126), and to the requirement that a work breakdown structure define all the work to be performed (NASA, 2021, p. 17).

**Disjoint siblings.** Siblings do not overlap. If two features both need a piece of work, it belongs to one of them and the other requires it. Two agents given overlapping siblings will each build the shared part; we hypothesise that overlap is a principal source of duplicated work when agents build in parallel, which the present data do not measure directly. Together, covers and disjoint require a parent's children to partition its work.

**No buckets.** No epic or feature is named for an activity rather than an outcome or capability ("cleanup", "loose ends", "misc", "hygiene"). A bucket has no vocabulary of its own; its covering is vacuous and its disjointness unenforceable, so it is where work goes to escape the hierarchy. The one exception is a milestone's closing polish-and-release feature, whose stories are themselves named for outcomes.

**One owner per concern.** For every concern $c$ in the domain of $\omega$, work that implements $c$ lives in the tree of $\omega(c)$, and a ticket elsewhere that needs $c$ requires a ticket in the owner's tree:

$$\mathrm{implements}(t, c) \Rightarrow \mathrm{product}(t) = \omega(c), \qquad \mathrm{needs}(t, c) \land \mathrm{product}(t) \neq \omega(c) \Rightarrow \exists u \in T_{\omega(c)} : t \rightarrow u.$$

This applies across products Parnas's criterion of decomposition, under which each module "is characterized by its knowledge of a design decision which it hides from all others" (Parnas, 1972, p. 1056): each owning product hides one family of decisions (where credentials live, how models are called) from every product that uses it. It is the only condition that crosses trees, and in the case it is the one the build-up enforced most often, because duplicated concerns were what the comb most often found (Section 5.7).

Finally, the requires relation must be acyclic, so that it can be layered into waves (Section 4.1). Parnas (1972, pp. 1057–1058) defined hierarchical structure by a "uses" relation that is a partial ordering and called hierarchical structure and "clean" decomposition "two desirable but independent properties"; NHA keeps them apart in the same way, asking the tree to be clean and the requires relation to be a partial order, and checking both.

### 3.4.4 Maximal abstraction

An item is **maximally abstract** at its level when it satisfies the vocabulary condition and when raising its name one step further would lose the ability to say whether it is done. "The credential store owns every credential" is maximally abstract for an epic: it names no capability, file or step, and it can still be checked by finding a credential the store does not own. "The credential store is good" is more abstract and useless, because nothing would ever show it to be done. "The credential store has a dashboard" is checkable but is a capability promoted to an epic. Maximal abstraction is therefore a two-sided bound: the vocabulary condition stops a name from being too concrete, and decidability stops it from being too vague. A set of siblings is maximally abstract when each is maximally abstract and together they partition their parent.

Only part of this can be checked by a program. A lint can find code vocabulary, bucket words and leading activity verbs, and it can list epics with a single feature for a person or agent to re-examine. Covering and decidability depend on meaning and remain matters of judgement. The evaluation reports how coarse the mechanical check is (Section 8.1.3).

### 3.4.5 The leaf

Refinement stops at the task, sized so that one agent session can complete it and land it as one commit. Wirth's (1971) account of stepwise refinement ends decomposition at the facilities of the executing machine or language; in NHA the executing machine is an agent session with a bounded context, and the task is the unit it can hold. Leaves are the only items that are worked. A story with no tasks receives a planning pass that splits it when the queue reaches it. Because the leaf is defined by what one agent can hold, it is the floor at which the hierarchy's repetition of one shape stops (Section 6.3).

## 3.5 The specification and the tree

The specification and the tree are two views of one plan. The specification is written for reading: it holds the product's purpose, its acceptance lines in prose, its interfaces, its milestones and a dated change log of decisions. The tree is written for execution: it holds the same items as tickets, with their parents, requirements, status and history. The method requires them to mirror each other: every open ticket appears in the specification by identifier, and every identifier in the specification resolves to a ticket. Where the two disagree, the tree is authoritative for status and the specification for intent.

Two practical rules follow from the case's experience with this mirror. First, a document written once drifts behind a tree that other sessions and automations keep extending, so the mirrored list of items is rendered from the tree rather than maintained by hand, while acceptance lines and the change log stay hand-written. Second, a ticket is *seated* when it is filed: it receives a parent at the moment of filing, so that no work enters the system outside the hierarchy. Both rules were adopted after the first evaluation showed what happened without them (Section 8.1.2).

## 3.6 Reasoning about the plan before building on it

NHA assumes that a plan which is merely written down can still be wrong in ways that cost more to discover during building than before it; the assumption is not tested in this dissertation. The method therefore subjects the plan to three passes before a work unit is built.

**The design pass.** For each open container, a model reads the container's children, the requires links already present in its whole subtree, the relevant section of the specification, the specification's interface section, and the vision document's owner table, and writes a short design: how the children fit, in what order, through which interfaces, and which owners they depend on. The design is a proposal. It is reviewed by reading, and taken only with a reason; where it disagrees with the tree's existing links or with the specification's owner line, the tree and the specification win (Section 5.1).

**The gap pass.** For each open container, a second pass proposes what the tree lacks: requires links between siblings that the design implies, the membrane the container will need, and acceptance clauses of the parent that no child covers. Proposals are filed as proposed tickets or links and approved or rejected with a reason. A proposed link that expresses a preference rather than a dependency is rejected, since a false requirement delays work that could proceed (Section 5.7).

**The plan check.** A deterministic check lists what the plan still lacks and fails until nothing is found: open stories without acceptance or without a stated reason ("why"), open epics and features with no parts, epics with a single part, containers of two or more parts with no membrane, and a code ledger below complete. The plan check is the gate between planning and building. It does not judge quality; it ensures that nothing the method requires is absent.

These passes are where the plan "reasons about itself". They do not replace the Visionary's reading of the upper levels, and they do not decide anything the vision does not settle. What they add is that a container's design and its missing links are on paper, reviewed, before any leaf under it is built, which is the precondition for the assembly agent's work later.

## 3.7 What the Visionary decides, and what is decided for the Visionary

NHA draws one boundary sharply: decisions that the vision settles are taken by agents and recorded; decisions it does not settle go to the Visionary, explicitly, and the work they block waits on a named decision rather than on missing work. When an agent cannot settle a question from the source, it takes the reading that best fits the vision, records the call in the specification's change log for the Visionary to read and reverse, and keeps going. When work no longer fits the vision, it is closed as won't do rather than kept in the plan, a default the Visionary in the case stated directly: "it's better to mark a ticket as won't do than to keep it in and implement a feature that isn't wanted anymore" (Section 7.2).

Steps that only the Visionary can take (a purchase, a key, a sign-off, a run on hardware or in a game only the Visionary holds) are listed as Visionary steps on the work unit's results row and left open. They are never forced, and they are never performed blind by an agent on the Visionary's behalf. A leaf blocked by another product's pending decision is recorded separately from Visionary steps, because it unblocks without the Visionary when that product lands. Section 5.8 states this as a principle and gives the evidence for it.

## 3.8 Summary

Planning down in NHA produces, for each product, a complete written specification traced to one vision, mirrored in a tree whose levels answer different questions in different vocabularies, whose children partition their parents, whose shared concerns each have one owner, and whose requirements form a partial order. The plan is reasoned about by a design pass, a gap pass and a deterministic plan check before it is built on. The Visionary holds the vision and the decisions it does not settle; the orchestrating agent translates the vision into the plan; scoped building agents and assembly agents carry it out. Chapter 4 describes how.
