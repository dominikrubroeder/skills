# ux-storytelling

> Write a UX proposal with narrative novelist charm while keeping its intent and reasoning clear.

`ux-storytelling` is an [Agent Skill](https://agentskills.io/specification) for Claude Code and Codex. It turns a grounded UX context and proposal into a human, story-led narrative without inventing user details, product decisions, or evidence.

## Install

From the repository root:

```bash
./skills/install.sh --skill ux-storytelling
```

## Use

```text
/ux-storytelling
Context: [user, situation, need, and constraints]
Proposal: [what should change and why]
Sources: [links that support the reasoning]
Audience or format: [optional]
```

The skill asks for missing UX context or proposal details when needed. It keeps rationale concise and links each rationale to a supplied or verified source.
