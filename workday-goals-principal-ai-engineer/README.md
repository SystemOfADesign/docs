# Principal AI Engineer: Workday goal library (12-month cycle)

Blank-slate pack. Everything below is written in the shape Workday expects, so a goal can be pasted field-by-field. Cut it down; a typical cycle holds 4 to 6 goals. Placeholders look like `[baseline]` and `[target]`; fill them from your own telemetry before submitting. Dates assume a calendar-year cycle (2027-01-01 to 2027-12-31); shift if your FY differs.

Contents

1. [How Workday goals are structured](#1-how-workday-goals-are-structured)
2. [What "principal" scope means to a reviewer](#2-what-principal-scope-means-to-a-reviewer)
3. [Goal library](#3-goal-library) (A to K, 34 goals)
4. [Ready-made 5-goal sets](#4-ready-made-5-goal-sets)
5. [Writing rules that survive calibration](#5-writing-rules-that-survive-calibration)
6. [Sources](#6-sources)

---

## 1. How Workday goals are structured

Workday's individual goal object has these fields (tenant admins hide or require each one; most enterprise tenants show the first seven):

| Field | What orgs put there | Notes |
|---|---|---|
| **Goal** | Title. Verb-led, under ~12 words. | Shown in every list and in the review form. This is what calibration committees read. |
| **Description** | 2 to 5 sentences: outcome, measure, baseline to target, why it matters, scope. | SMART text lives here. |
| **Category** | Tenant-defined picklist. Common: Performance / Development; or Business, Technical, People, Operational. | Many tenants require Category for the goal to flow into the review. |
| **Due Date** | End of cycle, or earlier for a milestone-shaped goal. | Often required to appear in the review. |
| **Weight** | Whole number >= 0. Many tenants require the sum across goals = 100. | Weight signals priority to your manager. |
| **Status** | Tenant picklist: Not Started / In Progress / Completed / Cancelled / On Hold. | Update quarterly; stale statuses read badly. |
| **Milestone** | Sub-items each with Due Date + Status. | Use quarterly checkpoints. |
| **Organization Alignment** | Link to an org goal one level up ("Supports"). | Pick the org goal; if none exists, write the alignment into Description. |
| **Track By / Target / Actual / Min / Max** | Numeric tracking (Amount, Percent, Units). | Rarely enabled; when it is, put the single headline metric here. |
| **Associated Reviews / Completed On** | System-managed. | |

How organizations usually write them (patterns from university HR job aids and corporate templates):

- **Title formula:** `<Verb> <object> <scope> <by when or to what>`. Example: "Raise fleet GPU utilization from 38% to 60% across training and inference clusters".
- **Description formula:** `What` + `measured by` + `from [baseline] to [target]` + `by [date]` + `so that [business outcome]`. One sentence on scope (which teams, which systems), one on how evidence will be captured.
- **Mix:** most templates ask for 3 to 5 performance goals plus 1 to 2 development goals. Principal-level self-sets usually skew ~60% technical outcomes / ~40% leverage (people, standards, strategy).
- **Milestones:** one per quarter. Q1 = baseline measured + design approved; Q2 = pilot; Q3 = adoption; Q4 = target hit + handoff/runbook.
- **Weights:** heavy (25 to 30) on the one or two goals that define the year, light (10 to 15) on development goals.

## 2. What "principal" scope means to a reviewer

Goals get judged against the level, not just against themselves. Recurring principal-level criteria across ladders and practitioner writing:

| Dimension | Senior / Staff reads as | Principal reads as |
|---|---|---|
| Scope | One team, one system | Multiple teams, a stage/department, or the company's technical landscape |
| Horizon | This quarter, this release | Multi-year direction; a 3-year vision others plan against |
| Mode | Builds the thing | Owns 1 to 2 things hands-on, sponsors 2 to 3, consults on the rest |
| Leverage | Mentors individuals | Force multiplier: standards, platforms, decision frameworks that change how many teams work |
| Influence | Within reporting line | Across directors/VPs without authority; often external (industry, OSS, recruiting) |
| Test | "Did I ship?" | "Would this have happened without a principal?" |

Every goal below states its principal-level signal explicitly so the Description does the arguing for you.

---

## 3. Goal library

Format per goal:

- **Goal (title)**
- **Description** (paste-ready)
- **Category** / **Weight** (suggested) / **Due Date**
- **Milestones** (Q1 to Q4)
- **Metric** (Track By) and **Evidence** to attach
- **Principal signal**

### A. Software factory / AI-assisted SDLC

**A1. Stand up an AI-native software factory used by [N] product teams**

- **Description:** Design and deliver an opinionated, paved-road delivery platform (templates, CI/CD, policy-as-code, AI coding agents, automated review and test generation) so that teams ship from idea to production without bespoke pipelines. Success: [N] teams onboarded, median lead time for changes from [baseline] to [target], change failure rate held at or below [X]%. Scope spans [org/department]; I own architecture and the adoption plan, and sponsor the platform team's delivery.
- **Category:** Performance / Technical. **Weight:** 25 to 30. **Due:** 2027-12-31.
- **Milestones:** Q1 baseline DORA metrics captured for all target teams + architecture ADR approved. Q2 two pilot teams live. Q3 [N/2] teams migrated, self-serve onboarding under 1 day. Q4 [N] teams live, platform runbook and on-call handed to owning team.
- **Metric:** Teams onboarded (Units). **Evidence:** DORA dashboard screenshots per quarter, ADR links, adoption tracker.
- **Principal signal:** org-wide platform, multi-team migration, sets delivery standard others inherit.

**A2. Cut lead time for changes from [baseline] to [target] via agentic CI/CD**

- **Description:** Instrument and shorten the commit-to-production path across [scope] using AI agents for review triage, flaky-test quarantine, release-note generation and automated rollback decisions. Measured on DORA lead time and deployment frequency; guardrail: change failure rate does not regress. Pair every number with a baseline captured in Q1.
- **Category:** Performance / Operational Excellence. **Weight:** 15 to 20. **Due:** 2027-12-31.
- **Milestones:** Q1 telemetry in place, bottleneck analysis published. Q2 agentic review triage live on [N] repos. Q3 auto-quarantine + auto-rollback live. Q4 target hit for 2 consecutive months.
- **Metric:** Lead time (hours, Amount). **Evidence:** DORA report, before/after comparison doc.
- **Principal signal:** outcome metric, not activity metric; cross-repo scope.

**A3. Publish and enforce golden paths (templates + policy-as-code) adopted by [X]% of new services**

- **Description:** Author reference architectures and service templates for the [N] most common workload types (API, batch, model-serving, agent) with embedded security, observability and cost policies. Target: [X]% of new services created from a golden path by Q4; zero critical policy exceptions outstanding more than 30 days.
- **Category:** Performance / Technical. **Weight:** 10 to 15. **Due:** 2027-12-31.
- **Milestones:** Q1 workload taxonomy + template v1. Q2 policy-as-code gate in CI. Q3 adoption at [X/2]%. Q4 [X]% and exception backlog under SLA.
- **Metric:** Adoption percent. **Evidence:** service catalog export, policy exception report.
- **Principal signal:** standards that change how every team builds.

**A4. Lift internal AI coding-agent adoption to [X]% weekly active engineers with measured quality**

- **Description:** Roll out AI coding assistants and agent workflows (repo-aware agents, PR bots, spec-to-code pipelines) across [scope], with an evaluation harness that measures acceptance rate, defect escape rate and review-queue health, so the org gets a credible productivity story rather than raw token spend. Target: [X]% WAU, PR cycle time down [Y]%, escaped-defect rate flat or better.
- **Category:** Performance / Technical. **Weight:** 15. **Due:** 2027-12-31.
- **Milestones:** Q1 measurement framework agreed with eng leadership (what counts, what does not). Q2 rollout to [N] teams. Q3 quarterly productivity report #1. Q4 target hit, playbook published.
- **Metric:** WAU percent. **Evidence:** adoption dashboard, quarterly report, measurement framework doc.
- **Principal signal:** defines the measurement standard the org uses; avoids vanity metrics.

**A5. Build an eval-gated "spec to production" pipeline for AI features**

- **Description:** Deliver a pipeline where AI-generated changes must pass automated evals, security scanning and a human review tier before deployment, used for [N] production AI features. Target: 100% of AI-feature releases gated; mean time from approved spec to prod under [T] days.
- **Category:** Performance / Technical. **Weight:** 10 to 15. **Due:** 2027-09-30.
- **Milestones:** Q1 gate design. Q2 first feature through pipeline. Q3 [N] features, SLA met.
- **Metric:** Features gated (Units). **Evidence:** pipeline dashboard, release audit log.
- **Principal signal:** governance baked into delivery, not bolted on.

### B. GPU utilization and compute efficiency

**B1. Raise fleet GPU utilization from [baseline]% to [target]% across training and inference**

- **Description:** Own the compute-efficiency program for [N] GPUs across [clusters/clouds]. Measure SM activity and Model FLOPs Utilization (MFU) per workload class, set per-class targets, and drive scheduling, bin-packing, MIG/time-slicing, right-sizing and idle reclamation. Companion guardrails: p95 job queue wait under [T], no regression in training throughput. Report monthly to [leadership forum].
- **Category:** Performance / Operational Excellence. **Weight:** 25 to 30. **Due:** 2027-12-31.
- **Milestones:** Q1 fleet telemetry (DCGM/TFU) live, baseline published per workload class. Q2 scheduler and quota changes shipped, idle reclamation live. Q3 [midpoint]% reached. Q4 [target]% sustained 60 days.
- **Metric:** Utilization percent. **Evidence:** monthly efficiency report, Grafana snapshots, cost-per-GPU-hour trend.
- **Principal signal:** multi-cluster program with executive reporting cadence; sets the metric definition the org uses.

**B2. Reduce cost per [training run / 1M tokens served] by [X]%**

- **Description:** Lower unit compute cost for [workload] from $[baseline] to $[target] through quantization, batching, KV-cache optimization, speculative decoding, spot/reserved mix and kernel-level tuning, without breaching latency SLOs. Unit cost is the metric; utilization is a diagnostic.
- **Category:** Performance / Business. **Weight:** 20. **Due:** 2027-12-31.
- **Milestones:** Q1 unit-cost model agreed with FinOps. Q2 two optimizations shipped. Q3 [X/2]% reduction. Q4 [X]% and cost showback live per team.
- **Metric:** Unit cost (Amount). **Evidence:** FinOps report, benchmark deltas.
- **Principal signal:** ties engineering work to a P&L number leadership tracks.

**B3. Ship a GPU observability and chargeback platform adopted by every AI team**

- **Description:** Deliver fleet-wide telemetry (utilization, MFU/TFU, memory, power, queue wait) with per-team showback/chargeback so that [X]% of GPU spend is attributable to a cost center and teams self-correct. Target: 100% of GPU spend attributed, monthly report consumed by [N] teams.
- **Category:** Performance / Technical. **Weight:** 15. **Due:** 2027-09-30.
- **Milestones:** Q1 collectors on all clusters. Q2 dashboards + attribution model. Q3 chargeback report in monthly business review.
- **Metric:** Spend attributed percent. **Evidence:** dashboard, finance sign-off.
- **Principal signal:** platform other teams depend on; cross-functional with finance.

**B4. Establish MFU benchmarks and a tuning playbook for the top [N] training workloads**

- **Description:** Publish theoretical-ceiling MFU per model class and hardware, benchmark the top [N] jobs, and deliver a tuning playbook (parallelism strategy, data loading, mixed precision, checkpointing) that lifts median MFU from [baseline] to [target].
- **Category:** Performance / Technical. **Weight:** 10 to 15. **Due:** 2027-06-30.
- **Milestones:** Q1 benchmarks published. Q2 playbook v1 applied to [N] jobs, median MFU at target.
- **Metric:** Median MFU percent. **Evidence:** benchmark repo, before/after runs.
- **Principal signal:** codifies expertise so others get the gains without you in the room.

**B5. Deliver a capacity plan and reservation strategy that holds AI unit costs flat while demand grows [X]%**

- **Description:** Build a 12-to-24-month GPU capacity model (demand forecast, reserved vs on-demand vs spot mix, multi-cloud/on-prem split) adopted by finance and infrastructure leadership; target reserved-capacity utilization over [X]% and zero demand-driven project delays.
- **Category:** Performance / Business. **Weight:** 10 to 15. **Due:** 2027-06-30.
- **Milestones:** Q1 model + forecast reviewed. Q2 commitments executed, tracking dashboard live.
- **Metric:** Reserved utilization percent. **Evidence:** capacity plan doc, commitment schedule.
- **Principal signal:** multi-year horizon, exec-level decision support.

### C. Model serving / inference platform

**C1. Deliver a unified inference platform serving [N] models at p95 under [T] ms and [X] nines availability**

- **Description:** Consolidate ad-hoc serving stacks into one platform (routing, autoscaling, canary, A/B, multi-model and multi-tenant) adopted by [N] teams; targets on latency, availability and GPU efficiency. I own architecture and the migration sequence; teams own their models.
- **Category:** Performance / Technical. **Weight:** 25. **Due:** 2027-12-31.
- **Milestones:** Q1 architecture + migration plan. Q2 first [N/3] models migrated. Q3 autoscaling and canary GA. Q4 all models, legacy stacks decommissioned.
- **Metric:** Models served (Units). **Evidence:** SLO dashboard, decommission list.
- **Principal signal:** consolidation across teams, decommissioning legacy.

**C2. Build a model and prompt registry with lineage, approval and rollback used for 100% of production models**

- **Description:** Deliver registry, versioning, lineage and one-click rollback for models, prompts and agent configs; wire into CI so unregistered artifacts cannot deploy. Target: 100% of production artifacts registered, rollback under [T] minutes.
- **Category:** Performance / Operational Excellence. **Weight:** 10 to 15. **Due:** 2027-09-30.
- **Milestones:** Q1 registry live. Q2 CI gate. Q3 100% coverage, rollback drill passed.
- **Metric:** Coverage percent. **Evidence:** registry export, drill report.
- **Principal signal:** standard every AI team must meet.

**C3. Implement a self-hosted LLM serving tier that handles [X]% of internal inference traffic at [Y]% lower cost than managed APIs**

- **Description:** Stand up open-weight model serving (vLLM/TensorRT-LLM class stack) with a routing layer that sends eligible traffic to self-hosted models; measure cost, quality (eval parity within [Z]%) and latency against the external baseline.
- **Category:** Performance / Business. **Weight:** 15 to 20. **Due:** 2027-12-31.
- **Milestones:** Q1 eval parity study. Q2 tier live for one workload. Q3 router + [X/2]% traffic. Q4 [X]% and cost target.
- **Metric:** Traffic share percent. **Evidence:** cost comparison, eval report.
- **Principal signal:** build-vs-buy decision with quantified result.

### D. Evaluation, quality and AI governance

**D1. Establish an org-wide LLM evaluation framework adopted by every production AI feature**

- **Description:** Define the eval standard (golden sets, LLM-as-judge with human calibration, regression gates, red-team suites, drift monitoring) and the tooling behind it; make it the required release gate for AI features across [scope]. Targets: 100% of production AI features with evals in CI, eval coverage report monthly, [N] incidents prevented pre-release.
- **Category:** Performance / Technical. **Weight:** 20 to 25. **Due:** 2027-12-31.
- **Milestones:** Q1 standard ratified by [architecture council]. Q2 harness GA, [N] features onboarded. Q3 release gate enforced. Q4 100% coverage, first annual eval report.
- **Metric:** Coverage percent. **Evidence:** standard doc, coverage report, gate logs.
- **Principal signal:** the org's definition of "good enough to ship"; cross-team enforcement.

**D2. Build a golden evaluation set program: [N] cases per critical workflow, refreshed quarterly**

- **Description:** Curate, label and version golden sets for the [N] highest-risk AI workflows, with a GO/NO-GO rubric and production-baseline scores so every release has a comparable number.
- **Category:** Performance / Technical. **Weight:** 10. **Due:** 2027-06-30.
- **Milestones:** Q1 first 3 workflows. Q2 all [N], refresh process documented.
- **Metric:** Workflows covered (Units). **Evidence:** eval repo, baseline report.
- **Principal signal:** turns "it seems better" into a number leadership can read.

**D3. Deliver AI governance controls (model risk tiers, audit trail, policy exceptions) that pass [internal audit / SOC2 / EU AI Act readiness]**

- **Description:** Implement risk tiering, data-handling controls, approval workflow and audit logging for AI systems; close [N] audit findings; zero high-severity exceptions open over 30 days. Partner with Legal, Security and Risk; I own the technical controls.
- **Category:** Performance / Operational Excellence. **Weight:** 10 to 15. **Due:** 2027-12-31.
- **Milestones:** Q1 risk tiering published. Q2 controls implemented on tier-1 systems. Q3 internal audit dry run. Q4 audit passed / readiness attestation.
- **Metric:** Findings closed (Units). **Evidence:** audit report, control matrix.
- **Principal signal:** cross-functional, regulatory horizon, company-level risk.

**D4. Stand up LLM observability and incident response for AI systems with MTTR under [T]**

- **Description:** Trace-level observability (prompts, tool calls, cost, latency, quality signals) plus runbooks and on-call for AI-specific failures (hallucination spikes, prompt injection, model drift, provider outages). Target: 100% of production AI calls traced; MTTR for AI incidents from [baseline] to [target].
- **Category:** Performance / Operational Excellence. **Weight:** 10 to 15. **Due:** 2027-09-30.
- **Milestones:** Q1 tracing standard. Q2 100% coverage. Q3 runbooks + 2 game days.
- **Metric:** MTTR (hours). **Evidence:** incident review, trace dashboard.
- **Principal signal:** reliability discipline applied to a new class of system.

### E. Agentic systems and internal AI tooling

**E1. Ship an internal agent platform (tool registry, sandboxing, memory, evals) that hosts [N] production agents**

- **Description:** Build the shared substrate for agents: MCP-style tool registry, permissioned execution sandboxes, state/memory, cost controls, eval harness. Target: [N] agents in production from [M] teams; zero sandbox escapes; per-agent cost visible.
- **Category:** Performance / Technical. **Weight:** 20 to 25. **Due:** 2027-12-31.
- **Milestones:** Q1 reference architecture + security review. Q2 platform GA, first 2 agents. Q3 [N/2] agents. Q4 [N] agents, platform team owns on-call.
- **Metric:** Agents hosted (Units). **Evidence:** platform catalog, security review sign-off.
- **Principal signal:** new platform category; defines security posture for agents company-wide.

**E2. Automate [X]% of [tier-1 support / code review / incident triage / data QA] with agents, with human-in-the-loop quality over [Y]%**

- **Description:** Deliver agentic automation for a high-volume workflow, measured on deflection or automation rate and on quality (human audit sample agreement over [Y]%), with explicit fallback to humans. Baseline in Q1.
- **Category:** Performance / Business. **Weight:** 15 to 20. **Due:** 2027-12-31.
- **Milestones:** Q1 baseline + eval set. Q2 shadow mode. Q3 [X/2]% live. Q4 [X]%.
- **Metric:** Automation percent. **Evidence:** audit sample report, business-owner sign-off.
- **Principal signal:** measurable business outcome with disclosed quality guardrail.

**E3. Deliver an internal developer AI toolchain (repo-aware assistant, docs agent, incident copilot) with [X]% monthly adoption and NPS over [Y]**

- **Description:** Build and roll out internal AI tools on top of the agent platform; measure adoption, satisfaction and time saved (self-reported plus telemetry). Replace or retire tools that fail the bar.
- **Category:** Performance / Technical. **Weight:** 10 to 15. **Due:** 2027-12-31.
- **Milestones:** Q1 needs survey. Q2 two tools GA. Q3 adoption at [X/2]%. Q4 target + retirement decisions made.
- **Metric:** MAU percent. **Evidence:** adoption dashboard, survey.
- **Principal signal:** productivity across the whole engineering org.

### F. Technical strategy and architecture

**F1. Author the [org] AI platform 3-year technical strategy and get it ratified by [CTO / VP]**

- **Description:** Produce the multi-year direction (build/buy/partner, model portfolio, compute strategy, data and eval foundations, sequencing, investment asks) with a 12-month roadmap that teams plan against. Success: ratified by [forum] by [date]; [N] team roadmaps reference it; quarterly refresh cadence established.
- **Category:** Performance / Strategy. **Weight:** 15 to 20. **Due:** 2027-03-31 (then quarterly refresh milestones).
- **Milestones:** Q1 strategy ratified. Q2 team roadmaps aligned. Q3 refresh #1. Q4 refresh #2 + year review.
- **Metric:** Teams aligned (Units). **Evidence:** strategy doc, ratification minutes, roadmap links.
- **Principal signal:** the defining principal artifact: multi-year, org-level, adopted.

**F2. Run an architecture review and ADR program covering 100% of tier-1 AI system decisions**

- **Description:** Establish the review forum, ADR template and decision log; chair or delegate reviews; target 100% of tier-1 decisions recorded, median review turnaround under [T] days, and [N] decisions reversed cheaply because of the log.
- **Category:** Performance / Technical. **Weight:** 10. **Due:** 2027-12-31.
- **Milestones:** Q1 forum live. Q2 to Q4 quarterly coverage report.
- **Metric:** Coverage percent. **Evidence:** ADR repo, forum minutes.
- **Principal signal:** institutional decision quality rather than personal heroics.

**F3. Reduce AI tech debt: retire [N] legacy pipelines / duplicate serving stacks / unsupported model versions**

- **Description:** Inventory, prioritize and drive retirement of duplicate or unsupported AI infrastructure; measure components retired and run-cost removed ($[X]/yr).
- **Category:** Performance / Operational Excellence. **Weight:** 10. **Due:** 2027-12-31.
- **Milestones:** Q1 inventory + kill list. Q2 to Q4 retire per schedule.
- **Metric:** Components retired (Units). **Evidence:** inventory, cost delta.
- **Principal signal:** owns the unglamorous org-level cleanup.

**F4. Lead build-vs-buy evaluations for [N] major AI capabilities with documented TCO**

- **Description:** Run structured evaluations (requirements, bake-off, TCO over 3 years, risk) for [N] capability decisions (e.g. vector store, eval tooling, agent framework, GPU scheduler); each closes with a decision record and a committed owner.
- **Category:** Performance / Strategy. **Weight:** 10. **Due:** 2027-09-30.
- **Milestones:** one decision per quarter.
- **Metric:** Decisions closed (Units). **Evidence:** decision records.
- **Principal signal:** enterprise-level judgment, money on the line.

### G. Force multiplication: mentoring, hiring, standards

**G1. Grow [N] engineers to the next level through structured sponsorship**

- **Description:** Sponsor [N] named senior/staff engineers: agreed growth plans, stretch ownership of cross-team problems, design-review coaching, promotion packet support. Success: [N] promotions or documented readiness by year end; each has led at least one cross-team design review.
- **Category:** People / Leadership. **Weight:** 10 to 15. **Due:** 2027-12-31.
- **Milestones:** Q1 plans agreed. Q2/Q3 stretch assignments delivered. Q4 promo cycle outcomes.
- **Metric:** Engineers promoted or ready (Units). **Evidence:** growth plans, manager confirmation.
- **Principal signal:** multiplies through people with named outcomes.

**G2. Establish and run an AI engineering guild / community of practice with [N] active members**

- **Description:** Monthly forum, shared standards, office hours, internal talks; target [N] active members from [M] teams, [X] standards adopted org-wide, satisfaction over [Y]%.
- **Category:** People / Leadership. **Weight:** 5 to 10. **Due:** 2027-12-31.
- **Milestones:** Q1 charter + first session. Quarterly attendance and standards adopted.
- **Metric:** Active members (Units). **Evidence:** attendance, standards list.
- **Principal signal:** horizontal influence without authority.

**G3. Raise the hiring bar for AI roles: redesign the loop and interview [N] candidates**

- **Description:** Own the technical interview loop for senior+ AI engineering roles (work-sample design, rubric, calibration), train [N] interviewers, serve as bar-raiser on [M] loops; measure offer-accept rate and 6-month new-hire performance.
- **Category:** People / Leadership. **Weight:** 5 to 10. **Due:** 2027-12-31.
- **Milestones:** Q1 loop redesigned. Q2 interviewers trained. Q3/Q4 loops conducted.
- **Metric:** Loops (Units). **Evidence:** rubric, recruiting data.
- **Principal signal:** shapes who the org becomes.

**G4. Publish [N] internal engineering standards / playbooks with measured adoption**

- **Description:** Author standards (prompt engineering guide, agent security baseline, GPU job hygiene, eval minimums); each with an adoption metric and owner. Target: [N] published, median adoption over [X]%.
- **Category:** Performance / Technical. **Weight:** 5 to 10. **Due:** 2027-12-31.
- **Milestones:** one standard per quarter minimum.
- **Metric:** Standards published (Units). **Evidence:** docs, adoption data.
- **Principal signal:** codified leverage.

### H. Cross-org influence and communication

**H1. Deliver quarterly AI platform business reviews to [exec forum] with decisions taken**

- **Description:** Own the quarterly narrative (metrics, risks, asks) for the AI platform; each review yields at least one recorded decision or investment outcome. Measures communication at the level the role demands.
- **Category:** Performance / Leadership. **Weight:** 5 to 10. **Due:** 2027-12-31.
- **Milestones:** one review per quarter.
- **Metric:** Reviews delivered (Units). **Evidence:** decks, decision log.
- **Principal signal:** executive-level communication cadence.

**H2. Broker [N] cross-organization agreements (shared platform, data access, compute pooling) with signed owners**

- **Description:** Identify and land agreements between orgs that unblock shared infrastructure or remove duplication; each closes with a written agreement, owner and success metric.
- **Category:** Performance / Leadership. **Weight:** 5 to 10. **Due:** 2027-12-31.
- **Milestones:** Q2 first agreement; Q4 [N].
- **Metric:** Agreements (Units). **Evidence:** agreements, follow-up metrics.
- **Principal signal:** influence across directors/VPs.

**H3. Partner with [product / business unit] to ship [N] AI capabilities tied to [revenue / cost / NPS] outcomes**

- **Description:** Act as technical counterpart to [business leader]; co-own the roadmap for [N] AI-powered features; each ships with a pre-registered business metric and a post-launch readout.
- **Category:** Performance / Business. **Weight:** 15. **Due:** 2027-12-31.
- **Milestones:** quarterly readouts.
- **Metric:** Capabilities shipped (Units). **Evidence:** readouts.
- **Principal signal:** business outcome ownership, not just infra.

### I. Operational excellence, reliability, security

**I1. Achieve [X] nines availability for AI platform services with error budgets reported monthly**

- **Description:** Define SLOs for every tier-1 AI service, run error-budget policy, drive the top reliability fixes; target availability from [baseline] to [target], zero SEV1 repeats.
- **Category:** Performance / Operational Excellence. **Weight:** 10 to 15. **Due:** 2027-12-31.
- **Milestones:** Q1 SLOs defined. Q2 error-budget policy live. Q3/Q4 targets met.
- **Metric:** Availability percent. **Evidence:** SLO dashboard, postmortems.

**I2. Close [N] AI-specific security findings and establish a prompt-injection / data-exfiltration test suite in CI**

- **Description:** Threat-model the AI surface, remediate findings, and gate releases on an adversarial test suite; target zero open high/critical findings over 30 days, suite covering 100% of externally exposed AI features.
- **Category:** Performance / Operational Excellence. **Weight:** 10. **Due:** 2027-09-30.
- **Milestones:** Q1 threat model. Q2 suite in CI. Q3 findings closed.
- **Metric:** Findings closed (Units). **Evidence:** security review, CI reports.

**I3. Reduce total AI run cost by [X]% while serving [Y]% more traffic (FinOps)**

- **Description:** Own the AI cost program jointly with FinOps: unit economics per feature, budgets, anomaly alerts, optimization backlog. Target net cost down [X]% on [Y]% more volume.
- **Category:** Performance / Business. **Weight:** 15. **Due:** 2027-12-31.
- **Milestones:** Q1 unit economics live. Quarterly savings report.
- **Metric:** Cost (Amount). **Evidence:** FinOps report.

### J. External presence and thought leadership

**J1. Represent the company externally: [N] talks / papers / OSS contributions on [topic]**

- **Description:** Deliver [N] external artifacts (conference talk, technical blog, paper, upstream contribution to [project]) on software-factory or GPU-efficiency work, with approval from comms/legal; measure reach and inbound recruiting or partner contacts.
- **Category:** Development / Leadership. **Weight:** 5. **Due:** 2027-12-31.
- **Milestones:** Q2 first artifact; Q4 [N].
- **Metric:** Artifacts (Units). **Evidence:** links.
- **Principal signal:** influence outside the company; recruiting brand.

**J2. File [N] invention disclosures / patents from platform work**

- **Description:** Identify and file disclosures for novel scheduling, evaluation or agent-safety techniques developed during the year.
- **Category:** Development. **Weight:** 5. **Due:** 2027-12-31.
- **Metric:** Disclosures (Units). **Evidence:** filing records.

### K. Development goals (personal growth; most tenants want 1 or 2)

**K1. Deepen executive communication: deliver [N] exec-level narratives with pre-read docs; collect feedback scores over [X]**

- **Description:** Practice the written-narrative format for exec forums; solicit structured feedback from [manager / skip] after each; target measurable improvement in clarity ratings.
- **Category:** Development. **Weight:** 5 to 10. **Due:** 2027-12-31.

**K2. Build financial fluency: own the AI platform budget line and present variance analysis quarterly**

- **Description:** Learn the org's budgeting and TCO process well enough to own the AI infrastructure budget with finance; deliver quarterly variance analysis.
- **Category:** Development. **Weight:** 5. **Due:** 2027-12-31.

**K3. Stay hands-on: ship [N] production changes per quarter personally in the core platform**

- **Description:** Guardrail against drift into pure coordination: personally land [N] meaningful changes per quarter (not docs) in [repo/system], reviewed by the owning team.
- **Category:** Development. **Weight:** 5. **Due:** 2027-12-31.

**K4. Formal learning: complete [course / certification] in [distributed training systems / GPU programming / AI risk management] and apply it to [goal B1/D3]**

- **Description:** Tie learning to a performance goal so it has an application test, not just a certificate.
- **Category:** Development. **Weight:** 5. **Due:** 2027-06-30.

---

## 4. Ready-made 5-goal sets

Weights sum to 100. Swap goals by letter code.

**Set 1: Platform builder (software factory + GPU heavy)**

| # | Goal | Weight |
|---|---|---|
| 1 | A1 AI-native software factory used by [N] teams | 30 |
| 2 | B1 Fleet GPU utilization [baseline] to [target] | 25 |
| 3 | D1 Org-wide LLM evaluation framework | 15 |
| 4 | F1 3-year AI platform strategy ratified | 15 |
| 5 | G1 Grow [N] engineers to next level | 10 |
| 6 | K1 Executive communication (development) | 5 |

**Set 2: Compute efficiency and cost**

| # | Goal | Weight |
|---|---|---|
| 1 | B1 Fleet GPU utilization | 30 |
| 2 | B2 Unit cost per run / per 1M tokens down [X]% | 20 |
| 3 | B3 GPU observability + chargeback | 15 |
| 4 | C1 Unified inference platform | 15 |
| 5 | G2 AI engineering guild | 10 |
| 6 | K2 Financial fluency (development) | 10 |

**Set 3: Agentic software factory**

| # | Goal | Weight |
|---|---|---|
| 1 | A4 AI coding-agent adoption with measured quality | 25 |
| 2 | E1 Internal agent platform hosting [N] agents | 25 |
| 3 | A5 Eval-gated spec-to-production pipeline | 15 |
| 4 | D4 LLM observability + incident response | 15 |
| 5 | G1 Sponsorship of [N] engineers | 10 |
| 6 | K3 Stay hands-on (development) | 10 |

**Set 4: Strategy and governance-leaning**

| # | Goal | Weight |
|---|---|---|
| 1 | F1 3-year strategy | 25 |
| 2 | D1 Evaluation framework | 20 |
| 3 | D3 AI governance controls pass audit | 15 |
| 4 | B1 GPU utilization | 20 |
| 5 | H1 Quarterly exec business reviews | 10 |
| 6 | J1 External talks / OSS (development) | 10 |

## 5. Writing rules that survive calibration

- **Outcome, not activity.** "Lead time 9 days to 3 days" beats "Implement CI improvements". Commits, PR counts, tokens consumed and meetings held are weak proxies and read as padding.
- **Baseline before target.** If you cannot state the baseline, make Q1 milestone "measure baseline" and set the target as a percent change.
- **One headline metric per goal, plus one guardrail.** Utilization up + queue wait not worse. Cost down + latency SLO held. Automation up + human-audit agreement held.
- **Name the scope.** Which teams, clusters, orgs. Scope is what distinguishes principal from staff in a calibration room.
- **Name your role.** Own / sponsor / consult. Reviewers discount goals where your part is unclear.
- **Say why it needs a principal.** One clause in the Description: "spans [N] orgs", "sets the standard for", "multi-year".
- **Quarterly milestones with their own status.** Workday milestones each carry a Due Date and Status; update them, they show in the review form.
- **Evidence plan up front.** Say what artifact proves it (dashboard, ADR, report). Attach as the year progresses so the self-review writes itself.
- **Weights tell a story.** Two heavy goals that define the year, two medium leverage goals, one or two light development goals.
- **Keep Description under ~120 words.** The review form truncates visually; the title and first sentence carry the weight.

## 6. Sources

Workday field reference and goal setup

- [Workday: Reference, Individual Goal Fields](https://doc.workday.com/admin-guide/en-us/human-capital-management/talent/goals/reference--individual-goal-fields.html)
- [Workday: Goal setup (Maintain Goal Setup)](https://doc.workday.com/admin-guide/en-us/human-capital-management/talent/goals/hir1626900528331.html)
- [Colorado School of Mines: Workday Goal Setting job aid](https://mines.edu/human-resources/wp-content/uploads/sites/88/2024/11/Workday-Goal-Setting-1.pdf)
- [Cornell HR: Goal Management in Workday](https://hr.cornell.edu/sites/default/files/2023-01/Goal%20Management.pdf)
- [Texas A&M: Performance management SMART goals (Workday)](https://employees.tamu.edu/orgdev/_media/documents/performance-management-smart-goals.pdf)
- [NC OSHR: Goal setting template](https://oshr.nc.gov/state-employee-resources/performance-management/goal-setting-template)
- [UQ: Executive goal library](https://staff.uq.edu.au/files/74428/executive_goal_library.pdf)
- [CMU HR: Goal setting for employees](https://www.cmu.edu/hr/resources/performance-management-merit-resources/goal-setting-employee.html)
- [UVA HR: Goal setting resources](https://hr.virginia.edu/career-development/pm/goal-setting-resources)

Principal-level expectations

- [Intercom: Setting and prioritizing goals as a principal engineer](https://www.intercom.com/blog/setting-prioritizing-goals-as-a-principal-engineer)
- [Eugene Yan: Advice for new principal tech ICs](https://eugeneyan.com/writing/principal/)
- [GitLab: Dev career framework, Principal Engineer](https://handbook.gitlab.com/handbook/engineering/careers/matrix/development/dev/principal/)
- [GitLab: Staff engineers training](https://handbook.gitlab.com/handbook/engineering/careers/training/staff-engineers/)
- [LeadDev: Who are staff, principal and distinguished engineers](https://leaddev.com/career-ladders/who-are-staff-principal-and-distinguished-engineers)
- [LeadDev: The reality of being a principal engineer](https://leaddev.com/hiring/reality-being-principal-engineer)
- [Pragmatic Engineer: What is a staff engineer](https://newsletter.pragmaticengineer.com/p/what-is-a-staff-engineer)
- [Pragmatic Engineer: What is a principal engineer at Amazon](https://newsletter.pragmaticengineer.com/p/what-is-a-principal-engineer-at-amazon)
- [Amazon: Principal Engineering community tenets](https://www.amazon.jobs/en/landing_pages/pe-community-tenets)
- [Levels.fyi: Standard SWE level framework](https://www.levels.fyi/blog/swe-level-framework.html)
- [Okoone: Force multiplication in senior engineering](https://www.okoone.com/?p=49596)

Principal AI engineer role postings (2026)

- [WeBuild AI: Principal AI Engineer](https://apply.workable.com/webuild-ai/jobs/view/DB12234228.md)
- [Index Ventures jobs: Principal AI Engineer](https://www.indexventures.com/startup-jobs/remote/principal-ai-engineer-1/)
- [Toptal: AI engineer job description](https://www.toptal.com/developers/artificial-intelligence/job-description)

Software factory, DORA, developer productivity

- [GitLab: Measure software factory performance](https://about.gitlab.com/topics/software-factory/performance-measurement/)
- [DORA: Impact of generative AI in software development](https://dora.dev/research/ai/gen-ai-report/dora-impact-of-generative-ai-in-software-development.pdf)
- [DORA: Platform engineering capability](https://dora.dev/capabilities/platform-engineering/)
- [LeadDev: The 8 software engineering metrics AI broke](https://leaddev.com/ai/the-8-software-engineering-metrics-ai-broke)
- [Octopus: Engineering vitals in the age of AI](https://octopus.com/blog/engineering-vitals-in-the-age-of-ai)
- [N-iX: DORA metrics in software engineering](https://www.n-ix.com/dora-metrics-software-engineering/)
- [Cortex: DRIVE and DORA](https://www.cortex.io/post/drive-and-dora)
- [Pragmatic Engineer: Measuring developer productivity, real-world examples](https://newsletter.pragmaticengineer.com/p/measuring-developer-productivity-bae)
- [Perdoo: 20 OKR examples for engineering teams](https://www.perdoo.com/resources/online-guides/20-okr-examples-for-engineering-teams)
- [Microsoft Learn: Plan platform engineering (OKRs)](https://learn.microsoft.com/mt-mt/platform-engineering/plan)

GPU utilization and efficiency

- [NVIDIA: Measure GPU compute efficiency at scale with Tensor FLOP Utilization](https://developer.nvidia.com/blog/measure-gpu-compute-efficiency-at-scale-with-nvidia-tensor-flop-utilization/)
- [CoreWeave: Measuring MFU and job performance](https://docs.coreweave.com/products/sunk/optimize_workloads/measuring-mfu-and-job-performance)
- [Modal: GPU utilization guide](https://modal.com/blog/gpu-utilization-guide)
- [Mirantis: How to measure and monitor GPU utilization](https://www.mirantis.com/measure-gpu-utilization/)
- [FinOps Foundation: Optimizing GPU utilization on AWS](https://www.finops.org/wg/optimizing-gpu-utilization-aws/)
- [Last9: The GPU metrics that actually matter](https://last9.io/blog/the-gpu-metrics-that-actually-matter.md)
- [Lambda: MFU white paper](https://lambda.ai/hubfs/4.%20Resources/White%20Papers/Lambda%20MFU.pdf)

Evaluation and governance

- [IBM: LLM evaluation](https://www.ibm.com/think/insights/llm-evaluation)
- [OpenAI: Evals drive the next chapter of AI](https://openai.com/index/evals-drive-next-chapter-of-ai/)
- [Governance from metrics: runtime framework for continuous LLM compliance monitoring (arXiv)](https://arxiv.org/pdf/2605.24737)
- [LLM harms: a taxonomy and discussion (arXiv)](https://arxiv.org/pdf/2512.05929)
