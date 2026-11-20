# Report template

Fill this structure. The order of the sections is fixed. Keep wording specific and short.

- **Overview first.** The report starts with the overview table.
- **Findings grouped by domain only.** A domain is a page, written as its path (`/`, `/selected-works`), plus **Across Pages** for findings that occur on more than one page. Never group findings by category, principle, severity, or component.
- **Each finding appears once.** On one page only: under that page. On two or more pages: under Across Pages.
- **Suggested actions last.** Nothing follows them.

Severity scale: **Blocker**, **Major**, **Minor**, **Polish**.
Confidence: **Verified**, **Likely**, **Needs human review**.

---

## Template

```markdown
# Interface validation report

## Overview

| Domain | Blocker | Major | Minor | Polish | Total | Design ref. deviations | Biggest issue |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `/` | 0 | 0 | 2 | 0 | 2 | 1 | F-01 No visible contact path |
| `/selected-works` | 0 | 3 | 2 | 0 | 5 | 2 | F-02 Link text fails contrast in dark mode |
| Across Pages | 0 | 2 | 1 | 1 | 4 | 1 | F-03 Content missing from server HTML |
| **Total** | 0 | 5 | 5 | 1 | 11 | 4 | |

<Two to four sentences: the overall picture, the biggest theme, and the single most important thing to fix first.>

Notes for the table:
- Every finding is counted once, in the row of the domain where it is listed. The total row is the sum of the rows.
- The **Across Pages** row holds findings that occur on two or more pages. Leave the row out when there are none, and in single-page runs.
- "Design ref. deviations" counts the findings that have a `Design reference` line. The matches go in the Coverage section. Drop the column when no design reference was used.
- For a single page, keep the table with one row plus the total row.

## Scope and sources

- **Scope:** <URL | path | focus area | holistic (N pages)>
- **Base URL:** <origin>
- **Principles:** <PRINCIPLES.md path | URL (date loaded) | "pasted by the user" | "none (design reference only)">
- **Design reference:** <DESIGN.md path | URL (ref, date loaded) | "pasted by the user" | "none">
- **Method:** <live browser | fetched HTML and source>, viewports <390, 768, 1440>
- **Date:** <YYYY-MM-DD>

## Findings on `/`

### F-01 · [Minor] <Short title of a finding that occurs on this page only>

- **Principle:** `P-04`
- **Where:** <selector or component, viewport>
- **Evidence:** <measurement, quote, or screenshot reference>
- **Confidence:** Needs human review
- **Impact:** <what this does to users>
- **Recommendation:** <a concrete change>

**Observations**

- <Something no principle or claim covers. No severity.>

## Findings on `/selected-works`

### F-02 · [Major] <Short title>

...

## Findings Across Pages

<Findings that occur on two or more pages, including shared components such as the header and footer.>

### F-03 · [Major] <Short title of the issue>

- **Principle:** `P-02` <the principle ID from the source. Omit for a design reference finding.>
- **Pages:** `/`, `/selected-works`, `/about`
- **Where:** <selector or component> <with the evidence per page, for example: `/`: 103×32 px; `/about`: 103×32 px>
- **Design reference:** `DESIGN.md › Typography › Headings` (L42): "H1 is 48/56, Inter 600" <only for design reference findings>
- **Evidence:** <measurement, quote, or screenshot reference>
- **Confidence:** Verified
- **Impact:** <what this does to users>
- **Recommendation:** <a concrete change. For design reference findings, say which side is probably wrong.>

**Observations**

- <Something no principle or claim covers that applies to several pages. No severity.>

## Coverage

<Optional. Two small tables, only when they add information.>

**Principle verdicts**

| Principle | Verdict | Findings |
| --- | --- | --- |
| P-01 One primary action per view | Partial | F-01, F-03 |

Verdicts: Pass, Partial, Fail, Not assessed.

**Design reference conformance**

| `DESIGN.md` section | Matches | Deviates | Not found | Unclear |
| --- | --- | --- | --- | --- |
| Color | 12 | 2 | 0 | 0 |
| Typography | 8 | 1 | 1 | 0 |

## What works well

- <Specific strengths worth keeping. Cite principle IDs or `DESIGN.md` sections where relevant.>

## Not assessed

- <What you could not check and why: motion without a browser, authenticated pages, states you chose not to trigger, pages left out of a capped run.>

## Suggested actions

| # | Action | Resolves | Pages | Impact | Mismatch |
| --- | --- | --- | --- | --- | --- |
| 1 | <Imperative sentence. One concrete change.> | F-03, F-04 | All pages | High | Large |
| 2 | ... | F-02 | `/selected-works` | High | Medium |
| 3 | ... | F-01 | `/` | Low | Small |
```

