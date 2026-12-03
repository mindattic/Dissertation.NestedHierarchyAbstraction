# Chapter 6: One Shape at Every Level

Chapters 3 and 4 defined the hierarchy level by level: epics state outcomes, features capabilities, stories behaviours and tasks code changes, and each level answers a different question (Section 3.4.2). This chapter looks at what the levels have in common. Drawn as the Visionary drew it (Figure 1.1), the finished product is a pyramid whose parts are smaller pyramids, each built from smaller ones again. The figure is not decoration. It says that the relation between a ticket and its children is the same relation at every level, and that one set of rules therefore governs the whole tree. This chapter states exactly what repeats, where the repetition stops, what it buys the method, and how the method uses it.

> **TODO (sources).** The literature on hierarchy and self-similarity in complex systems and organisations is being gathered by a separate research pass (candidates named by the Visionary for checking: Simon's account of nearly decomposable hierarchies, Koestler's holons, Warnecke's "fractal company", Mandelbrot's definition of a fractal, and recursive work breakdown structures). Until those sources are read and recorded in Appendix A, this chapter cites none of them, and every claim below rests on the method's own definitions.

## 6.1 The figure

Figure 1.1 is the Visionary's own sketch of the method. It shows one large triangle standing on three middle triangles, each of which stands on three small ones. Read from the top, it is the vision written down: the Visionary conceives the whole, and the whole is divided into parts that are each whole in their own right. Read from the bottom, it is the build: the small triangles are finished first, and when the three under a middle triangle are done, that triangle is done, and when the three middle triangles are done, the Epic is. The large triangle is never built directly. It exists only as the sum of the triangles beneath it, which is the claim of Chapter 4 put as a picture: a container closes when its children and its membrane close, and not otherwise (Section 4.1).

**The geometry.** In the sketch the three children of each parent stand side by side and together span, approximately, the width of the parent's base. Each child is therefore about one third of its parent's width: a reduction by two thirds at each level, not by one third (a child two thirds as wide as its parent would leave no room for three beneath it). Width is the quantity the figure conserves from one level to the next, and it stands for scope: a parent spans exactly what its children span, the cover condition of Section 3.4.3 drawn as a line. Height stands for abstraction, and its fall at each level is the drop in abstraction from an outcome to a capability, a behaviour and a code change.

**What the area does not mean.** Each child, scaled to one third in both directions, has one ninth of its parent's area, so the three children together have one third of it, and each level of the drawing has one third of the area of the level above. Area is not effort. In the ticket system the effort of a parent is the sum of its children's effort plus its joint (Section 6.4), so effort does not shrink down the tree; it is merely divided. The figure shows scope and abstraction, not effort, and should not be read as saying that lower levels hold less work. A version of the figure drawn for effort would keep each level's total width fixed and let the triangles narrow only because there are more of them; the sketch already does the first, and this chapter reads it that way.

## 6.2 What repeats

Three things repeat, and it is worth separating them, because they repeat to different degrees.

**The structure.** Every non-leaf ticket is a whole that is covered by its children: what it requires is the union of what they deliver, and no two children deliver the same thing (the cover and disjointness conditions, Section 3.4.3). The condition does not mention the level. It holds between an epic and its features in exactly the form in which it holds between a story and its tasks.

**The contract between a parent and its children.** At every level the parent states *what* must be true and the children state *how* it is made true, one level down. The parent is as abstract as it can be and does not name the level beneath it (Section 3.4.4). The parent's acceptance is the conjunction of its children's acceptance and the proof of its own joint, the membrane (Section 4.4). This contract is the same whether the parent is an epic or a story.

**The process.** The same steps run at every level: decompose (Chapter 3), reason about the plan before building on it (Section 3.6), build or assemble, prove with a recorded run, record, close (Section 4.1). Planning down applies the decomposition step recursively until a ticket is small enough to be a leaf; building up applies the close step recursively until the root closes.

What does *not* repeat is the content of the levels. An epic names an outcome a user would recognise; a task names a change to code. The questions differ (Section 3.4.2), the evidence differs in size (Section 4.8), and the people who may decide differ (Section 3.7). The repetition is of form, not of substance.

## 6.3 Where the repetition stops

The repetition is finite, and it stops at both ends.

**The floor.** Decomposition ends at the task, and the task has a fixed size: whatever one agent session can complete and land as one commit within its token budget (S6; Section 3.4.5). Below the task there is no further level of the plan. A task's own steps, the edits and builds inside one session, are not tickets and are not governed by the hierarchy's rules. The floor is set by the executing agent, not by the logic of the hierarchy, and it moves only when that agent's capacity moves.

**The apex.** At the top there is one vision and one Visionary. The root is the only ticket with no parent, and the only one whose purpose is not given by a level above it. The decisions reserved to the Visionary (Section 3.7) do not repeat at lower levels: no feature has a visionary of its own.

