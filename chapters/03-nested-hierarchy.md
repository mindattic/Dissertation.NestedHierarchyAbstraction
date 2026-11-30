# Chapter 3: The Nested Hierarchy

## 3.1 What is being planned

The paradigm this dissertation examines makes one claim about structure before it makes any claim about people or agents: that the whole of a body of software work can be written down, before it is built, as a nested hierarchy of descriptions, each level more abstract than the one beneath it, and that the quality of that hierarchy decides whether a fleet of agents can build it without a human standing over each step. This chapter states the hierarchy precisely enough to be checked. Chapter 4 adds the ordering in which it is built; Chapter 5 adds the single written vision from which it flows and the rule that each shared concern has one owner.

The object being planned is not a document and not a program. It is a set of work items, each recorded as a ticket, together with two relations among them. Let $T$ be the set of tickets in a portfolio at a given moment. Three functions and two relations describe it.

**Level.** Every ticket carries exactly one level, $\lambda(t) \in L$, where $L$ is the ordered set

$$L = \{\textit{vision} \succ \textit{product} \succ \textit{milestone} \succ \textit{epic} \succ \textit{feature} \succ \textit{story} \succ \textit{task}\}.$$

The first three levels are not tickets in the MindAttic implementation. The vision is a single page, `docs/ECOSYSTEM.md`; a product is a repository with its specification, `docs/SPEC.md`; a milestone is a separate record that epics join. They are included in $L$ because the conditions below apply to them in the same way, and because the claim of the paradigm is that the chain from vision to task is unbroken.

**Parent.** Every ticket below the top of its tree has exactly one parent, $\pi(t)$, with $\lambda(\pi(t)) \succ \lambda(t)$. In the ticket database this is the `part-of` link. A level may be skipped where nothing would sit in it: the standard allows a feature with a single behaviour to hold its task directly, so the inequality is strict but not necessarily adjacent. The parent relation makes $T$ a forest; adding the milestone, product and vision above the epics makes it a single tree whose root is the vision.

**Status.** Every ticket is open, closed or closed as wont-do. A closed ticket is evidence that something was built; a wont-do ticket is a recorded decision that it will not be.

**Requires.** Independently of the tree, a ticket may require another: $t \rightarrow u$ means $t$ cannot be worked until $u$ is closed. The relation may cross trees, products and levels. Chapter 4 treats it at length. Here it matters because the conditions of Section 3.4 constrain it.

**Owns.** Finally, a partial function $\omega$ assigns concerns to products: credentials to the vault, language-model calls to the panel library, the plan to the ticket system, and so on (Chapter 5 lists the table). A ticket that implements a concern lives in the tree of the product that owns it.

The rest of this chapter asks what makes such a structure good. The answer given by the paradigm is a set of conditions on $\lambda$, $\pi$, $\rightarrow$ and $\omega$, collected under the heading of *abstraction*. The conditions are not new one by one; most have ancestors in the literature on program and system structure from 1968 to 1994 that Section 3.6 examines. What is new is applying all of them at once to a plan, not a program, that will be executed by many language-model agents in parallel, and checking them mechanically across a whole portfolio.

## 3.2 Levels as abstraction functions

### 3.2.1 Each level answers a different question

The levels are not sizes. An epic is not a large feature and a task is not a small story. Each level answers a different question about the same body of work:

| Level | Question it answers | Its vocabulary |
|---|---|---|
| Vision | What is the studio for? | Purposes, concerns, products |
| Product | What finished thing serves that purpose? | The product's users and the problem it solves |
| Milestone | Where is a sensible place to stop and ship? | Releases and their acceptance checks |
| Epic | What outcome does the product deliver? | Outcomes a user would recognise |
| Feature | What capability makes that outcome true? | Capabilities |
| Story | What behaviour does someone see? | Roles, actions, observable results |
| Task | What code changes, in one session? | Files, classes, functions, commands |

The vocabulary column is the heart of the rubric. Each level has words of its own, and the words of a lower level are not available to a higher one. A task may say "add a `Probe` method to `KeyTester.cs`"; a story may not, because a story describes what someone sees, and nobody sees a file. A feature may say "check and diagnose every key"; an epic may not mention checking, because checking is how the outcome is reached, and the epic names the outcome: "Vault owns every credential".

