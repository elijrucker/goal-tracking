# REFLECTIONS.md

A standing log for insights that don't belong to a single card's lifecycle —
cross-cutting patterns, product/system-level realizations, and reflections
that emerge from working across the deck rather than completing one part of it.

Card-specific reflections still live in each card's own **Reflection & Lessons
Learned** section. This file is for everything else: patterns noticed across
cards, meta-level realizations about the system itself, and reflections tied
to backlog items or initiatives that don't yet have (or may never have) a
dedicated card.

---

## Template for Future Entries

### [YYYY-MM-DD] — Entry Title

**Context:** [What prompted this reflection — session, milestone, or realization]

**What surprised me:**

**What worked well:**

**What this unlocks:**

**Core insight:**

**One thing that worked:**

**One thing harder than expected:**

**Insight for future similar work:**

**Delayed reflection (revisit ~[date, 1-2 weeks out]):**
- [Question 1]
- [Question 2]

---

## Entries

### [2026-12-11] — Four Parallel Courses Exceeded Sustainable Bandwidth, Caught Before Grades Suffered

**Context:** Opted to retake phpWebMySQL in Spring 27 rather than finish it this Fall — the four-course parallel load (advancedJavaScript, technicalReporting, javaProgramming, phpWebMySQL) didn't leave enough bandwidth to give it proper attention. advPHPandMySQLWeb (Spring 27, registered) withdrawn in the same move, since it requires phpWebMySQL completed first.

**Core insight:** The same load-modeling pattern flagged in 10♥️'s 2026-07-05 Progress Notes entry (the advancedJavaScript withdrawal — "hubris, ambition running ahead of accurate self-modeling") recurred here, except this time it was caught via a scheduling call before a grade forced the issue.

**What this unlocks:** Confirms three parallel courses, not four, as the sustainable ceiling for this degree's remaining semesters — worth weighing explicitly when planning Spring 27 and beyond.

### [2026-11-03] — Portfolio Credit Favors Original Work Over Refactored Exercises

**Context:** Joker 1's 3-portfolio-project requirement included "First Pluralsight Java path project live as a portfolio project" — a lightly-refactored version of a Pluralsight exercise project. Replaced with "technical-writing-portfolio," a from-scratch GitHub repo of original technical writing samples.

**Core insight:** A refactored course exercise demonstrates competence with the material, but a reviewer can tell it started as someone else's project scaffold — it doesn't showcase independent design decisions the way a project built from a blank slate does. Project 3 (the JavaFX workout tracker) and this new writing portfolio both start from nothing; the Pluralsight slot didn't.

**What this unlocks:** General criterion for future portfolio-slot decisions, not just this one swap — when a portfolio subtask's substance is "take X and lightly modify it," treat that as a weaker credential than an original build, and prefer swapping it for self-directed work when one exists. Pluralsight itself is unaffected as a learning track (10♥️ javaProgramming); this is specifically about what counts as portfolio-grade evidence.

### [2026-10-28] — Remote Dev Container Workflow Validated End-to-End

**Context:** Working through the Pluralsight Java path's Maven Fundamentals course (10♥️ javaProgramming Learning Material), got a remote dev environment working end to end for the `hello` quickstart project: VS Code Remote-SSH → Docker Engine on the server → dev container (Ubuntu base, JDK 25 and Maven via dev container features, GitHub CLI), with a named Maven cache volume and a working Maven Wrapper build.

**Core insight:** The setup itself — not just the Maven course content — is now a proven, reusable pattern rather than a one-off fix for a single exercise project. Getting it working required real debugging (JUnit 3.8.1 → JUnit 5 migration, compiler release config), so the capability has already paid for the time spent on it once.

**What this unlocks:** Future Java-based project work that currently has no settled dev environment plan — joker-1's Project 3 (JavaFX workout tracker) and any future 09♣️ breakout/applied projects — can adopt this same devcontainer pattern instead of re-deriving environment setup from scratch.

