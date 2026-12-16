# ux-audit

> Audit a user flow or interface area, prove each finding, and get small fixes in a recommended order.

`ux-audit` is an [Agent Skill](https://agentskills.io/specification) for **Claude Code** and **Codex**. It reviews only; it changes code only when you ask.

## Two paths

| Path | Checks | Proof |
| --- | --- | --- |
| 1. Generic | Consistency, discoverability, brand design language, understanding | Inline links to Nielsen Norman Group, Baymard Institute, Statista, Laws of UX and WCAG 2.2 |
| 2. Your input | Your principles and focus points | Your own points, cited by ID |

## Install

From the repository root:

```bash
./install.sh --skill ux-audit
```

## Use

```text
/ux-audit https://example.com/signup generic
/ux-audit the checkout flow, focus: one primary action per screen, guest checkout first
```

If the scope or path is missing, the skill asks.

## Output

A short summary, findings by priority (P1 to P3) with why it matters and why the fix helps, a table of small implementation slices in order, and what was not checked.

After the report, the skill asks whether you want a specification file (`ux-audit-spec-yyyy-mm-dd-count.md`, numbered per day) for agent-based implementation or more detail on a finding.