This can be stated as a condition on names. Let $V_\ell$ be the vocabulary proper to level $\ell$, and let $V_{\prec \ell} = \bigcup_{m \prec \ell} V_m$ be everything below it. The **vocabulary condition** is:

$$\forall t \in T: \quad \mathrm{words}(\mathrm{name}(t)) \cap \big(V_{\prec \lambda(t)} \setminus V_{\lambda(t)}\big) = \varnothing.$$

A level never names what lives below it. The condition is stated for the name and not the whole description, because a ticket's longer description may legitimately point downward ("this feature is delivered by changes to the resolver") as a note to whoever works it. The name is what the rest of the hierarchy reads.

### 3.2.2 Abstraction as the loss of identity

The vocabulary condition is a restatement, for plans, of an idea Dijkstra expressed for systems. Describing the layered multiprogramming system built at Eindhoven, he wrote of the lowest level that "our first abstraction has been achieved, above level 0 the number of processors actually shared is no longer relevant", and of the levels above it that "the actual processors having lost their identity, having disappeared from the picture" (Dijkstra, 1968). Each higher level of the system made one more thing disappear: storage pages above level 1, the physical console above level 2, the actual peripherals above level 3. A level was defined by what it no longer had to mention.

A level of the plan is defined the same way. Above the task level, files and classes have lost their identity. Above the story level, individual behaviours have merged into capabilities. Above the feature level, capabilities have merged into outcomes. An epic in which a file name appears has failed to make the file disappear, and so has failed to be an epic; it is a task, or a story, with an epic's label.

Dijkstra's account also explains why the condition is worth enforcing. The value of the levels, he reported, was that each could be reasoned about and tested without the details below it: when testing the segment controller, the clock interrupt was "so immaterial that one of the testers indeed forgot its existence", and without the separation "the number of 'relevant states' would have exploded to such a height that exhaustive testing would have been an illusion" (Dijkstra, 1968). The analogue for a plan is that an epic can be judged complete, or compared with the vision, or re-ordered against another epic, without reading the tasks beneath it. An epic that mentions its tasks forces the reader down a level to understand it, and the hierarchy stops paying for itself.

### 3.2.3 Refinement as a sequence of decisions

The levels are produced by refinement, read from the top. Wirth described program construction as "a sequence of refinement steps. In each step a given task is broken up into a number of subtasks" (Wirth, 1971, p. 226), and gave the guideline that refinement should "decompose decisions as much as possible, to untangle aspects which are only seemingly interdependent, and to defer those decisions which concern details of representation as long as possible" (p. 221). Two features of his account carry over directly.

First, each refinement step "implies a number of design decisions based upon a set of design criteria" (Wirth, 1971, p. 226). A level of the plan is the record of the decisions made at that step and no others. The epic "Vault owns every credential" records the decision that credentials are a single concern with one owner. The features beneath it record the decision about which capabilities that requires: a catalogue of providers, a way to check and diagnose a key, a dashboard, and the removal of every other key source. Which file the probe lives in is a decision Wirth would defer, and the vocabulary condition defers it to the task level, where it belongs.

Second, Wirth observed that the alternatives considered during refinement form a tree: "The possible solutions to a given problem emerge as the leaves of a tree, each node representing a point of deliberation and decision. Subtrees may be considered as *families of solutions* with certain common characteristics and structures" (Wirth, 1971, p. 221). In a plan the tree that is kept is the chosen branch at each node, and the wont-do tickets are the record of branches deliberately not taken. Keeping them closed but present is what lets a later reader see that an alternative was considered, which is the condition Wirth set for teaching the method: students "must be taught to revoke earlier decisions, and to back up, if necessary even to the top" (p. 227).

### 3.2.4 Abstraction functions

The levels can now be described as functions. For each adjacent pair of levels $\ell \succ m$ there is an abstraction function

$$\alpha_{m \to \ell} : \mathcal{P}(T_m) \rightarrow T_\ell,$$