**The joints.** Each level adds one thing that the level below does not contain: the membrane between its children (Section 4.4). A parent is therefore its children plus their joint, not only the sum of its children. The repetition is in the shape of this rule, while each level's joint is new work.

**The branching.** The figure draws three children under every parent. Real trees do not: the branching factor varies from one parent to the next, and leaves sit at different depths. The shape repeats; the counts do not.

### 6.3.1 Is it a fractal?

The sketch resembles the Sierpinski triangle, and "fractal" is the word that comes first to mind. In its strict mathematical sense the word does not fit, and the geometry of Section 6.1 shows why. A figure made of $N$ copies of itself, each scaled by a ratio $r$, has the similarity dimension

$$D = \frac{\log N}{\log (1/r)}.$$

The Sierpinski triangle is three copies at half scale, so $D = \log 3 / \log 2 \approx 1.585$, a dimension that is not an integer, which is the property by which a fractal is commonly characterised (TODO: cite Mandelbrot once read). The Vision Pyramid is three copies at one-third scale, so $D = \log 3 / \log 3 = 1$, an integer: three thirds laid side by side make exactly one whole line, as the cover condition requires. The pyramid is also finite, with a floor unit and a single apex (Section 6.3), and its repetition in real trees is approximate, since branching and depth vary. What the tree has is *exact self-similarity of a bounded, recursive kind*: the same structure, contract and process at each of a small number of levels. This chapter uses "self-similar" and "recursive" for that property, and "fractal" only as an analogy with these limits stated. Whether the organisational literature's looser use of "fractal" (TODO: verify, with the sources named above) supports the word for a structure like this is left to that review.

## 6.4 What it buys

**One procedure for every level.** Because the contract between a parent and its children is the same at every level, the method needs one definition of done, one acceptance rule, one decomposition rule and one approval rule, not one per level. The tooling enforces them once: the same ticket schema holds an epic and a task, and the same commands open, approve, link, block and close both (Section 4.9).

**Recursion in planning.** Planning down is one step applied until it stops: take a ticket that is too large to be a leaf, write its children so that they cover it without overlap and each is as abstract as it can be, and repeat on each child. The stopping rule is the floor of Section 6.3. Nothing in the step depends on the depth at which it is applied, so the same agent instruction serves for a product, a feature or a story.

**Recursion in roll-up.** Building up is the mirror step: a parent is done when all its children are done and its membrane has passed. Progress, remaining work and estimates roll up the same way. A parent's estimate is the sum of its children's estimates plus its joint; its progress is the share of its leaves that are closed. Because the rule is the same at every level, the state of the whole portfolio is computed by one recursive pass over the tree.

**Reasoning that does not depend on scale.** A question about the plan can be asked at whatever level is convenient and answered by the same means. "Is this part complete?" is the cover condition, whether the part is the product or one story. "What can be built now?" is the dependency rule, whether the units are features in one repository or stories across many (Section 4.2). The Visionary can look at the tree at any depth and read it with the same rules.

**A single figure for the whole.** The Visionary needs to hold only the top of the pyramid. Every lower level is a smaller copy of the same relation, decomposed by agents under the same rule and assembled back into the shape the Visionary conceived.

## 6.5 How the method uses it

Four rules of the method follow directly from the self-similarity and can be stated once for every level.

1. **The recursive decomposition rule.** A ticket is decomposed if, and only if, it is larger than the floor; its children must cover it, be disjoint, sit exactly one level below it, and not name the level below themselves (Sections 3.4.3 and 3.4.4).
2. **One ticket schema per level.** Every ticket carries the same fields (level, parent, requirements, acceptance, approval, status, evidence), so a tool written for one level works for every level.
3. **Roll-up as a sum over children.** A parent's status, progress and estimate are functions of its children's plus its own membrane, computed recursively; no level's figures are entered by hand.
4. **Approval at the joint.** The Visionary approves at the apex and wherever a decision is reserved (Section 3.7); everywhere else, approval of a parent's plan is approval of the cover its children form, checked by the same lint at every level.

These rules were in the method before the self-similarity was named; naming it explains why they generalise. A rule that needed to know its level would be a sign that the repetition had been broken, and that the plan had stopped being one pyramid.

## 6.6 Summary

The Vision Pyramid is self-similar in its structure, in the contract between a parent and its children, and in the process that plans it down and builds it up. The repetition is bounded: it stops at the floor, a task sized to one agent session, and at the apex, one vision held by one Visionary, and each level adds a joint of its own. Within those bounds, the self-similarity is what lets one procedure, one schema and one recursive roll-up govern a whole portfolio, and what lets the cumulative effort of the smallest units assemble into the Epic the Visionary conceived. Whether "fractal" is the right word for it is an open question of terminology, answered here in the negative for the strict sense and left to the literature for the organisational one.