### [2026-09-28] — Plan to Throw One Away, Applied to the System's Own Card Files

**Context:** Chapter 11 of *The Mythical Man-Month* (03-spades-v2) argues that the first attempt
at any nontrivial system should be planned as disposable, since it will be thrown away regardless
of whether that was planned for. Working the concept against this repo's own history surfaced a
point beyond the card's own scope.

**Core insight:** Version control changes what "throwing one away" costs, but not the underlying
discipline. Git removes the *technical* cost of starting over — nothing is destroyed, everything
is recoverable — but it doesn't remove the *psychological* sunk-cost barrier that makes it easier
to keep patching a flawed structure than to replace it. The discipline Brooks describes isn't
about whether version control exists; it's about recognizing when incremental patching has
crossed into diminishing returns on a design that's fundamentally wrong. This repo's own card
files are a live instance of that: several have needed a full-section redraft once accumulated
content made them visually unmanageable, rather than a purely incremental edit holding up.

**What this unlocks:** A standing check going forward — when a card file, or a system-level file
like PROGRESS.md or CHANGELOG.md, is being incrementally patched and the patches feel like
they're fighting the existing structure rather than extending it, that's the signal to redraft
the section rather than continue patching it — the same signal Brooks describes for a first
system.

**Delayed reflection (revisit next time a card file needs a structural redraft):**
- Did recognizing the sunk-cost pattern in advance make the redraft decision easier, or did it
  still take an accumulation of friction before it happened?

### [2026-09-23] — The Delayed First Application: Gating Language, Then the Weight of Change

**Context:** Joker 1's Target Completion was revised from 2026-09-01 to before the end of Q1
2027 (2027-03-31). The first application wasn't sent until 2026-09-22, several months later
than the original target assumed, and the offer timeline shifts back by roughly that delay.

**Core insight:** The delay had two causes, one after the other. First, for several months,
the accelerant list on Joker 1 read as a set of prerequisites, either literally through the
card's wording or at least mentally, as a sense that applying had to wait until more cards were
done. This is the pattern the 2026-07-14 prerequisite/accelerant terminology decision was
written to correct, and this is its most costly instance so far. Second, once that framing no
longer held things back, what remained was uncertainty: sending the first application, and
sending applications at all, marks the start of a much larger life change. That is daunting
even when the change is one I want.

**What surprised me:** Wanting the outcome didn't make the first step easier. The first
application carried the weight of the whole relocation, not just the effort of one application.

**What this unlocks:** The first application went out on 2026-09-22. The apply subtask series
now tracks recency of activity rather than batch quotas, and a live, actively managed employer
shortlist makes ongoing applications the default rather than a threshold to cross.

**Insight for future similar work:** When a goal I want keeps not starting, check for two
things separately: whether it's framed as gated behind other work, and whether the first step
stands for a larger change than the step itself. Fixing the first doesn't resolve the second.

**Delayed reflection (revisit ~2026-10-07):**
- Did the daunting feeling ease after the first few applications, or does it come back at
  each new stage (interviews, offer, visa)?
- Are other cards being held back by the same combination of gating framing and the size of
  the change they lead to?

### [2026-08-28] — External Signal Reshaping Portfolio Scope: Joker 1 Project 3 Pivot

**Context:** A networking contact — a team lead at a shortlisted Berlin employer — created a
concrete, external reason to deliver Joker 1's third portfolio project (previously a Java CLI
`cp` reimplementation) faster and at greater depth. The project was pivoted to a mobile-first
Java workout tracking app, restructured as a phased build (MVP → AI API/voice dictation → image
recognition → Docker/Kubernetes infra) with a contemporaneous ADR log and a critical-analysis
checkpoint gating each phase.

**Core insight:** Portfolio project scope had been set in the abstract — "demonstrate Java
competency" — without a specific audience in mind. A real point of contact at a real target
employer changes the shape of that same requirement: it's no longer just about proving language
syntax, but about producing something that reads as enterprise-level engineering practice to a
specific kind of reviewer. That's what motivated the phased structure and per-phase critical-
analysis checkpoints — the deliverable now has to hold up under professional scrutiny at each
stage, not just at the end.