which takes a set of items at the lower level and gives the single item at the upper level whose completion they jointly accomplish. Planning applies the inverse relation from the top: it chooses, for each item, a set of children. Building applies $\alpha$ from the bottom: as each set of children closes, it rolls up into its parent, which closes in turn (Chapter 4). The paradigm asks that $\alpha$ be well defined at every level, which is to say that the children of each item really do add up to it and to nothing else. That is the subject of the next section.

## 3.3 The structural conditions

The vocabulary condition concerns single items. Four further conditions concern an item and its children, or items across trees.

### 3.3.1 Covers

**Covers.** For every ticket $p$ with children $C(p) = \{t : \pi(t) = p\}$,

$$\Big(\bigwedge_{t \in C(p)} \mathrm{done}(t)\Big) \Rightarrow \mathrm{done}(p).$$

Finishing every child makes the parent true. Nothing the parent promises is missing a child. This is the condition that allows the roll-up of Chapter 4 to be automatic: when the last task of a story closes, the story closes, without anyone checking that the story's promise was kept, because covering guaranteed it when the children were chosen.

The work breakdown structures of large engineering programmes rest on the same requirement. NASA's handbook describes a work breakdown structure as "a product-oriented family tree that identifies the hardware, software, services, and all other deliverables required to achieve an end project objective", and states that it "defines all work to be performed for project completion" (NASA, 2021, pp. 9, 17). It adds that the structure "must also reflect all the effort that is in the approved scope of work", which is why elements for project management and assurance appear in it even though they are not products (p. 20). The plan needs the same discipline for the same reason: work that has no place in the tree is work nobody is accountable for, and in an agent-driven system, work nobody is accountable for is either never done or done by an agent that was not asked to.

A closer formal analogue comes from planning in artificial intelligence. In hierarchical task network planning, a compound task is achieved by a method that replaces it with a network of subtasks, and the soundness rule is that "if $d'$ is a reduction of $d$, then any plan that achieves $d'$ also achieves $d$" (Erol, Hendler & Nau, 1994, p. 1126). Covering is that rule imposed by hand on a human-readable plan: the children of an item are a reduction of it, and achieving them achieves it.

Covering cannot be checked mechanically in general, because whether a set of stories "makes a feature true" depends on what the feature means. Section 3.5 returns to what can be checked.

### 3.3.2 Disjoint siblings

**Disjoint.** For siblings $t \neq u$ with $\pi(t) = \pi(u)$, the work of $t$ and the work of $u$ do not overlap. If two features both need a piece of work, it belongs to one of them, and the other requires it:

$$\mathrm{overlap}(t, u) \Rightarrow \exists\, w \in C(t) \cup C(u) : \; (t \rightarrow w) \lor (u \rightarrow w).$$

Overlap between siblings is the main source of duplicated work when agents build in parallel. Two agents, each given one of two overlapping features, will each build the shared part. The consolidation passes recorded in Chapter 7 found the symptom at scale: fifty-three tickets in one product that were the same test failure filed separately, and two products each holding its own client for the same set of language-model providers. Disjointness is what makes it safe to hand siblings to different agents at the same time.

Taken together, covers and disjoint require the children of an item to be a partition of its work: collectively exhaustive and mutually exclusive.

### 3.3.3 No buckets

**No buckets.** No epic or feature is named for a kind of activity rather than for an outcome or capability: "loose ends", "cleanup", "hygiene", "known bug fixes", "miscellaneous". The single exception in the rubric is a milestone's closing *polish-and-release* feature, whose stories are themselves named for outcomes (the documents describe the release; the owner has signed it off).

A bucket violates the vocabulary condition in a particular way. Its name is drawn from no level's vocabulary at all; it describes the planner's convenience. Its children have nothing in common except that they did not fit elsewhere, so covering is vacuous (the bucket is "done" when its arbitrary contents are done) and disjointness is unenforceable (anything can be moved into it). In practice a bucket is where work goes to escape the hierarchy.

NASA's guidance makes the same point about work breakdown structures in its own terms: elements "should be predominantly product oriented. For example, Design, Engineering, Manufacturing, Phase A, Pipe Fitters, and Direct Labor are not products and typically should not be used for WBS element sub-divisions", because they are "functions and/or organizations" or skill types (NASA, 2021, p. 38). A work breakdown structure "is a product-oriented structure, not an organizational structure" (p. 17). Replace "product" with "outcome" and the rule for epics is the same: an epic is a thing the product delivers, not a kind of work the developers do.

