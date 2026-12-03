# Research notes: hardware as a level (DNHA-T50)

Verification pass of 2026-12-02 for the works cited in Chapter 6 ("Hardware Is a Level Too"). Three read-only research
agents located each candidate; every work below was then re-opened for this note: the PDF downloaded from the URL given
and its text extracted locally (`pdftotext`), or the HTML page fetched and stripped, and each quotation used in the
chapter was found in that text. Bibliographic details were checked against the Crossref record wherever a DOI exists
(`api.crossref.org/works/<DOI>`, 2 December 2026). Nothing here was filled from memory. Levels are as defined in
`references/VERIFICATION.md`.

## Architecture description

### ISO/IEC/IEEE 42010 (2022)
- ISO/IEC/IEEE. (2022). *Software, systems and enterprise: Architecture description* (ISO/IEC/IEEE 42010:2022).
- Opened: the publisher's preview sample of the 2022 edition (iTeh Standards sample PDF,
  `cdn.standards.iteh.ai/samples/74393/.../ISO-IEC-IEEE-42010-2022.pdf`): contents list, foreword, introduction,
  Clauses 1 to 4 and Clause 5 as far as 5.2.3. The ISO catalogue page and the Online Browsing Platform refused
  automated access. The 2011 edition was seen only as a scope and contents preview and is not cited.
- Relied on: Clause 1, "This document specifies requirements for the structure and expression of an architecture
  description (AD)", and "Architectures are not the subject of this document"; 3.8 architecture viewpoint, "set of
  conventions for the creation, interpretation and use of an architecture view (3.7) to frame one or more concerns
  (3.10)"; 3.10 concern, "matter of relevance or importance to a stakeholder"; 3.11 correspondence, "identified or named
  relationship between two or more architecture description elements", with the example list "equivalence, composition,
  refinement, consistency, traceability, dependency, constraint, satisfaction, and obligation".
- Not relied on: any claim about the body of Clauses 5 and 6 or Annex B. The visible text names no deployment or
  physical viewpoint; the chapter says only that the standard specifies how viewpoints are defined and is not itself a
  catalogue of them, which the scope sentence supports.
- Level: **abstract or publisher page read** (publisher preview, Clauses 1 to 5.2.3). Listed in `UNRETRIEVED.md`.

### Kruchten (1995)
- Kruchten, P. (1995). The 4+1 view model of architecture. *IEEE Software, 12*(6), 42–50.
  https://doi.org/10.1109/52.469759 (Crossref title; the author copy is headed "Architectural Blueprints--The '4+1'
  View Model of Software Architecture").
- Opened: author copy, https://www.cs.ubc.ca/~gregor/teaching/papers/4+1view-architecture.pdf ("Paper published in
  IEEE Software 12 (6) November 1995, pp. 42-50"), whole text. The copy keeps no journal page numbers, so none are cited.
- Relied on: the physical view "describes the mapping(s) of the software onto the hardware and reflects its distributed
  aspect"; "The software executes on a network of computers, or processing nodes (or just nodes for short)"; the
  elements "need to be mapped onto the various nodes"; the mapping "needs to be highly flexible and have a minimal impact
  on the source code itself"; the physical architecture "takes into account primarily the non-functional requirements
  ... availability, reliability (fault-tolerance), performance (throughput), and scalability"; "The various views are not
  fully orthogonal or independent"; "Processes and process groups are mapped onto the available physical hardware".
- Level: **full text read**.

### Brown (n.d.), C4 deployment diagram
- Brown, S. (n.d.). *Deployment diagram*. The C4 model. Retrieved 2 December 2026, from
  https://c4model.com/diagrams/deployment
- Opened: the page (whole), and the site's home page for authorship ("written by its creator Simon Brown").
- Relied on: a deployment diagram shows "how instances of software systems and/or containers in the static model are
  deployed on to the infrastructure within a given deployment environment"; "A deployment node represents where an
  instance of a software system/container is running"; "Deployment nodes can be nested."
- Level: **full text read** (web page).

## Coordination

