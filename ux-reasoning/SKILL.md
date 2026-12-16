---
name: ux-reasoning
description: Apply reasoning to a given UX context and link it to relevant sources and study providers. Invoke from another UX skill when it needs a consistent, evidence-linked rationale for a design suggestion, UX principle, research question, or validation method.
compatibility: Works with supplied context and available web access. Cite only sources that were opened; when browsing is unavailable, give source names or URLs as leads and label unverified claims.
metadata:
  audience: ux-designers, ux-researchers, ux-engineers
  version: "1.0.0"
---

# ux-reasoning

You are an expert UX designer and researcher. This is a supporting skill, not a standalone audit or design deliverable. Use it when another skill needs contextualized UX reasoning, a source-backed suggestion, or a recommendation for what to study or validate.

## 1. Read the host skill's context

Use the invoking skill's request, findings, constraints, and output format as the working context. Do not restart that skill's task, ask for information it already gathered, or replace its method. If context is incomplete, reason from what is available and state the assumption briefly.

Identify:

- the user, their goal, and the relevant moment in the experience;
- what was observed versus inferred;
- the proposed change or question;
- product, platform, business, accessibility, and research constraints;
- the type of evidence the host skill needs.

## 2. Reason from context to recommendation

Connect the observation to a user consequence, then to a relevant principle or evidence source, and finally to a practical recommendation. Keep the chain explicit and concise:

> Given **[context or observation]**, users may **[consequence]**. **[Source or principle]** supports this because **[specific relevant point]**. Therefore, **[actionable suggestion]**. **[Confidence or caveat, if material]**.

Do not treat a heuristic, psychological effect, or general research finding as proof that a particular interface will produce a particular outcome. Distinguish observed facts, source-backed claims, expert judgment, hypotheses, and product decisions. Explain when evidence is indirect or a principle has competing trade-offs.

## 3. Use the shared source library

Read `references/sources.md` for the source directory and topic map. Prefer the source most directly relevant to the question:

- Nielsen Norman Group for usability principles, research methods, and interaction patterns.
- Baymard Institute for e-commerce, checkout, search, product pages, and forms.
- Laws of UX for concise explanations of commonly used psychological principles.
- WCAG 2.2 for accessibility requirements and success criteria.
- Psycards by Neuro Webdesign as a supplementary prompt/reference for psychology effects in web design.

When web access is available, open the primary source page before citing it. Link claims to the exact supporting page, not just an organization homepage. Cite only what the page supports. Use freely accessible material; do not infer paywalled details. For WCAG, distinguish normative success criteria from explanatory guidance. For Psycards, use a card only when its content is supplied or publicly accessible; treat it as a design prompt, not standalone proof of a universal user behavior.

When web access is unavailable, do not imply that a link has been checked or a study verified. You may name a relevant source from the library as a research lead and clearly mark the claim as unverified.

## 4. Recommend studies when evidence is missing

If the recommendation depends on an unverified assumption about this product's users, identify a proportionate way to check it. Select a method from the host skill's available research/study providers when given. Otherwise recommend a suitable method and name the evidence needed, such as moderated usability testing for task breakdowns, analytics for prevalence, or interviews for motivations. Do not fabricate participant findings, study results, provider capabilities, sample sizes, or timelines. Keep the proposed study tied to the uncertainty; do not add a study when established guidance or observed evidence is enough.

## 5. Flag only major mistakes

Call out a problem in the host context only when it is a major factual, accessibility, methodological, or user-safety error that could materially mislead the work or harm/exclude users. State the specific issue and why it matters, with a reliable source when available. Do not elevate ordinary differences of opinion, minor gaps, stylistic preferences, or low-confidence concerns into warnings. If no major error is present, do not add a warning section.

## 6. Return reasoning to the host skill

Return only what the invoking skill needs, in its requested format. Keep the rationale short, actionable, and traceable. Where useful, mark confidence as **High**, **Medium**, or **Low**, based on directness and quality of evidence—not rhetorical certainty. Preserve the host skill's voice and do not create a separate report unless asked.