### 3.3.4 One owner per concern

**One owner.** For every concern $c$ in the domain of $\omega$, every ticket that implements $c$ lies in the tree of $\omega(c)$. A ticket in another product that needs $c$ does not implement it; it requires a ticket in the owner's tree:

$$\mathrm{implements}(t, c) \Rightarrow \mathrm{product}(t) = \omega(c), \qquad \mathrm{needs}(t, c) \land \mathrm{product}(t) \neq \omega(c) \Rightarrow \exists u \in T_{\omega(c)} : t \rightarrow u.$$

This is the only condition that crosses trees. It is the plan-level form of Parnas's criterion for decomposing systems into modules. Parnas argued that a module should be understood as "a responsibility assignment rather than a subprogram", and that the right criterion for drawing module boundaries is not the steps of processing but the design decisions likely to change: "Every module in the second decomposition is characterized by its knowledge of a design decision which it hides from all others" (Parnas, 1972, pp. 1054, 1056). The decomposition that followed a flowchart spread knowledge of the line-storage format across every module, so that a change to it "would result in changes in every module", while the decomposition by hidden decision confined the change to one (p. 1055).

In a portfolio, the concerns in $\omega$ are exactly the decisions most likely to change and most expensive to change everywhere: where credentials are kept, which language-model providers are used and how they are called, how logging is done, how applications are deployed. The episode that prompted this dissertation's companion work on credentials (Chapter 7) is Parnas's flowchart decomposition reproduced across repositories: each product that needed a model provider had grown its own key lookup, so that a single revoked key had to be found and replaced in several places, and an environment variable set at some earlier time silently took precedence over the key the owner had just replaced. The one-owner condition is the rule that prevents this from recurring, and the requires link is the interface: the consuming product's story names the capability it needs, not how it is achieved.

Parnas also distinguished two properties that are easily confused. A system has a hierarchical structure "if a certain relation may be defined between the modules or programs and that relation is a partial ordering", the relation being "uses" or "depends upon"; but "hierarchical structure and 'clean' decomposition are two desirable but *independent* properties of a system structure" (Parnas, 1972, pp. 1057–1058). The paradigm keeps the two apart in the same way. The parent tree is the decomposition; it should be clean in Parnas's sense, which is what covers, disjoint, no buckets and one owner ask for. The requires relation is the "uses" ordering; it should be a partial order, which is the condition of the next section. Neither implies the other, and both are checked.

## 3.4 The requires graph as a partial order

The requires relation is the second relation on $T$. The paradigm asks that it be a strict partial order: irreflexive, transitive in effect, and above all acyclic.

$$\nexists\, t_1, \dots, t_k : t_1 \rightarrow t_2 \rightarrow \dots \rightarrow t_k \rightarrow t_1.$$

A cycle means that some piece of work can never start. Acyclicity is also what allows the graph to be layered into the build waves of Chapter 4.

Parnas listed what such an ordering buys a system: "parts of the system are benefited (simplified) because they use the services of lower levels", and "we are able to cut off the upper levels and still have a usable and useful product", so that one can "'prune' off the upper levels of the tree and start a new tree on the old trunk" (Parnas, 1972, p. 1057). The plan inherits both benefits. A product's stories are simpler because they require platform stories instead of reimplementing them, and a portfolio can stop at any milestone with everything below it complete and usable, which is exactly the property the release sequence of each product is designed to have.

The planning literature gives a sharper reason for insisting on the order. Erol, Hendler and Nau showed that general hierarchical task network planning is undecidable, and that "handling interactions among non-primitive tasks is the most difficult part of HTN planning. In particular, if subtasks in the expansions for different tasks can be interleaved, then planning is undecidable, even if no variables are allowed" (Erol, Hendler & Nau, 1994, p. 1128). Restrictions that limit those interactions bring planning back within reach; one of them is a level mapping in which "tasks can be expanded into only lower level tasks, establishing an acyclic hierarchy" (p. 1126). The result is about automated planners, not human or agent ones, and should not be stretched: nobody claims that a portfolio plan is a planning problem in their formal language. But it identifies where the difficulty lies, and the paradigm's response is the one their analysis suggests. Interactions between compound items are made explicit as requires links rather than left to be discovered, and the parent relation is a strict hierarchy with no item expanding into one of its own ancestors.

