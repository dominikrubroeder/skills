# ux-spec

> Turn a UX proposal and short implementation notes into a clear implementation specification in Figma.

`ux-spec` is an [Agent Skill](https://agentskills.io/specification) for Claude Code and Codex. It uses task scope, a Figma frame and prototype, brief implementation notes, and optionally a code repository to produce a build-ready specification in a Figma specification file.

## Install

From the repository root:

```bash
./install.sh --skill ux-spec
```

## Use

```text
/ux-spec
Task: [ticket or title, description, scope, and acceptance criteria]
UX proposal frame: [Figma link]
UX proposal prototype: [Figma link]
Specification file: [Figma link]
Implementation notes:
- [short instruction]
Repository (optional): [link]
```

The skill expands the short notes into implementation instructions, behaviors, and observable acceptance criteria. The proposal frame and prototype are design sources; the specification file is the handoff destination.