**What this unlocks:** Ripples across three files in one session — joker-1's subtask tree
restructured, 10♦️ (Kubernetes) marked as informally advanced by Project 3's infra phase rather
than the reverse, and the displaced CLI copy tool design preserved in BACKLOG.md rather than
discarded. Also surfaced a boundary worth naming: Q♦️ (CS50M) was checked as a possible
cross-reference and rejected — proximity in subject (mobile development) isn't the same as
actual content overlap (CS50M is React Native/JavaScript-specific). Worth applying the same
check — does a new project actually advance a related card, or just sit near it — before
crediting cross-card progress elsewhere in the deck.

**Delayed reflection (revisit once Phase 1 MVP checkpoint is reached):**
- Did the per-phase critical-analysis checkpoint catch anything a single end-of-project review
  would have missed?
- Did having a specific reviewer in mind change decisions made during the build, or did that
  influence stay theoretical?

### [2026-08-27] — 70/30 Focus Strategy: Concentrating Effort on the High-Leverage Minority

**Context:** A review pass across active goals asked which cards account for the most results relative to effort invested. 9♣️ (Interview Prep & Algorithmic Practice) was flagged as part of the high-leverage ~30%, prompting a cleanup of where its supporting subtask series actually lived.

**Core insight:** Not all active cards carry equal weight toward the outcomes that matter most (here, job-search readiness for Joker 1). Framing this as a 70/30 split — roughly 30% of active effort accounting for most of the results — gives a concrete lens for deciding where skill-building subtasks belong. Joker 1 had accumulated a Claude Academy courses subtask series that duplicated skill-building work more properly owned by 9♣️, blurring Joker 1's role as a logistics/organizational tracker for the job search itself.

**What this unlocks:** Claude Academy courses subtask series (parent + 5 children) moved from Joker 1 to 09-clubs, keeping Joker 1 strictly logistics/organizational (applications, interviews, offer, relocation) and consolidating algorithmic/interview-prep skill-building on 9♣️. Worth applying the same 70/30 lens to Joker 1's other Prerequisite accelerants (A♦️, Q♣️, Q♦️, K♣️, A♣️) if similar subtask duplication surfaces there.

### [2026-08-25] — Scope Bounded by the Container, Documentation Bound to Inception

**Context:** Chapters 9–10 of *The Mythical Man-Month* (03-spades-v2) — Ten Pounds in a Five-Pound
Sack and The Documentary Hypothesis — reviewed together. Both surfaced points beyond the card's
own scope.

**Core insight:** Two related disciplines, both about defining boundaries before work expands to
fill them. Scope must be constrained to the container it's actually built for — exceeding it
produces a broken product, not a fuller one — which reframes MVP/POC not as a reduced version of
the real thing but as the actual definition of done, with everything past it treated as a
separate deliverable. Documentation follows the same logic in time rather than size: it has to
begin at project inception, because the cost of deferring it compounds as the early architectural
decisions it would have captured become opaque. The goal tracking system is a live instance of
the second point — its own meta-rules and documentation arrived reactively, not proactively, and
the threshold that made that visible was crossing from externally-defined goals (certifications,
courses, where "done" is already defined) into self-authored goals, where definition of done and
milestones have to be constructed from scratch.

**What this unlocks:** Applied directly to the Java app POC planned for vacation (joker-1 Project
3) — MVP/POC is the definition of done; everything past it is an enhancement, not a missing
piece. Also names a category worth watching across the deck: any card without an externally-
defined finish line needs its scope and documentation habits designed on purpose, not assumed to
emerge from the work itself.

### [2026-08-19] — Dual-Brokerage Investment Structure: US for ETFs, Europe for Everything Else

