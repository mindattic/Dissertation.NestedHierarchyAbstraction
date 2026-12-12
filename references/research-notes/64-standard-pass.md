# Research notes: standard pass on Chapter 2 (DNHA-T64)

Research pass of 11 December 2026 for Chapter 2, Background. Two jobs: bring the chapter to the writing standard
(locators, hypotheses, balance, register), and widen its literature in five thin areas (process models, hybrid methods,
work breakdown structures, modularity and mirroring, language-model agents in software engineering). Every work below
was opened in this pass: PDFs were downloaded and their text extracted locally (`pdftotext -layout`), arXiv abstracts
were read verbatim through the arXiv export API, and each quotation used in the chapter was found in that text.
Bibliographic details were checked against the Crossref record (`api.crossref.org/works/<DOI>`), and every DOI given
was resolved through `https://doi.org/<DOI>` on 11 December 2026. Nothing here was filled from memory. Levels are as
defined in `references/VERIFICATION.md` and Appendix A: full text read | abstract or publisher page read | record
located.

## Process models

### Boehm1988
- Boehm, B. W. (1988). A spiral model of software development and enhancement. *Computer, 21*(5), 61–72.
  https://doi.org/10.1109/2.59
- Verification: full text read. Retyped copy without the journal's pagination (cse.msu.edu course copy,
  `~cse435/Homework/HW3/boehm.pdf`), whole text; venue, volume, issue and pages from Crossref; DOI resolves to IEEE
  Xplore document 59. The University of Washington copy found by search returned "Not Found". Locators are the
  paper's section headings, because the copy carries no page numbers.
- Content: the spiral model is "a risk-driven approach to the software process rather than a primarily
  document-driven or code-driven process" (introduction). Section "Background on software process models": "A primary
  source of difficulty with the waterfall model has been its emphasis on fully elaborated documents as completion
  criteria for early requirements and design phases"; suitable "for some classes of software, such as compilers or
  secure operating systems", but "it does not work well for many classes of software, particularly interactive
  end-user applications. Document-driven standards have pushed many projects to write elaborate specifications of
  poorly understood user interfaces and decision support functions, followed by the design and development of large
  quantities of unusable code." Section "Using the spiral model" (subsection "Spiral model features"): "Great amounts
  of detail are not necessary unless the absence of such detail jeopardizes the project"; the worked example's
  rethinking avoided code rework "that would have been necessary if the detailed design of the UDF tool had proceeded
  in a purely deductive, top-down fashion from the original UDF requirements specification".
- Use: Chapter 2, Section 2.2.1 (counter-evidence to the complete specification written before construction);
  Sections 2.4 and 2.9.

## Hybrid plan-driven and agile methods (HELENA)

### Kuhrmann2017 (level raised)
- Kuhrmann, M., Diebold, P., Münch, J., Tell, P., Garousi, V., Felderer, M., Trektere, K., McCaffery, F., Linssen, O.,
  Hanser, E., & Prause, C. R. (2017). Hybrid software and system development in practice: Waterfall, Scrum, and beyond.
  In *Proceedings of the 2017 International Conference on Software and System Process (ICSSP 2017)* (pp. 30–39). ACM.
  https://doi.org/10.1145/3084100.3084104
- Verification: full text read. Authors' ACM preprint on the University of Luxembourg repository
  (`orbilu.uni.lu/bitstream/10993/31353/1/HELENA-ICSSP paper-preprint.pdf`), all eight pages. The preprint's DOI field
  is a placeholder; the DOI is from Crossref and resolves to the ACM page. Previously recorded as record located with an
  abstract summary (Appendix A, Section A.6). Locators are sections (the preprint is not paginated as the proceedings).
- Content: Section 1 defines a hybrid approach as "any combination of agile and traditional (plan-driven or rich)
  approaches that an organizational unit adopts and customizes to its own context needs". Abstract (verbatim):
  results "from 69 study participants"; "most combinations follow a pattern in which a traditional process model
  serves as framework in which several fine-grained (agile) practices are plugged in"; hybrids are "independent from
  the company size and external triggers"; "the results of a natural process evolution, which is mainly driven by
  experience, learning, and pragmatism". Section 4.5: "risk management and configuration management implemented in a
  more traditional way, while the activities around requirements engineering, implementation, integration, and
  testing tend to be implemented in a more agile fashion"; the data support West's "Water-Scrum-Fall" claim.
  Limitation stated by the authors: 69 participants, mostly from a limited set of regions.
