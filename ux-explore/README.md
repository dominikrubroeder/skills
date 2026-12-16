# ux-explore

> Explore UX directions in Figma, compare their trade-offs, and refine a chosen direction through three rounds.

`ux-explore` is an [Agent Skill](https://agentskills.io/specification) for Claude Code and Codex. It turns a webpage, screenshots, Figma frame, or clear product description into 3–5 visual alternatives for discussion, using `ux-reasoning` to ground the rationale and recommendation.

## Install

From the repository root:

```bash
./install.sh --skill ux-explore
```

## Use

```text
/ux-explore https://example.com/product
/ux-explore Explore onboarding for first-time workspace admins. Reference: [Figma link]
```

Provide a Figma file link for the visual exploration. The skill compares the directions, recommends one, then asks what to refine after each of three rounds.