**Context:** Critical-analysis pass on 02-hearts (Index Investing Fundamentals) surfaced a scope question — should the card narrow to ETFs and basics of European investing? Answering it required stating an investment-structure decision that hadn't been logged anywhere yet.

**Core insight:** As a US citizen, PFIC (Passive Foreign Investment Company) tax rules make EU-domiciled ETFs impractical to hold — the reporting and tax treatment is punitive enough that it isn't worth it, even post-relocation. The resulting structure: keep the US brokerage account open permanently as the dedicated ETF vehicle, and open a separate European brokerage account for other investments (individual equities, etc.) once relocated. This isn't a legacy holdover to be cleaned up later — it's the intended long-term shape of the portfolio.

**What this unlocks:** Clarifies scope boundaries across the whole Hearts investing card family, not just 02-hearts. 02-hearts stays ETF/passive-only (US vehicle); fundamental/value-analysis content that doesn't fit that thesis (e.g., Damodaran) migrates to 4♥️ Growth Investing Strategy, which is explicitly the active/individual-equity card. Geographic market cards (3♥️, 6♥️, 8♥️, K♥️) should be read through this same US-ETF/EU-everything-else lens when their own scope gets evaluated.

### [2026-08-19] — Tracking Overhead vs. Execution: 7♥️ Drops Gym Session Annotation

**Context:** Decided to stop logging individual gym session date/time annotations on 7♥️'s "Maintain habits established in first milestone" subtask.

**Core insight:** Confirms a pattern first noted in the 2026-06-14 changelog (Personal note, using 5♥️ as the model): once a routine is anchored, recording less and doing more becomes the more effective mode. Heavy annotation has value early in habit formation — it builds the habit and provides evidence of consistency — but becomes pure friction once the behavior is reliable enough that the annotation stops carrying new information. 7♥️ was the anticipated next case for this shift, and gym attendance has now reached that threshold. Worth watching for the same signal on other habit-tracking subtasks across the deck as they mature.

### [2026-08-11] — On the Lag Between Progress and the Feeling of Progress

Progress doesn't feel linear in the moment — even when granular metrics confirm it is. The emotional experience of accomplishment tends to arrive at or after completion, not during. Throughout the build, the work feels invisible. The cathedral doesn't look like a cathedral until very late in the construction.

Progress also takes different forms on different days. Some days are active consumption — reading, watching, working through material. Others are integration days — the mind consolidating, connecting, and building on what was already consumed. Integration days produce fewer calendar entries and fewer visible outputs, but the intellectual work is just as real. A day rich in reflections and insights logged may represent as much genuine progress as a day dense with work sessions.

The practical implication for the tracking system: the calendar logs, tier annotations, and codebase commits aren't just accountability tools. During the gap between doing and feeling, they serve as evidence — something concrete to point to when the feeling hasn't caught up with reality yet. But the absence of calendar entries is not the absence of progress.

The system works. The feeling is just downstream of it.

### [2026-08-11] — Prerequisite structure: from pyramid to waterfall + Venn diagram

**Context:** Activating 5♦️ (Python Reinforcement & Deep Dive) surfaced substantial content overlap with 3♦️ (Python Crash Course) and 6♣️ (Algorithms with Python) — not the clean sequential dependency originally assumed.

**Core insight:** The original model for chains like 3♦️ → 5♦️ → 6♣️ was an unstated pyramid — each card fully complete before the next begins. Working through the system has revealed a different shape, along two separate dimensions:
- **Waterfall** (timing): subsequent cards begin before the base card is fully complete, staged rather than strictly gated.
- **Venn diagram** (content): related cards share substantial core content, but each branches into its own deep dives the others don't cover.

This is the concrete case behind the 2026-07-14 accelerant/prerequisite terminology decision — that decision anticipated the pattern in principle; this is its first realized instance, and the first time the shape itself has been named.

**What this unlocks:** No audit of other chains planned deliberately — this understanding will surface organically as other prerequisite clusters get worked through, consistent with how this one was noticed.