- Use: Chapter 2, Section 2.4.1 (definition, frame-with-practices pattern, discipline-level split); Table 2.1.

### Klunder2019 (level raised)
- Klünder, J., Hebig, R., Tell, P., Kuhrmann, M., Nakatumba-Nabende, J., Heldal, R., et al. (2019). Catching up with
  method and process practice: An industry-informed baseline for researchers. In *Proceedings of ICSE-SEIP 2019*
  (pp. 255–264). IEEE. https://doi.org/10.1109/ICSE-SEIP.2019.00036
- Verification: full text read. arXiv:2101.12383 PDF (authors' version with the full citation on its cover), all
  eight pages. Previously abstract read. Locators are the paper's numbered findings.
- Content: Finding 1: "In total, 76.8% (562 out of 732) of the reported cases" use hybrid methods. Section IV-C:
  "most hybrid methods evolve over time based on learning from past projects (78.5%)"; Finding 4: "The most common way
  to devise hybrid development methods is evolution, followed by planning as part of SPI initiatives."
- Use: Chapter 2, Section 2.4.1.

### Tell2019
- Tell, P., Klünder, J., Küpper, S., Raffo, D., MacDonell, S. G., Münch, J., Pfahl, D., Linssen, O., & Kuhrmann, M.
  (2019). What are hybrid development methods made of? An evidence-based characterization. In *Proceedings of the
  2019 IEEE/ACM International Conference on Software and System Processes (ICSSP 2019)* (pp. 105–114). IEEE.
  https://doi.org/10.1109/ICSSP.2019.00022
- Verification: full text read. arXiv:2101.08016 PDF (authors' version carrying the full citation), all eight pages;
  Crossref confirms title, authors, venue and pages; DOI resolves to IEEE Xplore document 8812870. Locators are
  findings and sections.
- Content: 1,467 data points from the HELENA survey (abstract). Finding 1: hybrid use showed no dependence on company
  size or industry sector and "can be considered state of practice across companies of all sizes and in all industry
  sectors". Finding 2: the core groups of combined methods "are based on eight base methods that provide the frame
  for hybrid development methods". Section 4-B: Scrum the most selected method (674 participants); "Water-Scrum-Fall"
  combination used by 380 participants. Section 5-B: hybrid methods "are heavily composed of (mostly technical)
  practices that have been used in software development for decades, namely Code Review, Coding Standards and Release
  Planning".
- Use: Chapter 2, Section 2.4.1; Table 2.1.

### Kuhrmann2022 (level raised)
- Kuhrmann, M., Tell, P., Hebig, R., Klünder, J., Münch, J., Linssen, O., et al. (2022). What makes agile software
  development agile? *IEEE Transactions on Software Engineering*. https://doi.org/10.1109/TSE.2021.3099532
- Verification: full text read. arXiv:2109.11435 PDF (authors' version; its cover gives "pp. TBC"), all pages.
  Previously abstract read. Volume, issue and pages still not confirmed in this pass.
- Content: abstract: 556 data points; "only a small number of participants operate their projects in a purely
  traditional or agile manner (under 15%)"; "there are no methods or practices that explicitly guarantee or prevent
  agility"; "agility cannot be defined solely at the process level". Finding 1a (Section 4.2): most project
  disciplines trend towards agile; Quality Management, Configuration Management and Transition and Operation are
  balanced; Risk Management trends towards traditional. Finding 1b: about 15 per cent implement all disciplines
  consistently. Finding 2: "Compared to the selection of methods used, the selection of practices used has a
  stronger effect on the degree of agility of a given discipline." Section 5.2: projects using SAFe or LeSS "nearly
  always employ traditional methods".
- Use: Chapter 2, Section 2.4.1.

## Work breakdown structures

### GAO2020
- U.S. Government Accountability Office. (2020). *Cost estimating and assessment guide: Best practices for developing
  and managing program costs* (GAO-20-195G). https://www.gao.gov/products/gao-20-195g
- Verification: full text read (Chapter 7, the work breakdown structure, pp. 55–69, and the guide's front matter).
  Copy opened: the PDF re-hosted by the U.S. Department of Energy
  (`energy.gov/sites/default/files/2024-08/gao-20-195g.pdf`), whose pages carry "GAO-20-195G Cost Estimating and
  Assessment Guide" and printed page numbers. No DOI.
- Content: p. 56: a WBS "deconstructs a program's end product into smaller specific elements"; it "is initially set
  up when a program is established and becomes successively detailed over time as more information becomes known about
  the program"; "Establishing a product-oriented WBS is a best practice because it allows a program to track cost and
  schedule by defined deliverables". p. 58: "In a WBS, the sum of a parent's children must equal the parent", so that
  "each element is defined and related to only one work effort". p. 60, note 14: "there should not be WBS elements for
  various functional activities like design engineering, logistics, risk, or quality, because these efforts should be
  embedded in each activity".
- Use: Chapter 2, Section 2.2.2 (coverage made exact; product orientation; progressive elaboration as a tension with
  the specification written at the outset); Sections 2.9 and Table 2.1.

### PMI2019 (still not opened)
- Project Management Institute. (2019). *Practice standard for work breakdown structures* (3rd ed.).
- Verification: record located only. The ANSI web-store preview of the second edition (2006) returned an HTML
  page, not the PDF; no copy of the third edition could be opened. Not cited in Chapter 2; named in Section 2.10.

## Modularity and mirroring

### Parnas1985
- Parnas, D. L., Clements, P. C., & Weiss, D. M. (1985). The modular structure of complex systems. *IEEE Transactions
  on Software Engineering, SE-11*(3), 259–266. https://doi.org/10.1109/TSE.1985.232209
- Verification: full text read. Retyped copy without journal pagination (olemiss.edu,
  `~hcc/csci555/notes/localcopy/Parnas_Modular_Structure.pdf`), whole text; bibliographic details from Crossref; DOI
  resolves to IEEE Xplore document 1702002. Locators are section numbers.
- Content: Section II: "A module is a work assignment for a programmer or programmer team"; with "25 or fewer
  modules careful inspection may suffice to make sure that nothing has been overlooked. With hundreds of modules we
  found that impossible. We realized that the use of information hiding could backfire"; the authors "had to find a
  way to work with small lists of modules so that we could prepare convincing arguments that each list was complete";
  "the modules have been organized into a tree-structured hierarchy; each nonterminal node in the tree represents a
  module that is composed of the modules represented by its descendents", documented in a module guide.
- Use: Chapter 2, Section 2.3.3; Table 2.1; Section 2.10 (second gap).

### MacCormack2012
- MacCormack, A., Baldwin, C., & Rusnak, J. (2012). Exploring the duality between product and organizational
  architectures: A test of the "mirroring" hypothesis. *Research Policy, 41*(8), 1309–1324.
  https://doi.org/10.1016/j.respol.2012.04.011
- Verification: abstract read, in the authors' accepted manuscript on Harvard DASH
  (`dash.harvard.edu/bitstream/handle/1/34403525/...`); the body was not read. Crossref confirms the details.
- Content: the mirroring hypothesis predicts that loosely coupled organisations develop more modular designs; "We
  find strong evidence to support the mirroring hypothesis. In all of the pairs we examine, the product developed by
  the loosely-coupled organization is significantly more modular than the product from the tightly-coupled
  organization." The manuscript gives the largest difference as "up to a factor of eight"; a search-engine summary of
  the published version gave "a factor of six". The chapter states no factor.
- Use: Chapter 2, Section 2.8 (evidence for mirroring in software).

### ColferBaldwin2016
- Colfer, L. J., & Baldwin, C. Y. (2016). The mirroring hypothesis: Theory, evidence, and exceptions. *Industrial and
  Corporate Change, 25*(5), 709–738. https://doi.org/10.1093/icc/dtw027
- Verification: abstract or publisher page read. The published article (journal pagination) on Harvard DASH,
  `dash.harvard.edu/bitstream/1/33785675/1/colfer,baldwin_mirroring-hypothesis.pdf`; abstract and introduction (pp.
  709–710) read, the review body not read.
- Content: p. 709 (abstract): a review of 142 empirical studies; industry and firm studies "indicate that mirroring
  is a prevalent pattern but not universal"; firms can "break the mirror"; "studies of open collaborative projects,
  most of which focused on software, were not supportive of the hypothesis"; "digital technologies make possible new
  modes of coordination that enable groups to deviate from classical mirroring as seen in firms".
- Use: Chapter 2, Section 2.8 (counter-evidence to applying Conway's thesis to a digitally coordinated organisation);
  Section 2.9.

### HerbslebGrinter1999
- Herbsleb, J. D., & Grinter, R. E. (1999). Splitting the organization and integrating the code: Conway's law
  revisited. In *Proceedings of the 21st International Conference on Software Engineering (ICSE '99)* (pp. 85–95).
  ACM. https://doi.org/10.1145/302405.302455
- Verification: full text read. Scan with OCR on the second author's faculty page
  (`faculty.cc.gatech.edu/~beki/c10.pdf`), all eleven pages, which carry the printed page numbers 85–95.
- Content: p. 85 (abstract): integration "turned out to be the most difficult part" of a geographically distributed
  project; "Coordination problems were greatly exaggerated across sites, largely because of the breakdown of informal
  communication channels"; multi-site development "can benefit to some extent from stable plans, processes, and
  specifications. The inherently unpredictable aspects of projects, however, require communication channels that can
  be invoked spontaneously". p. 94: "Since designs never exhibit perfect modularity and are never error-free, process
  execution is rarely flawless, and the world is never completely predictable, informal communication will be
  essential to maintain project coordination"; recommendations to "Attend to Conway's Law" and to split only
  well-understood products whose plans, processes and interfaces are stable.
- Use: Chapter 2, Section 2.8 (written specifications not sufficient as the only channel; integration as the locus of
  difficulty); Section 2.9.

## The human's place

### Bainbridge1983
- Bainbridge, L. (1983). Ironies of automation. *Automatica, 19*(6), 775–779.
  https://doi.org/10.1016/0005-1098(83)90046-8
- Verification: full text read. Scan of the journal pages (gwern.net copy, `doc/sociology/technology/1983-bainbridge.pdf`),
  all five pages with printed page numbers 775–779; Crossref confirms the details.
- Content: p. 775: "the designer who tries to eliminate the operator still leaves the operator to do the tasks which
  the designer cannot think how to automate", so the operator "can be left with an arbitrary collection of tasks".
  p. 776: "it is impossible for even a highly motivated human being to maintain effective visual attention towards a
  source of information on which very little happens, for more than about half an hour. This means that it is
  humanly impossible to carry out the basic function of monitoring for unlikely abnormalities". p. 777: "If the human
  operator must monitor the details of computer decision making then, ironically, it is necessary for the computer to
  make these decisions using methods and criteria, and at a rate, which the operator can follow"; otherwise the
  operator "will be unable to trace back through the system's decision sequence"; "Perhaps the final irony is that it
  is the most successful automated systems, with rare need for manual intervention, which may need the greatest
  investment in human operator training."
- Use: Chapter 2, Section 2.7 (the strongest argument against the Visionary-at-the-source arrangement found);
  Sections 2.9 and 2.10 (fifth gap).

## Language-model agents in software engineering

### Fan2023
- Fan, A., Gokkaya, B., Harman, M., Lyubarskiy, M., Sengupta, S., Yoo, S., & Zhang, J. M. (2023). Large language
  models for software engineering: Survey and open problems. In *2023 IEEE/ACM International Conference on Software
  Engineering: Future of Software Engineering (ICSE-FoSE)* (pp. 31–53). IEEE.
  https://doi.org/10.1109/ICSE-FoSE59343.2023.00008
- Verification: abstract read (arXiv:2310.03533v4, the same title and authors; Crossref confirms the published
  version, and the DOI resolves to IEEE Xplore document 10449667).
- Content: applications "right across the spectrum of Software Engineering activities"; "these very same emergent
  properties also pose significant technical challenges; we need techniques that can reliably weed out incorrect
  solutions, such as hallucinations"; "the pivotal role that hybrid techniques (traditional SE plus LLMs) have to
  play".
- Use: Chapter 2, Section 2.6.1 (scope of the field).

### Liu2026
- Liu, J., Wang, K., Chen, Y., Peng, X., Chen, Z., Zhang, L., & Lou, Y. (2026). Large language model-based agents for
  software engineering: A survey. *ACM Transactions on Software Engineering and Methodology*.
  https://doi.org/10.1145/3796507
- Verification: abstract read (arXiv:2409.02977v2, "Accepted by TOSEM"; Crossref gives the published version online
  5 March 2026, no volume or issue yet).
- Content: collects 124 papers on LLM-based agents for software engineering, categorised from the software
  engineering and the agent perspectives; discusses open challenges.
- Use: Chapter 2, Section 2.6.1.

### He2025
- He, J., Treude, C., & Lo, D. (2025). LLM-based multi-agent systems for software engineering: Literature review,
  vision, and the road ahead. *ACM Transactions on Software Engineering and Methodology, 34*(5), 1–30.
  https://doi.org/10.1145/3712003
- Verification: abstract read (arXiv:2404.04834v4 of 18 July 2025; Crossref confirms the published version; the
  arXiv title lacks the serial comma of the published title).
- Content: a systematic review mapping LLM-based multi-agent (LMA) applications across the stages of the development
  life cycle; two case studies of state-of-the-art frameworks; a research agenda; a vision of "fully autonomous,
  scalable, and trustworthy LMA systems".
- Use: Chapter 2, Section 2.6.1.

### Huang2023
- Huang, D., Zhang, J. M., Luck, M., Bu, Q., Qing, Y., & Cui, H. (2023). *AgentCoder: Multi-agent-based code
  generation with iterative testing and optimisation* (arXiv:2312.13010). arXiv. https://arxiv.org/abs/2312.13010
- Verification: abstract read (v3, 24 May 2024). No published version was found in Crossref; cited as a preprint.
- Content: a programmer agent, a test designer agent and a test executor agent; the programmer refines code "based on
  the test executor agent's feedback"; reported 96.3 and 91.8 per cent pass@1 on HumanEval and MBPP with GPT-4.
- Use: Chapter 2, Section 2.6.2 (another role-based decomposition; no figures used).

### Cemri2025
- Cemri, M., Pan, M. Z., Yang, S., Agrawal, L. A., Chopra, B., Tiwari, R., Keutzer, K., Parameswaran, A., Klein, D.,
  Ramchandran, K., Zaharia, M., Gonzalez, J. E., & Stoica, I. (2025). Why do multi-agent LLM systems fail? In
  *Advances in Neural Information Processing Systems 38 (NeurIPS 2025), Datasets and Benchmarks Track*
  (pp. 135676–135729). https://doi.org/10.52202/085713-4082
- Verification: full text read in the relevant sections (arXiv:2503.13657v3, which carries the NeurIPS 2025 Datasets
  and Benchmarks footer): abstract, Figure 1, Section 4 and Section 5.3. Crossref confirms the proceedings record;
  the DOI resolves to the Curran proceedings page.
- Content: abstract: "their performance gains on popular benchmarks are often minimal"; 1,600+ annotated traces from
  seven frameworks; 14 failure modes in three categories (system design issues, inter-agent misalignment, task
  verification). Figure 1 (prevalence in 1,642 traces): step repetition 15.7 per cent, reasoning-action mismatch 13.2,
  unaware of termination conditions 12.4, disobey task specification 11.8. Section 4: FC1 failures "often reflect
  flaws in pre-execution design choices regarding system architecture, prompt instructions, or state management".
  Section 5.3: "good MAS design requires organizational understanding"; workflow and prompt changes gave "max
  improvements of 15.6%" with the same model.
- Use: Chapter 2, Section 2.6.2 (evidence both for the primacy of structure and against multi-agent gains); Section 2.9.

### Xia2024
- Xia, C. S., Deng, Y., Dunn, S., & Zhang, L. (2024). *Agentless: Demystifying LLM-based software engineering agents*
  (arXiv:2407.01489). arXiv. https://arxiv.org/abs/2407.01489
- Verification: abstract read (v2, 29 October 2024). Published, retitled, as "Demystifying LLM-based software
  engineering agents", *Proceedings of the ACM on Software Engineering, 2*(FSE), 801–824 (2025),
  https://doi.org/10.1145/3715754 (Crossref; DOI resolves). The preprint is cited because only its abstract was read.
- Content: "a simplistic three-phase process of localization, repair, and patch validation, without letting the LLM
  decide future actions or operate with complex tools"; 32.00 per cent (96 correct fixes) on SWE-bench Lite at a cost
  of $0.70, "the highest performance ... and low cost ... compared with all existing open-source software agents"; the
  authors also found problematic issues in SWE-bench Lite and built a filtered subset.
- Use: Chapter 2, Section 2.6.2 (counter-evidence: elaborate agent organisation not shown necessary); Section 2.9.

### Watanabe2026
- Watanabe, M., Li, H., Kashiwa, Y., Reid, B., Iida, H., & Hassan, A. E. (2026). On the use of agentic coding: An
  empirical study of pull requests on GitHub. *ACM Transactions on Software Engineering and Methodology, 35*(10),
  1–24. https://doi.org/10.1145/3798166
- Verification: abstract read (arXiv:2509.14745v3; Crossref confirms the published version with the same title and
  authors).
- Content: 567 pull requests generated with Claude Code across 157 open-source projects; "83.8% of these
  agent-assisted PRs are eventually accepted and merged"; 54.9 per cent of merged PRs integrated without further
  modification; the rest needed human revision, "especially for bug fixes, documentation, and adherence to
  project-specific standards".
- Use: Chapter 2, Section 2.6.3.

### Li2025
- Li, H., Zhang, H., & Hassan, A. E. (2025). *The rise of AI teammates in software engineering (SE) 3.0: How
  autonomous coding agents are reshaping software engineering* (arXiv:2507.15003). arXiv.
  https://arxiv.org/abs/2507.15003
- Verification: abstract read (v1, 20 July 2025). No published version with this title was found in Crossref.
- Content: the AIDev dataset, more than 456,000 pull requests by five agents across 61,000 repositories and 47,000
  developers; agents' PRs "are accepted less frequently"; faster submissions that "are structurally simpler (via code
  complexity metrics)".
- Use: Chapter 2, Section 2.6.3 (contrasting acceptance evidence); Section 2.9.

### Becker2025
- Becker, J., Rush, N., Barnes, E., & Rein, D. (2025). *Measuring the impact of early-2025 AI on experienced
  open-source developer productivity* (arXiv:2507.09089). arXiv. https://arxiv.org/abs/2507.09089
- Verification: abstract read (v2, 25 July 2025).
- Content: randomised controlled trial, 16 experienced developers, 246 tasks in mature projects; developers forecast a
  24 per cent reduction in completion time and afterwards estimated 20 per cent; "allowing AI actually increases
  completion time by 19%"; experts in economics and ML had predicted 39 and 38 per cent reductions; the authors judge
  the slowdown unlikely to be primarily an artefact of the design.
- Use: Chapter 2, Section 2.6.3 (counter-evidence on speed-up; the gap between self-report and measurement as a
  caution for the case study); Section 2.9.

## Existing sources: locators found in this pass

- Parnas (1972), CACM scan (win.tue.nl), whose pages carry 1053–1058: "no longer correspond to steps in the
  processing" p. 1056; the "Hierarchical Structure" section ("in the sense illustrated by Dijkstra") p. 1057; the
  conclusion ("almost always incorrect ... on the basis of a flowchart"; "list of difficult design decisions") p. 1058.
- Erol, Hendler and Nau (1994), author copy (cs.umd.edu), six pages, proceedings range 1123–1128. The copy has no printed page numbers. Pages were first assigned by position in the paper; the coordinator withdrew them, since a page inferred by position is not a page seen, and the citations in Chapters 2 to 4 carry no locator until the printed proceedings are checked.
- NASA (2021): the definition, purpose and "total project work" sentences are on p. 9 (printed page 9 of the PDF).
- Sacerdoti (1975): p. 206, from the ledger (Appendix A, Section A.1).
- Schwaber and Sutherland (2020): sections "Product Owner" and "Product Goal", from the ledger.
- Hou et al. (2024) was published as *ACM Transactions on Software Engineering and Methodology, 33*(8), 1–79,
  https://doi.org/10.1145/3695988 (Crossref; DOI resolves). The reference list cites the arXiv preprint.

## Considered and not cited
- Baldwin and Clark's chapter "Modularity in the design of complex engineering systems" (2006) and *Design Rules*
  (2000): no copy opened (the DASH link found by search served a different working paper, Baldwin 2015, "Bottlenecks,
  modules and dynamic architectural capabilities", which was not used).
- Boehm and Turner (2003): no full text found in this pass; stays at its recorded level.
- West et al. (2011), "Water-Scrum-Fall" (Forrester): seen only as cited in the HELENA papers; not cited.
- Ehsani et al. (2026), "Where do AI coding agents fail?" (MSR 2026): seen only as a Crossref search record; not
  opened, not cited.

## Corrections to the draft

1. Section 2.1 named "Appendix 90" (a file number) for the verification ledger; corrected to Appendix A.
2. "Erol, Hendler & Nau, 1994" and "Kruchten, Nord & Ozkaya, 2012" used three-author forms; APA 7 uses "et al." from
   the first citation. Corrected to Erol et al. (1994) and Kruchten et al. (2012).
3. Section 2.4.1 said the hybrid studies do not say where the agile work belongs "in the abstracts read". The full
   texts do report a tendency by project discipline (Kuhrmann et al., 2017, Section 4.5; Kuhrmann et al., 2022,
   Finding 1a); the chapter now reports it and narrows the gap to the absence of a structural rule within a plan's
   hierarchy.
4. Section 2.2.1 said the paper "is usually remembered as" the origin of a rigid sequence and that the qualifying
   sentence "is usually forgotten"; neither claim about reception had a source. Restated without the claims.
5. Section 2.8 presented the Conway reading for agent organisations as a prediction ("Conway's law predicts") and as
   "the strongest argument" for the paradigm; restated as a hypothesis, qualified by the mirroring evidence. The claim
   that an agent organisation "can be restructured far more cheaply" is restated as an untested hypothesis.
6. Section 2.9 said the whole product "can be put on paper at the outset" at low cost; restated as a hypothesis.
7. Intensifiers cut: "unusually close precedent", "almost exactly the role", "something more interesting", "one
   important respect".
8. Section 2.10's list of unread works said the hybrid-process studies were read only at abstract level; three of the
   four are now read in full, and the list now names the agent surveys and field studies read only at abstract level.

## Synthesis notes

- The new evidence is weighted against the method at least as much as for it. Against: Boehm (1988) on fully
  elaborated documents as early completion criteria; GAO (2020) on progressive elaboration; the HELENA finding that
  hybrids are evolved rather than designed; Cemri et al. (2025) on small multi-agent gains and frequent departures from
  specification; Xia et al. (2024) on a fixed pipeline beating agents; Becker et al. (2025) on a measured slowdown;
  Bainbridge (1983) on monitoring by a distant human; Colfer and Baldwin (2016) and Herbsleb and Grinter (1999) on the
  limits of mirroring and of written specifications as the only channel. For: Parnas et al. (1985) on a tree of work
  assignments with small, provably complete sibling lists; GAO (2020) on product orientation and a parent equal to the
  sum of its children; MacCormack et al. (2012) on mirroring in software; Cemri et al. (2025) on the primacy of
  organisational design; Kuhrmann et al. (2017) on integration and testing being run more iteratively, consistent with
  placing iteration at the joints.
- Becker et al. (2025) also bears on Chapter 10 (threats to validity): developers' estimates of AI's effect were wrong
  in sign. The chapter cites it only to caution against self-report; Chapter 10 may wish to cite it too.
- Herbsleb and Grinter (1999) give a candidate explanation for the membranes: integration is where unplanned
  communication is needed. This is a reading, not a finding of the case.
- Open: find the printed pages of the Erol et al. (1994) passages in the proceedings; read the bodies of the agent
  surveys before the chapter relies on more than their abstracts; open the PMI standard and Baldwin and Clark (2000);
  confirm Kuhrmann et al. (2022) volume and pages.