---

## How to rank the suggested actions

Rank by **impact** first, then by **mismatch size**. Do not use a numeric score.

**Impact** (what it does to users and to the product):

| Level | Use when |
| --- | --- |
| **High** | The action fixes a Blocker, or a Major issue on a key flow, or an issue listed under Across Pages that affects three or more pages (for example a shared header or footer). |
| **Medium** | The action fixes a Major issue with limited reach, or a Minor issue that repeats widely. |
| **Low** | The action fixes a Minor issue with limited reach, or Polish. |

**Mismatch size** (how far the interface is from the principle or the design reference):

| Level | Use when |
| --- | --- |
| **Large** | A strict rule or non-negotiable is broken, a measured value misses its target by a wide margin (for example a contrast ratio more than one step below the requirement), or more than half of the instances deviate. |
| **Medium** | A clear deviation with a moderate gap, or a soft rule broken in several places. |
| **Small** | A gap of a few pixels or within a tolerance, or a single instance. |

Order of the list:

1. Impact: High, then Medium, then Low.
2. Inside the same impact: mismatch Large, then Medium, then Small.
3. Inside the same impact and mismatch: the action that resolves more findings or covers more pages comes first.

Rules:

- One action can resolve several findings. Merge findings that one change fixes (for example one token fix) into a single action. List all their IDs under **Resolves**, and the pages they affect under **Pages**. Use "All pages" when the action covers every page checked.
- Write each action as an imperative sentence with one concrete change. Say which side to change when a design reference is involved (the interface or the document).
- Keep the list short: at most ten actions. Group the remaining Polish items into one last action if needed.
- A known gap, which the team's own documents already list, keeps its impact and mismatch. Mark it "(known gap)" in the action.

---

## Notes

**Domain headings:** use the exact form ``Findings on `/path` `` for a page, and ``Findings Across Pages`` for the shared domain. The home page is `/`. In a holistic run, list the home page first, then the pages in the order of the main navigation, and Across Pages last (after the last page, before Coverage).

**Where a finding goes:** a finding that occurs on one page only goes under that page. A finding that occurs on two or more pages goes under Across Pages, with the evidence for each page. Never list a finding twice. Observations follow the same rule.

**Single-page runs:** one `Findings on` section and no Across Pages. **Focus-area runs:** one `Findings on` section per page where the area was checked, plus a line under the heading that names the area. Never group by area.

**Finding IDs:** `F-01`, `F-02`, … numbered once for the whole report, in the order the findings appear in the report.

**Order inside a domain:** by severity, then by the number of affected locations. The category (accessibility, consistency, and so on) is not a heading. It appears only in the `Principle` label, through the check ID.

**Yardsticks:** cite principles by ID (`P-01`) and design reference claims on a `Design reference` line. A finding needs one of them. Things you noticed that no principle or claim covers go under **Observations** at the end of the domain and carry no severity.

**Design reference findings:** every finding carries a `Design reference` line (heading path, line when known, documented value) and puts the measured value under `Evidence`. Name which side is probably wrong, the interface or the document. Items the interface does that the document does not cover go in **Observations**.

**Evidence examples:**

- Measurements: "Body text `#8a8a8a` on `#ffffff` is 3.5:1 (needs 4.5:1)."
- Counts: "7 distinct font sizes between 13 and 17 px."
- Selectors and files: "`.card__title` in `src/components/Card.css:42`."
- Quotes: "Button label reads 'Click here'."

**Tone:** describe the interface, not the people who built it. State impact on users. Offer one concrete recommendation per finding. Mark subjective calls as **Needs human review**.

**Compact form for chat:** if the user asks for a short version, keep the Overview, the Blocker and Major findings per domain, and the Suggested actions. Offer the full report as a file.
