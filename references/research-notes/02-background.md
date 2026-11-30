# Research notes: Chapter 2, Background (DNHA-T21)

Research pass of 2026-11-30. Each entry gives the full reference, where it was read, what was opened, what the chapter relies
on, and the verification level. Levels: **Full text** (the work or its relevant sections opened and the cited content
checked), **Abstract** (abstract or publisher page only; claims confined to it), **Record** (bibliographic record only).

## Full text read

**Royce, W. W. (1970).** Managing the development of large software systems. *Proceedings, IEEE WESCON*, August 1970, 1–9.
Copy: https://www.praxisframework.org/files/royce1970.pdf (reprint showing printed pages 328–336; the reprint notes
"Reprinted from Proceedings, IEEE WESCON, August 1970, pages 1-9"). Opened: whole paper. Relied on: analysis and coding
suffice for small programs operated by their builders, "doomed to failure" for larger; iteration confined to adjacent
steps; "I believe in this concept, but the implementation described above is risky and invites failure"; testing as the
first event where timing and storage are experienced; up to 100% overrun; five remedies (program design first with an
overview document; document the design, "ruthless enforcement of documentation requirements", "the documentation is the
specification and is the design", a 30-page specification for a $5M hardware device versus a far longer one for $5M of
software (the software figure is garbled in the OCR, so the chapter states no number); do it twice; plan, control and monitor testing; involve the customer formally). Page numbers not cited in the chapter
because the copy's numbering (328–336) differs from the original's (1–9).

**NASA (2021).** *NASA Work Breakdown Structure (WBS) Handbook* (NASA/SP-20210023927, November 2021). Copy:
https://www.nasa.gov/wp-content/uploads/2023/08/nasa-work-breakdown-structure-handbook.pdf. Opened: front matter, list
of figures, the definition of a WBS, Section 3.4.1. Relied on: "a product-oriented family tree that identifies the
hardware, software, services, and all other deliverables required to achieve an end project objective"; purpose to
"subdivide the project's work content into manageable segments"; it "identifies the total project work to be performed";
the top-down procedure of Section 3.4.1 (pp. 29–30); figures 3-15 and 3-16 titled "Unsuitable Non-Product,
Phase-Oriented WBS" and "Unsuitable Functional/Organizational Oriented WBS" (list of figures only; the figures
themselves were not examined).

**Wirth, N. (1971).** Program development by stepwise refinement. *Communications of the ACM, 14*(4), 221–227. Copy:
https://john.cs.olemiss.edu/~hcc/csci658/notes/localcopy/WirthStepwiseRefinement.pdf (scan with OCR; the ETH copy had no
text layer). Opened: abstract and introduction (p. 221) and searched the rest. Relied on: programming as "a sequence of
design decisions concerning the decomposition of tasks into subtasks and of data into data structures"; "In each step,
one or several instructions of the given program are decomposed into more detailed instructions"; termination at the
facilities of the computer or language; "Every refinement step implies some design decisions. It is important that these
decision be made explicit".

