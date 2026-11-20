# Interface principles

Copy this file to your project as `PRINCIPLES.md` (in the project root, in `docs/`, or in `.interface-validate/`) and replace the examples with your own. `interface-validate` finds it automatically when you run it in that directory. You can also pass it with `--principles <file or url>`, paste its content into the chat, or host it at a public URL.

Keep it short. Ten sharp principles beat forty vague ones. Every principle needs an ID so findings can cite it.

## Values

The beliefs behind the principles. Three to five lines. The skill uses these to judge cases that no principle covers.

- Calm over loud. The interface should never compete with the content.
- Clarity over cleverness. A new visitor understands every control without a hint.
- Respect the visitor's time, attention, and data.

## Principles

Format: `ID`, a short title, a statement that can be checked, why it matters, how to check it, and the severity if violated.

### P-01 One primary action per view

- **Statement:** Each view has exactly one visually dominant action.
- **Why:** Competing calls to action slow decisions.
- **Check:** Count filled or high-contrast buttons in the first viewport.
- **Severity if violated:** Major

### P-02 Spacing uses the 8-point scale

- **Statement:** All spacing between elements is a multiple of 8 px (4 px for tight inner spacing).
- **Why:** A shared rhythm makes layouts feel ordered.
- **Check:** Sample margins and paddings. Flag values off the scale.
- **Severity if violated:** Minor

### P-03 Motion is functional

- **Statement:** Animation explains a change or gives feedback. It lasts 100 to 300 ms and respects reduced motion.
- **Why:** Decorative motion adds noise and can harm some users.
- **Check:** Review transitions and keyframes. Emulate `prefers-reduced-motion`.
- **Severity if violated:** Major when reduced motion is ignored. Minor otherwise.

## Standards

External or internal standards the interface must meet. Name the version.

- WCAG 2.2 level AA
- Design tokens: `tokens/design-tokens.json` is the source of truth for color, spacing, type, and radius
- Component library: `@acme/ui` (do not restyle library components locally)
- Browser support: last two versions of evergreen browsers, iOS Safari 16 and later

## Non-negotiables

Violations of these are always **Blocker**, whatever the scope.

- No keyboard traps: focus can always move out of every component.
- No content is hidden behind hover only.
- No tracking runs before consent.

## Vocabulary

Terms that must be used consistently. Flag deviations from this table.

| Use | Do not use |
| --- | --- |
| Project | Work, Case |
| Get in touch | Contact us, Reach out |

## Out of scope

Things the skill should not report on.

- The legacy `/archive` section, which is scheduled for removal.
- Third-party embeds (maps, video players).

## Notes for the reviewer

Optional context: brand tone, known trade-offs, accepted exceptions, and who decides disputed cases.