**Delayed reflection (revisit ~2026-08-25):**
- Did treating 3♦️/5♦️ as parallel rather than sequential change study behavior in practice?
- Did the waterfall/Venn framing hold up, or did another chain reveal a third shape?

### [2026-08-11] — Duolingo German Course Completed

**Context:** Completed the Duolingo German course, held as an ongoing
language-maintenance activity under Joker 1.

**What surprised me:** The course plateaued well short of its marketed C1
equivalency — real output ceiling was closer to B2. Assessed against the
CEFR scale, B2→C1 is the largest single jump in the framework, larger than
any of the increments below it.

**What worked well:** Daily practice cadence was the main value driver —
grammar reinforcement through repetition, more than vocabulary growth.

**What this unlocks:** Reallocates daily practice time toward Spanish and
staged C2 prep, and continues to serve as a visible, current signal of
German competency on LinkedIn.

**Core insight:** Short, consistent daily practice outperforms longer
infrequent sessions — a pattern to carry directly into Spanish.

### [2026-08-10] — AI Bounds Coding Time, Not Project Time: An Amdahl's Law Read on Chapter 8

**Context:** Chapter 8 of *The Mythical Man-Month* (03-spades-v2) — Calling the Shot — reviewed.
Brooks' estimation breakdown (coding is roughly one sixth of total project time; the rest is
design, testing, integration, documentation, and communication) prompted checking the ratio
against AI-assisted development.

**Core insight:** AI-assisted coding tools dramatically increase output — lines of code, speed of
a given coding task — without proportionally increasing productivity, because output and
productivity are not the same variable. Reading Brooks' one-sixth estimate through Amdahl's Law
makes the ceiling explicit: if coding is one sixth of a project and AI makes that slice
instantaneous, the maximum possible speedup on the whole project is still bounded by the
remaining five sixths — design, testing, integration, documentation, and communication, none of
which AI collapses to zero. AI reduces accidental complexity (the friction of producing code);
essential complexity — the actual problem being solved, and the human coordination around it —
remains human-paced by definition. Brooks' own account of why projects run over estimate
reinforces this from the other side: overruns partly come from estimates assuming near-100%
productive time, when actual focused project time runs closer to 50% once meetings,
administration, and interruptions are counted.