Two practical rules follow, and both were needed in the implementation. First, a requires link from an item to its own ancestor, or from an ancestor to its own descendant, expresses an order among siblings and not a dependency of the whole subtree; the waterfall generator of Chapter 4 had to be corrected to read such links that way, after a first version reported 173 spurious cycles that a check of the database itself showed did not exist (Chapter 7). Second, a requires link to a container stands for links to all of its open leaves, because a container is done only when they are.

## 3.5 What "most abstract" means, and how to check it

The owner's instruction that set this work in motion asked that "each feature is the most abstracted it can be, and each epic has the most abstracted features". The phrase needs a definition before it can be tested.

### 3.5.1 A definition

An item is **maximally abstract** at its level when two things hold. It satisfies the vocabulary condition, so nothing from below appears in its name. And raising its name one step further would lose the ability to say whether it is done. "Vault owns every credential" is maximally abstract for an epic: it names no capability, file or step, and it can still be checked (find a credential not owned by the vault). "Vault is good" is more abstract and useless, because nothing would ever show it to be done or not done. "Vault has a dashboard" is checkable but is a capability, a feature-level statement that has been promoted to an epic.

So maximal abstraction is a two-sided bound. From below, the vocabulary condition stops a name from being too concrete. From above, decidability stops it from being too vague. An item is in the right place when it is as high as it can go while remaining decidable.

The same bound applies to sets of siblings. An epic "has the most abstracted features" when each of its features is maximally abstract at the feature level and together they partition the epic (covers and disjoint). A set of features that is individually well named but overlapping, or that leaves part of the epic uncovered, fails the second half of the instruction even if every name passes.

### 3.5.2 What can be checked mechanically

Only part of this can be checked by a program. Decidability and covering depend on meaning. The vocabulary condition can be approximated, because the vocabulary of the task level is distinctive: file extensions, paths, identifiers in the form of class or method names, and endpoints. A bucket name is a short list of words. An activity verb at the start of an epic or feature name ("fix", "refactor", "migrate") signals an item named for work rather than outcome.

The implementation's hierarchy lint (`lint-hierarchy.ps1` in the shared agent standard) applies exactly these approximations to every open epic and feature in the portfolio. It flags a name that contains code vocabulary, a bucket, or a leading activity verb, and separately lists epics that have only one feature. That last check is not a failure; a single-feature epic is legitimate when the outcome really is one capability. It is a prompt to check whether the epic is really a feature, or whether sibling features are missing, which is a covering failure.

The lint is a coarse proxy and is reported as one. It will pass a name that is vague but contains no forbidden words, and it can flag a legitimate name that happens to match a pattern. Its value is as a measure that is the same before and after a change, applied to every item without judgement. Taken shortly after the second consolidation pass began, it found that 1,011 of 1,079 open epics and features passed (93.7 per cent), with 57 names containing code vocabulary, 10 buckets and 4 leading activity verbs, and 37 single-feature epics to re-check (pre-registration, measurement notes). Chapter 7 reports the same measure after the pass. The pre-registered criterion C2 asks for at least 90 per cent and an improvement; the baseline already exceeds the threshold, which says as much about the coarseness of the proxy as about the plan, and Chapter 9 weighs it accordingly.

### 3.5.3 What only judgement can check

Covering and decidability remain matters of judgement, and the paradigm places that judgement deliberately. Agents apply the rubric when they write or revise a level; the specification of each product (`docs/SPEC.md`) holds the same hierarchy in prose, with acceptance lines under every story, so that a reader can see whether the stories add up to their feature; and the human owner, working at the source, reads the levels that matter most to the vision. The claim tested in this dissertation is not that abstraction can be computed but that, once the conditions are written down, agents apply them well enough that a human need only read the top of the hierarchy.

## 3.6 Relation to prior work, and what is new

Each condition in this chapter has a precedent. It is worth being exact about how the paradigm differs from each.

