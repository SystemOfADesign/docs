# Code Mode: research and implementation notes

**Date:** December 9, 2026 | **Status:** Architecture proposal, not a tested deployment

## Executive summary

Code Mode lets an agent generate a program that discovers, invokes and composes tools, rather than requiring model inference after every individual operation. It complements MCP; it does not replace the protocol. For Claude Code pinned to 2.1.285 on Linux, investigate OpenAI mcpfs plus the existing Bash tool. For Sprout, build a secure, general-purpose execution service independently of the tool interface, then evaluate Cloudflare's Code Mode abstractions and mcpfs. Do not introduce both a Code Mode MCP proxy and mcpfs merely to achieve the same functionality.

## 1. The pattern

Traditional tool calling returns intermediate tool results to the model. Code Mode moves predictable loops, branching, parallelism, filtering and aggregation into executable code. The model still handles planning, ambiguity, unexpected results and final interpretation. Tool discovery can be progressive rather than loading every schema into context.

Example (illustrative TypeScript; actual tool signatures depend on the servers):

```ts
const emails = await outlook.search({ unread: true, days: 7 });
const ids = [...new Set(emails.flatMap(e =>
  ((e.subject ?? '') + ' ' + (e.body ?? '')).match(/[A-Z]+-\d+/g) ?? []
))];
const results = await Promise.allSettled(ids.map(id => jira.getTicket({ id })));
return results.map((r, i) => r.status === 'fulfilled'
  ? { id: ids[i], status: r.value.status, priority: r.value.priority }
  : { id: ids[i], error: 'lookup failed' });
```

In production, bound concurrency, paginate, enforce tool budgets and report partial failures. Parallel native tool calls can also reduce latency; benchmark rather than assuming one inference per call. Cloudflare's reported large reduction in tool schema footprint is not equivalent to a reduction in total task tokens.

## 2. Three implementations

| Approach | Discovery | Execution | Isolation |
|---|---|---|---|
| Anthropic native Code Mode | Native tool discovery | Model-generated programs using supported tools | Anthropic-provided runtime where supported |
| Cloudflare Code Mode | Searchable API/tool descriptions | JavaScript, executor abstraction | Default DynamicWorkerExecutor uses Cloudflare Workers / Worker Loader |
| OpenAI mcpfs | Filesystem, search, help | Shell, Python or any language that can invoke executable tools | Supplied by host; mcpfs is not a sandbox |

Cloudflare and Anthropic describe related architectural patterns, not one jointly authored implementation. Cloudflare's two-tool search/execute API is a useful design, not a mandatory interface. Exact package APIs and Claude Code version gates should be confirmed against the deployed versions.

## 3. Claude Code 2.1.285 on Linux

Native experimental Code Mode was discussed as requiring a newer Claude Code release (2.1.323 or later); verify current official documentation, supported models, organizational restrictions and headless/SDK compatibility before relying on it. No upgrade is assumed here.

### Option A: skill only

Add guidance to global `CLAUDE.md` or `~/.claude/skills/code-mode/SKILL.md`:

```markdown
---
name: code-mode
description: Prefer programmatic execution for predictable multi-step operations.
---
Use scripts for repeated, independent or data-intensive operations. Discover schemas before invoking tools. Batch with bounded concurrency, filter locally, return concise results, preserve approvals, and report failures. Use normal tool calls when intermediate reasoning is necessary.
```


### Option B: separate Code Mode MCP proxy

Claude Code -> MCP search/execute tools -> isolated JavaScript runtime -> authorized downstream MCP servers. Works without native Code Mode if the client can call the proxy. Useful for centrally enforced execution policies and clients without Bash.

### Option C: mcpfs (recommended experiment)

Claude Code -> Bash -> program -> mcpfs mount -> downstream MCP servers.