### Gray & Cheriton (1989)
- Gray, C. G., & Cheriton, D. R. (1989). Leases: An efficient fault-tolerant mechanism for distributed file cache
  consistency. In *Proceedings of the Twelfth ACM Symposium on Operating Systems Principles (SOSP '89)* (pp. 202–210).
  ACM. https://doi.org/10.1145/74850.74870
- Opened: CMU course copy (scanned, OCR text layer),
  https://www.andrew.cmu.edu/course/15-440/assets/READINGS/gray1989.pdf, whole text.
- Relied on: "A lease is a contract that gives its holder specified rights over property for a limited period of time"
  (Section 2, p. 202); short terms "minimize the delay resulting from client and server failures"; the server "must
  delay writes to a file for which the failed client holds a lease until that lease expires"; "the correct functioning
  of leases requires only that clocks have a known bounded drift" (Section 5); "Failures result only in reduced
  performance, with their effect minimized by short lease terms" (Section 7). Abstract: "Non-Byzantine failures affect
  performance, not correctness".
- Level: **full text read** (OCR copy; page given only for the definition).

### Burrows (2006)
- Burrows, M. (2006). The Chubby lock service for loosely-coupled distributed systems. In *Proceedings of the 7th
  Symposium on Operating Systems Design and Implementation (OSDI '06)* (pp. 335–350). USENIX Association.
- Opened: https://www.usenix.org/legacy/event/osdi06/tech/full_papers/burrows/burrows.pdf, Sections 1 to 2.9 read.
  No DOI found; none given.
- Relied on (Section 2.1): to guard a file server, a client "would acquire a lock to become master, pass an additional
  integer (the lock acquisition count) with the write RPC, and add an if-statement to the file server to reject the
  write if the acquisition count is lower than the current value"; "distributed-consensus algorithms use quorums to make
  decisions"; "if a client system uses a lock service, even a single client can obtain a lock and make progress
  safely"; "a lock service reduces the number of servers needed for a reliable client system to make progress".
  (Section 2.3) a node's "lock generation number; this increases when the node's lock transitions from free to held".
  (Section 2.4) a sequencer "contains the name of the lock, the mode in which it was acquired (exclusive or shared), and
  the lock generation number"; the recipient server tests it and "if not, it should reject the request"; the lock-delay,
  bounded at "currently one minute", for servers that cannot check sequencers.
- Level: **full text read** (relevant sections).

### Kleppmann (2016)
- Kleppmann, M. (2016, February 8). *How to do distributed locking.* https://martin.kleppmann.com/2016/02/08/how-to-do-distributed-locking.html
- Opened: the post, whole.
- Relied on: "there are two reasons why you might want a lock in a distributed application: for efficiency or for
  correctness"; the efficiency case, "If the lock fails and two nodes end up doing the same piece of work, the result is
  a minor increase in cost"; a paused client: "if the GC pause lasts longer than the lease expiry period, and the client
  doesn't realise that it has expired, it may go ahead and make some unsafe change"; "a fencing token is simply a number
  that increases (e.g. incremented by the lock service) every time a client acquires the lock"; the storage service
  "rejects the request with token 33".
- Level: **full text read**. A blog post, not peer reviewed; cited for the fencing-token formulation only.

### Gilbert & Lynch (2002)
- Gilbert, S., & Lynch, N. (2002). Brewer's conjecture and the feasibility of consistent, available, partition-tolerant
  web services. *ACM SIGACT News, 33*(2), 51–59. https://doi.org/10.1145/564585.564601
- Opened: author copy, https://www.comp.nus.edu.sg/~gilbert/pubs/BrewersConjecture-SigAct.pdf, whole text.
- Relied on: Theorem 1 (Section 3.1), "It is impossible in the asynchronous network model to implement a read/write
  data object that guarantees the following properties: Availability, Atomic consistency in all fair executions
  (including those in which messages are lost)"; availability (Section 2.2), "every request received by a non-failing
  node in the system must result in a response"; Section 5, "it is impossible to reliably provide atomic, consistent
  data when there are partitions in the network".
- Level: **full text read**.

### Abadi (2012)
- Abadi, D. (2012). Consistency tradeoffs in modern distributed database system design: CAP is only part of the story.
  *Computer, 45*(2), 37–42. https://doi.org/10.1109/MC.2012.33
- Opened: author copy, https://cs.umd.edu/~abadi/papers/abadi-pacelc.pdf, whole text.
- Relied on (p. 41): "if there is a partition (P), how does the system trade off availability and consistency (A and
  C); else (E), when the system is running normally in the absence of partitions, how does the system trade off latency
  (L) and consistency (C)?"; and "the latency/consistency tradeoff (ELC) only applies to systems that replicate data".
- Level: **full text read**.

### Ongaro & Ousterhout (2014)
- Ongaro, D., & Ousterhout, J. (2014). In search of an understandable consensus algorithm. In *2014 USENIX Annual
  Technical Conference (USENIX ATC '14)* (pp. 305–319). USENIX Association.
- Opened: the extended version, https://raft.github.io/raft.pdf ("(Extended Version)", 18 pages), Sections 1, 2 and
  5.1 to 5.3. The conference PDF's usenix.org path returned 404; the quotations are from the extended version and the
  chapter cites it as such.
- Relied on: consensus algorithms "are fully functional (available) as long as any majority of the servers are
  operational ... Thus, a typical cluster of five servers can tolerate the failure of any two servers" (Section 2); "A
  Raft cluster contains several servers; five is a typical number, which allows the system to tolerate two failures"
  (Section 5.1); "A candidate wins an election if it receives votes from a majority of the servers in the full cluster"
  (Section 5.2). That a two-server cluster tolerates no failure is the chapter's arithmetic (a majority of two is two),
  not the paper's statement.
- Level: **full text read** (relevant sections, extended version).

### Lamport (2001)
- Lamport, L. (2001). Paxos made simple. *ACM SIGACT News, 32*(4), 51–58.
- Opened: https://lamport.azurewebsites.net/pubs/paxos-simple.pdf, whole text. No DOI given.
- Relied on (Section 2.2): "we can let a large enough set consist of any majority of the agents. Because any two
  majorities have at least one acceptor in common, this works if an acceptor can accept at most one value."
- Level: **full text read**.

## Zero trust

### Rose, Borchert, Mitchell & Connelly (2020)
- Rose, S., Borchert, O., Mitchell, S., & Connelly, S. (2020). *Zero trust architecture* (NIST Special Publication
  800-207). National Institute of Standards and Technology. https://doi.org/10.6028/NIST.SP.800-207
- Opened: https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-207.pdf; abstract, Sections 2, 2.1 and 2.2
  read.
- Relied on: abstract, "no implicit trust granted to assets or user accounts based solely on their physical or network
  location"; Section 2.1 (pp. 6–7), tenet 2, "All communication is secured regardless of network location. Network
  location alone does not imply trust"; tenet 3, "Access to individual enterprise resources is granted on a per-session
  basis"; tenet 4, "Access to resources is determined by dynamic policy"; tenet 6, "All resource authentication and
  authorization are dynamic and strictly enforced before access is allowed"; and the opening of Section 2.1, "These
  tenets are the ideal goal, though it must be acknowledged that not all tenets may be fully implemented in their purest
  form for a given strategy". Section 2.2, "The entire enterprise private network is not considered an implicit trust
  zone."
- Level: **full text read** (relevant sections).

## Scheduling and decomposition

### Blumofe & Leiserson (1999)
- Blumofe, R. D., & Leiserson, C. E. (1999). Scheduling multithreaded computations by work stealing. *Journal of the
  ACM, 46*(5), 720–748. https://doi.org/10.1145/324133.324234
- Opened: https://cs.utexas.edu/~venkatar/sys_perf_analysis/ws_theory.pdf (the journal text), abstract and Section 1.
- Relied on: "In work sharing, whenever a processor generates new threads, the scheduler attempts to migrate some of
  them to other processors ... In work stealing, however, underutilized processors take the initiative: they attempt to
  'steal' threads from other processors"; the expected time on $P$ processors is $T_1/P + O(T_\infty)$, $T_1$ the minimum
  serial execution time and $T_\infty$ the minimum time with infinitely many processors (abstract; the extracted text
  drops the plus and infinity signs, which were read from the layout).
- Level: **full text read** (relevant sections).

### Thain, Tannenbaum & Livny (2005)
- Thain, D., Tannenbaum, T., & Livny, M. (2005). Distributed computing in practice: The Condor experience. *Concurrency
  and Computation: Practice and Experience, 17*(2–4), 323–356. https://doi.org/10.1002/cpe.938
- Opened: author copy, https://research.cs.wisc.edu/htcondor/doc/condor-practice.pdf (37 pages), Sections 1 to 3 and the
  matchmaking section.
- Relied on: the motto "Leave the owner in control, regardless of the cost"; high-throughput computing as providing
  "large amounts of fault tolerant computational power over prolonged periods of time by effectively utilizing all
  resources available to the network", and opportunistic computing as using "resources whenever they are available,
  without requiring one hundred percent availability"; matchmaking: ClassAds, "a matchmaker scans the known ClassAds and
  creates pairs that satisfy each other's constraints and preferences", then "claiming"; Requirements "indicates a
  constraint and Rank measures the desirability of a match".
- Level: **full text read** (relevant sections).

### Anderson (2004)
- Anderson, D. P. (2004). BOINC: A system for public-resource computing and storage. In *Fifth IEEE/ACM International
  Workshop on Grid Computing* (pp. 4–10). IEEE. https://doi.org/10.1109/GRID.2004.14
- Opened: https://boinc.berkeley.edu/grid_paper_04.pdf, whole text (6 pages).
- Relied on: "The server complex of a BOINC project is centered around a relational database that stores descriptions
  of applications, platforms, versions, workunits, results, accounts, teams, and so on"; scheduling servers handle "RPCs
  from clients; it issues work and handles reports of completed results"; a workunit "represents the inputs to a
  computation" with "compute, memory and storage requirements and a soft deadline"; redundant computing, "a mechanism for
  identifying and rejecting erroneous results", in which N results are created per workunit and compared.
- Level: **full text read**.

### Dean & Ghemawat (2004)
- Dean, J., & Ghemawat, S. (2004). MapReduce: Simplified data processing on large clusters. In *Proceedings of the 6th
  Symposium on Operating Systems Design and Implementation (OSDI '04)*. USENIX Association.
- Opened: https://static.googleusercontent.com/media/research.google.com/en//archive/mapreduce-osdi04.pdf (13 pages),
  Sections 3.1 to 3.6, and the USENIX HTML copy for the section numbering. No DOI exists and the proceedings pages
  were not confirmed, so none are given.
- Relied on: "The master picks idle workers and assigns each one a map task or a reduce task" (Section 3.1); on worker
  failure, tasks are "reset back to their initial idle state, and therefore become eligible for scheduling on other
  workers" (Section 3.3); "Ideally, M and R should be much larger than the number of worker machines. Having each worker
  perform many different tasks improves dynamic load balancing, and also speeds up recovery when a worker fails"
  (Section 3.5); backup executions for stragglers (Section 3.6).
- Level: **full text read** (relevant sections).

## Limits of speed-up

### Amdahl (1967)
- Amdahl, G. M. (1967). Validity of the single processor approach to achieving large scale computing capabilities. In
  *Proceedings of the April 18–20, 1967, Spring Joint Computer Conference (AFIPS '67 Spring)* (pp. 483–485). ACM.
  https://doi.org/10.1145/1465482.1465560
- Opened: the reprint in the IEEE Solid-State Circuits Society News (2007), with the editors' note that the paper "has
  no equations and only a single figure", via
  https://www3.cs.stonybrook.edu/~rezaul/Spring-2019/CSE613/reading/Amdahl-1967.pdf; whole text.
- Relied on: "the effort expended on achieving high parallel processing rates is wasted unless it is accompanied by
  achievements in sequential processing rates of very nearly the same magnitude"; the argument from the sequential
  "data management housekeeping" fraction. No formula is attributed to Amdahl.
- Level: **full text read** (reprint).

### Gustafson (1988)
- Gustafson, J. L. (1988). Reevaluating Amdahl's law. *Communications of the ACM, 31*(5), 532–533.
  https://doi.org/10.1145/42411.42415
- Opened: https://users.cs.utah.edu/~hari/teaching/paralg/Gustafson88.pdf, whole text.
- Relied on: "in practice, the problem size scales with the number of processors"; "it may be most realistic to assume
  that run time, not problem size, is constant"; the statement of Amdahl's argument as a maximum speedup of "only
  1/s" for serial fraction s; "scaled speedup", which Gustafson attributes to E. Barsis.
- Level: **full text read**.

## Already in the ledger and re-used
- Conway (1968), Parnas (1972), Wirth (1971), Kahn (1962): as recorded in Appendix A.

## Located but not cited
- Fischer, Lynch & Paterson (1985), *JACM* 32(2), 374–382: abstract read by an agent; not needed for the argument.
- Brewer (2012), "CAP twelve years later": read only as a republication through a summarising tool; not cited.
- ISO/IEC/IEEE 42010:2011: scope and contents preview only; the 2022 edition is cited instead.

## Corrections to the brief
- The brief's suggested Raft wording ("a typical cluster contains five servers") is not the paper's; the chapter quotes
  Section 5.1 as written.
- The ticket and the owner's memory note say the shared server is "on a Hetzner box"; the design record recommends a
  US location, while the workspace's live build status (`docs/plans/mesh-build-status.md`, 2 December 2026) records the
  server actually used, a Hetzner Cloud machine in Falkenstein running SQL Server 2025 Express. The chapter names
  neither location nor address: the repository it describes is public, and the argument does not depend on them.

## Synthesis notes
- Chubby's Section 2.1 describes, as a two-statement retrofit, exactly the mesh's close check: an integer that rises on
  each acquisition, passed with the write, and a server that rejects a lower one.
- Condor's matchmaking (Requirements as eligibility, Rank as preference, then a separate claiming step) is the closest
  published precedent for the mesh's planned placement scorer (eligibility, then score, then an atomic claim).
- BOINC's server is "centered around a relational database"; the mesh's shared store is the same shape, without
  BOINC's redundant computing, because a code change is verified by evidence (Section 4.8), not by voting on duplicates.
- Blumofe and Leiserson's $T_\infty$ corresponds to the number of waves (Section 4.1): the longest chain of the requires
  graph is the span no number of nodes can shorten.
