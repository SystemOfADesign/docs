# AI Engineering Velocity & Quality Metrics

| Category | Metric Name | What It Measures | Where / How to Pull It | Primary Source / Benchmark |
| :--- | :--- | :--- | :--- | :--- |
| **Throughput** | **PRs Merged vs. Opened** | Weekly/daily shipping volume vs. incoming work | GitHub Insights → Pulse (`is:pr is:merged`) | Theo Browne |
| **Throughput** | **PRs Merged per Engineer** | Individual shipping cadence over fixed windows (day, week, sprint) | `gh pr list --author @me --state merged` | Theo Browne |
| **Throughput** | **Daily PR Absorption Rate** | Total external/agent PRs reviewed and absorbed per day | Repo PR merge logs (e.g., ~50 PRs/day) | Steve Yegge (Beads) |
| **Throughput** | **PR Merge Rate (%)** | Ratio of merged PRs to total opened/submitted PRs | `Merged PRs / Total PRs` (e.g., ~88% target) | Steve Yegge (Beads) |
| **Throughput** | **Linked PRs per Work Thread** | Discrete, mergeable PRs generated per task or agent session | Agent thread metadata / branch prefixes | Theo Browne (T3 Code) |
| **Cycle Speed** | **Median Time-to-Merge** | Wall-clock time from PR creation to CI-green merge | `mergedAt - createdAt` (e.g., <15 hrs median) | Theo Browne / Steve Yegge |
| **Cycle Speed** | **PR Review Wait Time** | Time a PR sits waiting for initial review (bottleneck check) | PR timeline (`firstReviewAt - createdAt`) | Google DORA Research |
| **Cycle Speed** | **Parallel Agent Concurrency** | Simultaneous agent threads/worktrees actively executing | Active git worktrees / agent orchestration logs | Theo Browne / Steve Yegge |
| **Review Efficiency** | **Mean Review Rounds to Merge** | Average review iterations required before approval | CI & review loop count (e.g., 1.32 rounds target) | Theo Browne |
| **Review Efficiency** | **High-Friction PR Rate (5+ Rounds)** | % of PRs stuck in 5+ review cycles (measures spec clarity) | PR review cycle histogram (e.g., <1.5% target) | Theo Browne |
| **Review Efficiency** | **Substantive Review Comment Rate** | % of PRs receiving actionable feedback vs. rubber-stamps | Non-empty PR review comment threads | Theo Browne |
| **Review Efficiency** | **PR Size Discipline (Median Diff)** | Lines changed per PR (guards against +154% AI bloat) | `additions + deletions` per merged PR | Theo Browne / DORA |
| **Code Quality** | **First-Pass CI Green Rate (%)** | % of PRs passing typecheck, lint, and tests on first run | GitHub Actions / CI check run history | Theo Browne |
| **Code Quality** | **Regression & Revert Rate (%)** | Post-merge reverts or hotfixes per batch of shipped PRs | Revert commits / bug-fix PR ratio (e.g., <1.5%) | Theo Browne / DORA |
| **Code Quality** | **Automated Test Coverage Ratio** | % of shipped PRs accompanied by new/updated verification tests | Diff file filter (`*test*` / `*spec*` touched) | Simon Willison |
| **Code Quality** | **Multi-Model "Council" Score** | Automated cross-model code review score (1–10) & issue count | Secondary LLM review check in CI pipeline | Theo Browne |
| **Agent Autonomy** | **Zero-Intervention Completion Rate** | % of tasks/PRs resolved without manual human takeover | Agent session logs (human vs. agent commits) | Zach Lloyd (Warp) |
| **Agent Autonomy** | **Agent Turn & Tool-Recovery Efficiency** | Tool calls per resolved issue & self-recovery from build errors | Agent CLI / MCP execution telemetry | Zach Lloyd (Warp) |
| **Cost & Efficiency** | **Output per Dollar / Token Burn** | Merged PRs delivered per subscription or API dollar spent | Token usage logs vs. merged PR count | Theo Browne / Simon Willison |
| **Cost & Efficiency** | **API / CI Rate-Limit Overhead** | GraphQL/REST API & CI compute consumed per watched PR | GitHub API rate-limit headers & CI minutes | Theo Browne (T3 Code) |