[mcpfs](https://github.com/openai/mcpfs) exposes MCP capabilities through filesystem-oriented interfaces and executable tool entries. Discover the actual mount layout and tool command syntax from the repository and `--help` before using them. A conceptual Python adapter:

```python
import json, subprocess

def call_tool(executable, cli_args):
    # cli_args must follow the actual mounted tool's documented syntax.
    result = subprocess.run([executable, *cli_args], check=True,
                            capture_output=True, text=True, timeout=30)
    return json.loads(result.stdout)
```

Use the adapter for bounded parallel calls, local filtering and compact output. Verify output encoding and error behavior first. Install and mount on Linux, teach Claude how to discover tools, then remove redundant direct MCP registrations only where doing so does not lose required approvals or features. Retain native tools for editing and other operations not exposed through the mount.

**No separate Code Mode MCP server is necessary with mcpfs and Bash.** The original MCP servers remain necessary. Bash is an execution mechanism, not automatically a secure sandbox; Claude Code's approval for a script may not independently approve each nested tool call. Enforce sensitive operations downstream.

mcpfs was discussed as a developer demonstration rather than a production-ready service; verify its current Linux/mount requirements, authentication support, catalog refresh behavior, timeouts and output formats. Prior discussion identified interactive OAuth, mount-time discovery and short response timeouts as potential limitations; treat those as version-dependent until tested. A read-only mount does not make tool invocations read-only.

## 4. Sprout architecture

Assumptions: existing Python agent harness, enterprise identity/RBAC and GKE deployment. No repository or cluster inspection has been performed. Keep the sandbox independent of the tool interface so it can also support data analysis, file generation, executable skills and workflows.

```mermaid
flowchart TD
    A[Sprout Python agent harness] --> B[Direct tool calls]
    A --> C[Code execution service]
    C --> D[Isolated per-run runtime]
    D --> E[Restricted tool RPC bridge or mcpfs]
    E --> F[Enterprise tool gateway]
    B --> F
    F --> G[MCP servers / native tools / internal APIs]
```

### Cloudflare route

The `@cloudflare/codemode` library includes code execution abstractions. The default Worker Loader-based executor provides JavaScript isolation on Cloudflare infrastructure; it is not a turnkey self-hosted GKE sandbox. Evaluate the replaceable executor interface and connector abstractions using the actual package version. Self-hosted workerd is a separate evaluation, not proof that the hosted Worker Loader API runs unchanged on GKE.

### General-purpose sandbox route

Expose a native `execute_code` tool from Python. Run generated Python or JavaScript in a dedicated isolated workload, with a restricted tool bridge. Optionally mount mcpfs if compatible with the chosen isolation boundary. Never weaken isolation or grant broad mount privileges just to make mcpfs work; a brokered RPC interface is a viable alternative.

| Runtime | Considerations |
|---|---|
| GKE Sandbox / gVisor | Natural candidate for existing GKE; check node pool support, workload compatibility, mount restrictions and startup cost |
| Firecracker microVMs | Stronger VM-style isolation; higher operational complexity |
| workerd | Lightweight JS isolates; investigate self-hosted integration and host capabilities |
| QuickJS, Deno, Node VM | Useful language runtimes; not sufficient on their own as a hostile multi-tenant security boundary |

Recommended interfaces (pseudocode):

```python
async def search_tools(query, context):
    return await registry.search(query, principal=context.principal)

async def execute_code(code, language, context):
    return await sandbox.run(code=code, language=language,
        run_identity=context.run_identity, timeout_seconds=30,
        max_tool_calls=100)

async def invoke_tool(run_identity, tool, args):
    principal = await identities.resolve(run_identity)
    await policy.authorize(principal, tool, args)
    await approvals.enforce(principal, tool, args)
    return await registry.invoke(tool, args, principal=principal)
```

The execution service must bind run identity server-side; never trust model-generated user or tenant IDs. The tool registry should expose only authorized tools and validate every invocation, including arguments and object-level access. Credentials remain outside the sandbox.

## 5. Enterprise security and operations

- Deny network egress by default; permit only the authenticated broker channel. Prevent access to metadata endpoints, secrets, host sockets and other tenants.
- Use isolated ephemeral filesystems, unprivileged workloads, minimal images, bounded CPU/memory/time/output/tool calls and cancellation. Do not reuse writable state across principals.
- Apply per-tool and per-object authorization on every invocation; require explicit approval for consequential writes. Support idempotency, retries and partial-failure reporting. Do not assume rollback of external side effects.
- Treat tool results as untrusted data; guard against prompt injection, command injection and unintended data transfer. Enforce data classification, retention and approved destinations at the gateway.
- Audit run ID, principal, code hash, tool names, policy decisions, timing and outcomes. Redact sensitive payloads and protect execution traces. Use restricted artifacts and approved data handling controls.
- Test sandbox escapes, cross-tenant access, credential leakage, denial of service and unauthorized nested writes with security review before production.

## 6. Implementation roadmap

1. Inventory existing tools and security requirements; confirm GKE isolation support and corporate restrictions. Pin dependency versions.
2. Build a read-only POC with three native meta-tools: search, describe, execute. Keep direct calling available. Use synthetic data initially.
3. Evaluate Cloudflare connector/executor reuse versus a minimal RPC broker and mcpfs. Confirm Linux filesystem compatibility under the chosen sandbox.
4. Add authorization, audit, bounded concurrency, cancellation, error handling and artifact handling. Test denied tool access and tenant isolation.
5. Benchmark 30–50 representative tasks against the existing agent, including search, batch lookups and aggregation. Measure total tokens, model rounds, end-to-end p50/p95 latency, correctness, failure rate and sandbox startup overhead. Do not count a faster incorrect result as a win.
6. Introduce write-capable tools only after approval, audit and security tests pass; expand to document generation and executable skills as separate approved use cases.

Decision: start with mcpfs for the Linux Claude Code experiment. For Sprout, prioritize the secure execution service and a policy-enforcing tool gateway. Treat Cloudflare and mcpfs as alternative adapters to evaluate, not dependencies that must be deployed together.

## References

- Cloudflare, [Code Mode: The better way to use MCP](https://blog.cloudflare.com/code-mode/)
- Anthropic, [Code execution with MCP: Building more efficient agents](https://www.anthropic.com/engineering/code-execution-with-mcp)
- Cloudflare, [Code Mode: Give agents an entire API in 1,000 tokens](https://blog.cloudflare.com/code-mode-mcp/)
- [Cloudflare Code Mode package](https://github.com/cloudflare/agents/tree/main/packages/codemode)
- [Cloudflare Code Mode MCP server guide](https://developers.cloudflare.com/agents/model-context-protocol/guides/build-codemode-mcp-server/)
- [Claude Code Code Mode documentation](https://code.claude.com/docs/en/code-mode)
- [OpenAI mcpfs](https://github.com/openai/mcpfs)
- [GKE Sandbox](https://cloud.google.com/kubernetes-engine/docs/concepts/sandbox-pods)
- [gVisor](https://github.com/google/gvisor), [workerd](https://github.com/cloudflare/workerd), [Firecracker](https://github.com/firecracker-microvm/firecracker)

This document consolidates prior research and architectural recommendations. Links and version-specific behavior have not been freshly verified in this consolidation; code samples are illustrative, not tested integration code.