**Stepwise refinement** (Wirth, 1971) supplies the top-down construction and the principle of deferring representation decisions. Wirth's subject was one programmer refining one program, with the refinements held in the programmer's head and recorded only in the successive versions of the program. In the paradigm, refinement is done by many agents, at different times, often without access to one another's reasoning, so every level must be written down as a persistent artefact that another agent can read. The ticket tree is stepwise refinement externalised.

**Levels of abstraction** (Dijkstra, 1968) supply the idea that a level is defined by what it no longer mentions, and the bottom-up order of construction and testing: "Starting at level 0 the system has been tested, each time adding (a portion of) the next level only after the previous level has been thoroughly tested" (Dijkstra, 1968). Dijkstra's levels were layers of a running system. The paradigm's levels are layers of a plan; the bottom-up order of building is the subject of Chapter 4.

**Information hiding** (Parnas, 1972) supplies the criterion for drawing boundaries between owners, and the distinction between a clean decomposition and a hierarchical uses-ordering. Parnas's modules were within one system. The paradigm applies his criterion across a portfolio, at the level of products owning concerns, and enforces it on the plan before code exists: a story in the wrong product is a decomposition error caught before anyone writes the duplicated client.

**Work breakdown structures** (NASA, 2021) supply the requirement that the structure define all of the work, and that it be organised by product, not by function or organisation. The paradigm keeps both and adds the vocabulary condition, which a work breakdown structure does not state in this form, and the explicit requires graph, which project practice keeps in a separate schedule.

**Hierarchical task networks** (Erol, Hendler & Nau, 1994) supply the reduction semantics of covering and the observation that interactions between compound tasks are where the difficulty lies. A hierarchical task network planner searches for decompositions using methods written in advance. In the paradigm the decompositions are written by language-model agents and checked by rubric and review; there is no method library and no search. What carries over is the structure, not the algorithm.

What is new, then, is not any single condition but their combination in one rubric applied by agents to a whole portfolio; the cross-tree ownership condition expressed as requires links between products; and the claim, which later chapters test, that a plan satisfying these conditions lets a human direct the work from its top level only.

## 3.7 Limits of the model

Four limits should be stated now so that they are not discovered later.

First, the conditions are necessary for a plan that agents can build in parallel without duplication or omission; they are not sufficient for a plan that is good. A perfectly abstracted, covering, disjoint hierarchy can describe the wrong product. That is why the paradigm places the vision above every level and the human at the vision.

Second, covering and maximal abstraction depend on meaning and cannot be fully automated. The lint measures a proxy. A hierarchy can pass it and still contain features that do not add up to their epic.

Third, the model treats the hierarchy as fixed at a moment, while real plans change. Wirth's insistence on being able "to revoke earlier decisions, and to back up, if necessary even to the top" (Wirth, 1971, p. 227) applies: the paradigm expects levels to be reopened, re-parented and closed as wont-do, and the ticket history keeps each change. Whether agents revise the upper levels when the lower ones reveal a mistake, rather than patching below, is an empirical question for Chapter 7.

Fourth, Dijkstra's report carries a warning that applies to any method that relies on structure for correctness: the Eindhoven group's first major mistake was attending for too long to "a perfect installation" and only late to "the 'pathology'" (Dijkstra, 1968). A plan that describes only the intended path will be wrong about failure: about revoked keys, broken checkouts, interrupted sessions and a ticket database that times out under load. Chapter 7 records how many such pathologies the implementation met, and the paradigm's answer to them, which is to file each as a ticket in the tree like any other work.

## 3.8 Summary

The paradigm's hierarchy is a tree of tickets whose levels answer different questions and use different vocabularies, together with an acyclic requires graph and a table of owned concerns. Five conditions define a good hierarchy: the vocabulary condition (a level never names what lives below it), covers, disjoint siblings, no buckets, and one owner per concern. An item is maximally abstract when it satisfies the vocabulary condition and could not be stated more abstractly without becoming undecidable. Part of this can be checked by a lint; the rest is placed with agents applying a written rubric and with the human at the source. The conditions descend from stepwise refinement, levels of abstraction, information hiding, work breakdown structures and hierarchical task network planning; their combination, applied by agents to a portfolio, is the paradigm's contribution. Chapter 4 turns from the shape of the hierarchy to the order in which it is built.
