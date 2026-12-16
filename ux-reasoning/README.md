# ux-reasoning

> Apply contextual UX reasoning and connect suggestions to relevant sources and study providers.

`ux-reasoning` is a supporting Agent Skill for Claude Code and Codex. Other UX skills can invoke it to get a consistent rationale grounded in the host skill's context, with links to relevant UX guidance and a proportionate research recommendation when evidence is missing.

## Use

Invoke from another UX skill when a suggestion needs a clear rationale, evidence link, or study method. It reads the invoking skill's context and returns reasoning in that skill's format; it does not start a separate audit or design deliverable.

## Sources

Nielsen Norman Group, Baymard Institute, Laws of UX, WCAG 2.2, and Psycards by Neuro Webdesign. See [`references/sources.md`](references/sources.md) for topic links and citation guidance.

Psycards are supplementary prompts. Use only content that is supplied or publicly available, and do not treat a card alone as proof of a universal behavior.

## Install

From the repository root:

```bash
./install.sh --skill ux-reasoning
```
