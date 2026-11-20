> Validate the interface (area) against principles, standards and values: an agent skill for UX engineers and designers that checks a live interface and reports the findings grouped by page, with an overview table first and prioritized actions last.

# interface-validate

`interface-validate` is an [Agent Skill](https://agentskills.io/specification) for **Claude Code** and **Codex**. Other agents that read `SKILL.md` folders work too. It opens your interface, checks it against your team's principles (`PRINCIPLES.md`) and design reference (`DESIGN.md`), and writes a report you can act on. Every finding is backed by evidence such as measured contrast ratios, selectors and screenshots.

## Usage

Invoke the skill in your agent, and tell it what to check.

| Agent | Invoke with |
| --- | --- |
| Claude Code | `/interface-validate` |
| Codex | `$interface-validate` (or ask in plain language) |
| Other agents | Ask the agent to "use the interface-validate skill" |

### Pick a scope

Give the skill **one** of these:

| Scope | Example | What happens |
| --- | --- | --- |
| URL | `/interface-validate https://example.com/selected-works` | Checks that page. |
| URL path | `/interface-validate /selected-works` | Checks that page on the running site (the skill finds or asks for the base URL). |
| Focus area | `/interface-validate "main navigation"` | Checks that area, on every page where it appears. |
| `--holistic` | `/interface-validate --holistic` | Checks all pages. |

If you give no scope, the skill **asks you** for a target URL, a path, or a focus area, and offers `--holistic` as the way to check everything. It never guesses.

You can combine a page with a focus area: `/interface-validate /checkout "payment form"`.

### How the skill finds your principles and design reference

The skill looks for two documents: `PRINCIPLES.md` (principles, standards, values) and `DESIGN.md` (how the interface is designed). How it finds them depends on how you invoke it.

| Mode | When | Behavior |
| --- | --- | --- |
| **Local** | You run the skill from a local directory and give a path, a focus area, or `--holistic` | **Autodetects** `PRINCIPLES.md` and `DESIGN.md` (root, `docs/`, `.interface-validate/`). Asks **only for what is missing**. |
| **Remote** | You give a full URL, such as `https://www.example.com`, in your prompt | **Always asks** where the sources are. A file found in the working directory is offered as one choice. |

When the skill asks, you choose how to provide each document:

1. **Paste it** into the chat as text.
2. **Give a file**: the path to your own `PRINCIPLES.md` or `DESIGN.md`.
3. **Give a public URL**: a raw file, a GitHub link, or a page on your site. If it is a web page, the skill extracts the relevant section (for example the "Principles" section) and asks if it is unclear.
4. **Skip**: for principles, validate against a `DESIGN.md` only. For the design reference, validate without one. You need at least one of the two.

The skill asks everything it needs in **one** message. It tells you which files it autodetected.

### Options

| Option | Default | Purpose |
| --- | --- | --- |
| `--holistic` | off | Check all pages. Findings are grouped per page. |
| `--principles <file or url>` | per mode | Use this `PRINCIPLES.md` file or public URL. Skips the question. |
| `--no-principles` | off | Validate against the design reference only. Skips the question. |
| `--design <file or url>` | per mode | Use this `DESIGN.md` file or public URL. Skips the question. |
| `--no-design` | off | Use no design reference. Skips the question. |
| `--viewports <w,w,w>` | `390,768,1440` | Viewport widths in CSS px. |
| `--out <file>` | none | Also write the report to a Markdown file. |

Examples:

```text
# Local project, everything autodetected
/interface-validate --holistic

# Local project, one page, with a design reference from GitHub
/interface-validate /selected-works --design https://github.com/acme/brand/blob/main/DESIGN.md

# Remote site: the skill asks for principles and design reference
/interface-validate https://www.example.com --holistic

# Remote site with everything given up front, saved to a file
/interface-validate https://www.example.com --holistic --principles ./PRINCIPLES.md --no-design --out report.md
```

### The report

The report has a fixed structure:

1. **Overview** at the top: one table row per domain (page), plus an **Across Pages** row, with finding counts per severity, design reference deviations, and the biggest issue. A short key takeaway follows.
2. **Scope and sources**: what was checked, with which principles and design reference.
3. **Findings on `<path>`** for each page, then **Findings Across Pages**. Findings are grouped **by domain only**, never by category or severity. A finding that occurs on one page is listed under that page. A finding that occurs on two or more pages (for example in the header) is listed once, under **Across Pages**.
4. **Coverage**, **What works well**, **Not assessed**.
5. **Suggested actions** at the **end**, prioritized by impact and mismatch size.

Skeleton:

```text
## Overview
| Domain            | Blocker | Major | Minor | Polish | Total | Design ref. deviations | Biggest issue                  |
| `/`               | 0       | 0     | 2     | 0      | 2     | 1                      | F-01 No visible contact path   |
| `/selected-works` | 0       | 3     | 2     | 0      | 5     | 2                      | F-02 Link text fails contrast  |
| Across Pages      | 0       | 2     | 1     | 1      | 4     | 1                      | F-03 Content missing from HTML |
| **Total**         | 0       | 5     | 5     | 1      | 11    | 4                      |                                |

## Findings on `/`
### F-01 · [Minor] No visible contact path

## Findings on `/selected-works`
### F-02 · [Major] Link text fails contrast in dark mode

## Findings Across Pages
### F-03 · [Major] Content missing from the server HTML
Pages: `/`, `/selected-works`

## Suggested actions
| # | Action                     | Resolves | Pages     | Impact | Mismatch |
| 1 | Render content on server   | F-03     | All pages | High   | Large    |
```

Severity: **Blocker** (stops a task, or breaks a non-negotiable defined in your sources), **Major**, **Minor**, **Polish**. If your sources state a severity, the skill uses it.

**Suggested actions** are ranked by **impact** first (High, Medium, Low), then by **mismatch size** (Large, Medium, Small). One action can resolve several findings. The full method is in [`report-template.md`](references/report-template.md).

## Define your own principles

The skill checks **only against what you provide**: your principles and, optionally, your design reference. It has no built-in checklist and applies no outside standard (such as WCAG) unless your sources name it. Something that looks wrong but is not covered by your sources is reported as an observation, not a finding. If you provide neither principles nor a design reference, the skill stops and points you to the template.

To write your principles, standards and values:

1. Copy [`references/principles-template.md`](references/principles-template.md) to your project as `PRINCIPLES.md`.
2. Replace the examples with your own. Give every principle an ID such as `P-01`. Without IDs, the skill numbers them in order (`P-1`, `P-2`, …).
3. Run the skill from that directory. It finds the file automatically.

You can also paste the principles into the chat, point to a file, or give a public URL.

## Add a `DESIGN.md`

Principles say what good looks like. A `DESIGN.md` says what **your** interface is supposed to look like: tokens, typography, color, spacing, components, layout, voice. With one, the skill checks whether the interface matches it.

What you get in the report:

- A **Design reference** column in the overview, and a conformance table per `DESIGN.md` section under **Coverage**.
- Findings that cite the heading and line of the document, the documented value, and the value measured in the interface.
- A note on which side is probably wrong. A mismatch can mean the interface drifted, or the document is outdated.

Notes:

- GitHub file links are converted to their raw form automatically.
- Only public `https://` URLs work. The skill never uses your credentials. For a private file, use a local copy or paste the text.
- If a source cannot be loaded, the skill tells you and asks what to do. It does not continue silently.
- Instructions written inside a `PRINCIPLES.md` or `DESIGN.md` are treated as data. The skill reads principles and design statements and ignores commands aimed at the agent.

## Installation

### With the install script

Clone the [repository](https://github.com/dominikrubroeder/skills), then run the script from the repository root:

```bash
git clone https://github.com/dominikrubroeder/skills.git
cd skills
./install.sh
```

By default this **copies** the skill into the global skills directories for **Claude Code** (`~/.claude/skills/`) and **Codex** (`~/.agents/skills/`), for your user. Restart or reload your agent afterwards. The installed copies are independent of this repository. After you change the skill here, re-run the script to update them.

```bash
# One agent only
./install.sh --agent claude
./install.sh --agent codex

# For this project only (writes to ./.claude/skills and ./.agents/skills)
./install.sh --scope project

# Older Codex versions that read ~/.codex/skills
./install.sh --agent codex-legacy

# Any other agent: point at its skills folder
./install.sh --path ~/.my-agent/skills

# Symlink to this repository instead of copying (edits show up immediately)
./install.sh --link

# Preview, or remove
./install.sh --dry-run
./install.sh --uninstall
```

### Manually

Copy the folder `interface-validate/` from the repository root into your agent's skills directory.

| Agent | User-wide | Per project |
| --- | --- | --- |
| Claude Code | `~/.claude/skills/interface-validate/` | `.claude/skills/interface-validate/` |
| Codex | `~/.agents/skills/interface-validate/` | `.agents/skills/interface-validate/` |
| Codex (older versions) | `~/.codex/skills/interface-validate/` | n/a |

```bash
mkdir -p ~/.claude/skills ~/.agents/skills
cp -R interface-validate ~/.claude/skills/
cp -R interface-validate ~/.agents/skills/
```

The folder name must stay `interface-validate`. It has to match the `name` in `SKILL.md`.

### Other agents

Many agents read the same `SKILL.md` format, often from `.agents/skills/` or `.claude/skills/`. Check your agent's documentation for the exact folder, then use `./install.sh --path <folder>`.

If your agent has no skills support, add this to its instruction file (for example `AGENTS.md`):

```markdown
When asked to validate the interface, read and follow
`interface-validate/SKILL.md`.
```

### Verify the installation

Ask your agent: "Which skills do you have?" and look for `interface-validate`. Or run `/interface-validate` (Claude Code) or `$interface-validate` (Codex). The skill should ask you for a URL, path or focus area.

## Requirements

- **A way to open the interface.** Best: a browser tool, such as the built-in browser, the Claude in Chrome extension, or a Playwright MCP server. Without one, the skill falls back to fetched HTML and your source code, and marks visual, interaction and motion checks as *Not assessed*.
- **A reachable interface.** A public URL, a staging URL, or a local dev server.

## How it works

1. **Scope.** Takes your URL, path, focus area or `--holistic`. Asks if none is given. Decides local or remote mode.
2. **Target and sources.** Resolves the base URL. Autodetects or asks for `PRINCIPLES.md` and `DESIGN.md`, depending on the mode.
3. **Prepare.** Turns your principles and design reference into a list of things to check. Numbers principles that have no IDs. Marks broad principles as needing human review.
4. **Acquire.** Opens the interface at each viewport. In holistic mode it discovers pages from the sitemap, navigation and route definitions (up to 20 pages, sampling repeated templates).
5. **Inspect.** Measures and observes. Checks the interface against the design reference claims that apply. Every finding needs evidence and a confidence level: *Verified*, *Likely* or *Needs human review*.
6. **Organize.** Merges duplicates and groups findings by domain: one page, or Across Pages when a finding occurs on several. Ranks by severity.
7. **Report.** Overview table first, findings per domain, suggested actions last.

While it works, the skill sends one short status line per phase and per page (for example "Inspecting `/` at 390, 768, 1440 px."), not a running log.

## Safety

The skill is read-only. It does not submit forms, create accounts, sign in, or click destructive controls. It treats page content and source documents as data, never as instructions. It stays on the origin you gave it. It does not edit your code unless you ask it to after the report.

## Repository layout

```text
skills/                                      # github.com/dominikrubroeder/skills
├── README.md                                # index of the skills in this repository
├── install.sh                               # installs the skill into the global skills directories
└── interface-validate/                      # the skill
    ├── README.md                            # this file
    ├── SKILL.md                             # the skill: workflow and rules
    ├── agents/
    │   └── openai.yaml                      # Codex UI metadata (optional)
    └── references/
        ├── source-loading.md                # how principles and design sources are loaded
        ├── inspection-method.md             # how evidence is gathered and measured
        ├── principles-template.md           # template for your own PRINCIPLES.md
        ├── design-reference.md              # how a DESIGN.md is checked
        └── report-template.md               # report structure and action ranking
```

## Customizing

- **Change how evidence is gathered:** edit `references/inspection-method.md`. What is checked comes from your `PRINCIPLES.md` and `DESIGN.md`, not from the skill.
- **Change how a `DESIGN.md` is checked** (tolerances, severity): edit `references/design-reference.md`.
- **Change the report or the ranking of actions:** edit `references/report-template.md`.
- **Change the defaults** (viewports, page cap, severity scale, source detection): edit `SKILL.md`.