**Dijkstra, E. W. (1968).** The structure of the "THE"-multiprogramming system. *Communications of the ACM, 11*(5),
341–346. Read as the EWD196 manuscript transcription: https://www.cs.utexas.edu/~EWD/transcriptions/EWD01xx/EWD196.html.
Opened: whole text. Relied on: the three guiding principles (first: "hold out against all pressure to incorporate such
system expansions that would only result into a purely quantitative increase of the total amount of work to be done");
the system "admits a strict hierarchical structure", levels 0–5 and the abstraction each achieves (processors, pages,
console "having disappeared from the picture"); the "harmonious society" of co-operating sequential processes;
"Reprogramming on account of a change of specifications has been rare"; testing "Starting at level 0 … each time adding
… the next level only after the previous level has been thoroughly tested"; exploding "relevant states" without the
hierarchy; the conclusion on the designer's responsibility to make the mechanism "so highly structured" that each stage's
relevant test cases are few. Caveat: wording follows the EWD manuscript, which may differ slightly from the CACM print.

**Parnas, D. L. (1972).** On the criteria to be used in decomposing systems into modules. *Communications of the ACM,
15*(12), 1053–1058. Copy: https://www.win.tue.nl/~wstomv/edu/2ip30/references/criteria_for_modularization.pdf. Opened:
whole paper. Relied on: the conclusion ("almost always incorrect to begin the decomposition of a system into modules on
the basis of a flowchart"; begin "with a list of difficult design decisions or design decisions which are likely to
change. Each module is then designed to hide such a decision from the others"); modules of the second decomposition "no
longer correspond to steps in the processing"; the "Hierarchical Structure" section citing Dijkstra. Page numbers not
cited (sections not mapped to pages).

**Conway, M. E. (1968).** How do committees invent? *Datamation, 14*(4), 28–31. Copy (author's site):
http://www.melconway.com/Home/pdf/committees.pdf. Opened: whole article. Relied on: "The basic thesis of this article is
that organizations which design systems (in the broad sense used here) are constrained to produce designs which are
copies of the communication structures of these organizations"; the homomorphism; "a design effort should be organized
according to the need for communication"; "Because the design which occurs first is almost never the best possible, the
prevailing system concept may need to change. Therefore, flexibility of organization is important to effective design";
"To the extent that an organization is not completely flexible in its communication structure, that organization will
stamp out an image of itself in every design it produces." Venue and volume from the bibliographic record; page 28 seen
in the copy.

**Wake, B. (2003, August 17).** INVEST in good stories, and SMART tasks. *XP123*.
https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/. Opened: whole article. Relied on: the INVEST
qualities; "Independent … we'd like them to not overlap in concept, and we'd like to be able to schedule and implement
them in any order. We can't always achieve this".

**Mountain Goat Software (n.d.).** *User stories: What they are, how to write them, and examples.*
https://www.mountaingoatsoftware.com/agile/user-stories (accessed 2026-11-30). Opened: whole page. No individual author
is named on the page (it is the site of Mike Cohn's company); cited under the company. Relied on: the template "As a
[type of user], I [need/want/am required] to [do something], so that [reason or benefit]"; the sentence as "a reminder to
have a conversation"; "An epic is a large story"; "As the epic gets closer to development, it should be split into
smaller stories the team can finish"; "Create payment-token database table" is "probably a task".

**Schwaber, K., & Sutherland, J. (2020).** *The Scrum Guide.* https://scrumguides.org/scrum-guide.html. Opened: the
Product Owner and Product Goal sections. Relied on: the Product Owner's accountabilities (quoted with the original
capitalisation); "The Product Goal is the long-term objective for the Scrum Team. They must fulfill (or abandon) one
objective before taking on the next."

**Beck, K., et al. (2001).** *Principles behind the Agile Manifesto.* https://agilemanifesto.org/principles.html. Opened:
whole page. Relied on: "Working software is the primary measure of progress"; "Simplicity--the art of maximizing the
amount of work not done--is essential".

**Erol, K., Hendler, J., & Nau, D. S. (1994).** HTN planning: Complexity and expressivity. In *Proceedings of the
Twelfth National Conference on Artificial Intelligence (AAAI-94)*. Copy: https://www.cs.umd.edu/~nau/papers/erol1994htn.pdf.
Opened: whole paper (the copy's header carries no venue; venue from the bibliographic record; pages not cited). Relied
on: methods as pairs $(t, d)$; planning by decomposing non-primitive tasks; HTNs more expressive than STRIPS-style
operators; undecidable even without variables when two non-primitive tasks may be unordered; compound tasks compared with
non-terminals of a context-free grammar; conclusion that interactions among non-primitive tasks are the hardest part and
interleaving makes planning undecidable.

**Qian, C., et al. (2024).** ChatDev: Communicative agents for software development. *Proceedings of ACL 2024*
(arXiv:2307.07924). Opened: abstract page and the arXiv HTML full text, Section 3.1. Relied on: "ChatDev thus adopts the
core principles of the waterfall model, using a chat chain … with sequential phases …, each comprising sequential
subtasks"; three phases design, coding, testing and their subtasks; instructor and assistant agents. ACL acceptance from
the arXiv comment.

## Abstract or publisher page read

**Sacerdoti, E. D. (1975).** The nonlinear nature of plans. *Proceedings of the Fourth International Joint Conference on
Artificial Intelligence*, 206–213. IJCAI page: https://ijcai.org/proceedings/1975/31 (abstract and page range). The only
full-text copy found (cs.uky.edu, a DTIC scan) has no text layer and was not read. Relied on: plans as "a partial ordering
of actions with respect to time"; "avoiding premature commitments to a particular order for achieving subgoals".

**Yao, S., et al. (2023).** ReAct: Synergizing reasoning and acting in language models. *ICLR 2023* (arXiv:2210.03629).
Abstract page. Relied on: interleaved reasoning traces and actions; what each contributes.

**Wang, L., et al. (2023).** Plan-and-Solve prompting: Improving zero-shot chain-of-thought reasoning by large language
models (arXiv:2305.04091). Abstract page. Relied on: "devising a plan to divide the entire task into smaller subtasks,
and then carrying out the subtasks according to the plan"; aimed at missing-step errors.

**Shen, Y., et al. (2023).** HuggingGPT: Solving AI tasks with ChatGPT and its friends in Hugging Face (arXiv:2303.17580).
Abstract page. Relied on: the LLM as "a controller" doing task planning, model selection, execution and summary.

**Hong, S., et al. (2024).** MetaGPT: Meta programming for a multi-agent collaborative framework (arXiv:2308.00352, v7).
Abstract page. Relied on: SOPs encoded into prompt sequences; "assembly line paradigm"; motivation from "cascading
hallucinations caused by naively chaining LLMs".

**Wu, Q., et al. (2023).** AutoGen: Enabling next-gen LLM applications via multi-agent conversation (arXiv:2308.08155).
Abstract page. Relied on: conversing agents combining LLMs, human inputs and tools.

**Jimenez, C. E., et al. (2024).** SWE-bench: Can language models resolve real-world GitHub issues? *ICLR 2024*
(arXiv:2310.06770). Abstract page. Relied on: 2,294 problems from 12 Python repositories; cross-file coordination; best
model (Claude 2) 1.96% at publication.

**Yang, J., et al. (2024).** SWE-agent: Agent-computer interfaces enable automated software engineering
(arXiv:2405.15793). Abstract page. Relied on: custom agent-computer interface; 12.5% pass@1 on SWE-bench.

**Hou, X., et al. (2024).** Large language models for software engineering: A systematic literature review
(arXiv:2308.10620). Abstract page. Relied on: 395 papers from January 2017 to January 2024; four research questions.

**Shneiderman, B. (2020).** Human-centered artificial intelligence: Reliable, safe & trustworthy (arXiv:2002.04087;
UMD HCIL-2020-01). Abstract page. Relied on: high human control and high automation together; the three aims of the
HCAI framework.

## Located but not read, therefore not cited
Project Management Institute, *Practice Standard for Work Breakdown Structures*; Cohn, *User Stories Applied* (2004);
Brooks, *The Mythical Man-Month* and "No Silver Bullet"; requirements-engineering goal models (e.g. KAOS, i*); post-2024
agent-evaluation literature. Named in Section 2.10 as limits of the review.

## Open items before submission
1. Royce's software specification-size figure (OCR garbled): if a number is wanted in Section 2.2.1, read it from a
   clean copy.
2. Erol, Hendler & Nau (1994): confirm page range from the AAAI proceedings record if pages are wanted.
3. Dijkstra (1968): wording follows the EWD196 transcription; check against the CACM print if a page-cited quotation is
   required.