**What this unlocks:** A standing check for evaluating any AI-tooling claim across the deck
(cards touching AI-assisted development, e.g. joker-1's Project 3, 9♣️): does the tool speed up
the coding slice specifically, or does it change the shape of the other five sixths too? Most
tooling claims implicitly assume the former; the ceiling only moves if the latter is true.

### [2026-08-10] — Scale Weight and BMI Both Fail Under Body Recomposition

**Context:** Following completion of 5♥️, weight plateaued on the scale (~285–291 lb
range) despite continued visible and tactile change — looser waistband fit, clothing
sizing down. Resistance training had been newly added, so the plateau was investigated
rather than treated as a stall, and traced to body recomposition (simultaneous fat loss
and muscle gain).

**What surprised me:** BMI was evaluated as a candidate secondary metric to disambiguate
the plateau, on the assumption it might carry more signal than the scale alone. It
doesn't — BMI is derived from only weight and height, the same two inputs the scale
problem was already built on, so it inherits the exact limitation it was being considered
to fix. A metric can look like a independent second opinion while actually being a
re-derivation of the same underlying number.

**Core insight:** Scale weight (and BMI, by extension) measures mass, not composition.
Under simultaneous fat loss and muscle gain, mass can plateau or even hold steady while
the underlying composition is still moving in the intended direction — the metric and the
goal quietly decouple. Any goal framed in terms of a composite/aggregate number (weight,
BMI, or similar) needs a composition-aware metric as soon as the intervention changes the
mix of what's being gained and lost, not just the total.

**What this unlocks:** 7♥️ and J♥️ recalibrated to use body fat % via the Navy Method
(neck + waist + height) as the primary metric, with scale weight retained as a secondary,
expected-byproduct measure rather than the strict gate. A parallel, non-formula tracking
layer (chest, bicep, shoulder, thigh circumference) was added to capture muscle-mass
trends without skewing the Navy Method calculation itself. Full detail in 7♥️'s Progress
Notes (2026-08-10).

**Insight for future similar work:** When a tracked metric plateaus despite other
qualitative signals still moving (fit, appearance, tactile change), check whether the
metric is structurally capable of representing the thing actually being optimized for
before concluding the goal itself has stalled. This applies beyond weight/body-composition
goals — any time an intervention changes the composition of what's being measured rather
than just its magnitude, the original metric is a candidate for the same failure mode.

**Delayed reflection (revisit ~2026-08-24, once baseline measurements are taken):**
- Does the Navy Method estimate track directionally with the qualitative signals (fit,
  appearance) that the scale was missing, or does it introduce its own blind spots?
- Does the 2-week maintenance-hold protocol from 5♥️ need adjustment for a slower-moving
  metric, or does it carry over unchanged?

### [2026-08-03] — AWS Track Pivot: Solutions Architect Associate over Developer Associate

**Context:** A mentor advised pursuing AWS Solutions Architect Associate years before this
system existed, but the reasoning behind that advice wasn't understood at the time — it read
as one AWS cert among several plausible options. The Diamonds suit was originally built around
Developer Associate instead. On 2026-08-03, comparing the SAA and DVA exam material directly
surfaced the distinction the mentor's advice had been pointing at, and the track was pivoted
retroactively (see CHANGELOG.md). No dedicated planning session preceded it — the realization
happened inline while reviewing prep resources.

**What surprised me:** That the mentor's advice took years to actually land — not because it
was wrong, but because understanding *why* it was right required doing enough side-by-side
comparison to see the distinction it was built on. Advice can be correct and still inert until
the recipient has the context to recognize what it's naming.

**What worked well:** Catching the mismatch before more Developer-track study time was sunk —
the Phase 0/1 progress under J♦️ didn't carry over and had to reset, cheaper to absorb early
than after finishing the prep course.

**Core insight:** Developer Associate certifies implementation — writing and deploying against
AWS SDKs, Lambda, CI/CD integration, working within a system someone else has already designed.
Solutions Architect Associate certifies the design layer above that: reasoning about compute,
storage, networking, and database choices as a coherent system, exercising independent judgment
over tradeoffs (cost, resilience, security) rather than executing against a spec. This maps
directly onto the architect/builder distinction Brooks draws in *The Mythical Man-Month* —
conceptual integrity and system design as a distinct discipline from the implementation work
that follows it, and a different skill than either. For a backend candidate whose implementation
ability is already carried by a project portfolio, the architecture-reasoning credential fills
the gap the portfolio doesn't otherwise demonstrate — and it's the AWS cert most consistently
recognized across job postings regardless of whether the role is framed as "developer" or
"engineer."

**What this unlocks:** The actual capability of reasoning about a system as a whole — service
selection, tradeoffs, resilience — rather than only implementing pieces of one someone else
designed. Interview conversation is a downstream byproduct of that, not the reason for it. It
also gives a concrete throughline connecting three separate threads that all point the same
direction — the mentor's original advice, the SAA/DVA material comparison, and the Brooks
architect/builder framing encountered independently while reading *Mythical Man-Month*. Three
unrelated sources converging on the same distinction is a stronger signal than any one of them
alone.

**One thing that worked:** Staying open to revisiting old advice instead of treating "already
decided years ago, didn't act on it" as a closed question — the comparison that triggered this
could have just as easily been skipped as redundant.

**One thing harder than expected:** Recognizing that a multi-year gap between receiving advice
and understanding it isn't a failure to act — some advice genuinely requires accumulated context
to parse, and there's no way to compress that except by living through it.

**Insight for future similar work:** When old advice suddenly clicks, that's worth logging as
its own event, not just folding into the resulting decision — the "why now" is often more
instructive than the "what changed."

**Delayed reflection (revisit ~2026-08-17):**
- Did the SAA material actually surface system-design language usable in interviews, or did
  the benefit stay theoretical?
- Does the architect/builder distinction from Brooks keep showing up elsewhere now that it's
  been named once, or was this a one-off connection?

### [2026-08-03] — Engineering Culture Reading Cluster Planning — Session Reflection

**Context:** Began collecting foundational CS literature after reading Pragmatic
Programmer and ordering Programming Pearls, which prompted the question: with
all the material already in hand, what's still missing? Surfaced that CS50 AI
(6♠️) and CS50 Cybersecurity (4♠️) had each been provisioned their own card
slot before their actual scope was weighed against neighboring cards.

**What worked well:** Once the hesitation cleared, comparative-effort
reasoning surfaced cleanly — CS50 AI + CS50 Cybersecurity combined still
likely represent less depth than CS50x given the volume of extra-curricular
deep dives undertaken there, confirming the merge and its Green tier. Merging
the two was a more organic decision once weighed against their combined
assumed effort compared to Discrete Mathematics.

**What this unlocks:** A more substantial foundation in theory, usable to
improve the goal tracking project itself, and reinforcing standing not just
as a developer but as an engineer and architect.

**One thing harder than expected:** Getting past the initial hesitation to
make a larger structural change to the deck (reshuffling card slots, merging
cards) rather than just adding to the backlog.

**Pattern identified:** Tier assignment should be calibrated against
comparative effort/intensity between neighboring cards, not just sequential
position — flagged via the Discrete Math (5♠️) vs. CS50 AI (6♠️) comparison.

**Insight for future similar work:** It's much easier to reformat or
restructure work that hasn't yet begun than work already in progress — scope
creep has less impact when it isn't immediate in nature.

**Delayed reflection (revisit ~2026-08-17):**
- [Question 1]
- [Question 2]

### [2026-06-24] — Role Shift Observation

**Note:** Migrated from joker-1's Reflection & Lessons Learned section (2026-08-03).
Predates REFLECTIONS.md and its full question series, hence the brief, single-note
format rather than the full template.

**Core insight:** Observed a meaningful shift in how bureaucratic and administrative
subtasks are being approached. Items previously deferred due to perceived effort are
resolving significantly faster than anticipated. The primary driver is a redistribution
of cognitive load: execution is largely handled through Claude, repositioning the role
from one of direct execution to management and refinement. Time is now spent on
judgment — what is correct, what needs revision, what to cut — rather than on
production. This is a higher-leverage pattern and is expected to compound across the
job search, CV work, and card system as a whole.

### [2026-06-03] — Learning in Public (Feynman Technique)

**Note:** Migrated from joker-1's Reflection & Lessons Learned section (2026-08-03).
Predates REFLECTIONS.md and its full question series, hence the brief, single-note
format rather than the full template.

**Core insight:** This project began without documentation or public sharing of any
kind. Prompts to post on LinkedIn, build a visible portfolio, and document milestones
were corrective reminders — nudges toward habits that didn't come naturally when
learning in private. Sharing has intrinsic value beyond visibility: having to describe
what you've learned forces the kind of precise articulation that reveals what you
actually understand versus what you only think you do. The Feynman technique, applied.

### [2026-05-21] — Sysadmin Cleanup Discipline

**Note:** Migrated from joker-1's Reflection & Lessons Learned section (2026-08-03).
Predates REFLECTIONS.md and its full question series, hence the brief, single-note
format rather than the full template.

**Core insight:** System cleanup is a neglected but critical part of sysadmin work.
Python was found installed four different ways across multiple config files — a
direct consequence of incremental addition without intentional removal.
Container-first development enforces cleanup by design; if the runtime isn't in the
container spec, it doesn't exist. Every action has consequences — think about the
exit before the entrance.
