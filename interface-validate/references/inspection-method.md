# Inspection method

This file explains **how to gather and measure evidence**. It does not define what is right or wrong. The principles and the design reference do that. Only measure what a principle or a design reference claim asks you to check, then compare the result with that source.

Never report a measurement as a finding when no principle or claim covers it. If you notice something useful, put it under **Observations**.

## Procedure

For each page and viewport:

1. **Load the page.** Wait for it to settle: network idle, fonts loaded, intro or entrance animations finished. If the content is missing, wait and look again before you conclude it is absent. Some sites show an intro first.
2. **Take a screenshot.** Use a full-page screenshot when the page is long.
3. **Read the structure.** Read the accessibility tree and the DOM outline: landmarks, headings, forms, links, buttons, images.
4. **Sample computed styles** for the elements the principles and claims talk about: text, interactive elements, containers.
5. **Walk the keyboard path** when a principle touches interaction or focus: press Tab through the page and note order and visibility of focus.
6. **Resize** to each viewport width and compare. Add other widths only if a source asks for them.
7. **Inspect states** where it is safe: hover, focus, active, disabled, loading, empty, error. Use dark mode and other appearances only when a source covers them.

## Measuring toolkit

Use the technique that fits the yardstick. The list is a toolkit, not a checklist.

| Topic | How to measure |
| --- | --- |
| Color and contrast | Resolve foreground and background to sRGB (for example by painting the computed color on a canvas), composite transparent layers, and compute the contrast ratio. Report the ratio next to the requirement from the source. |
| Color tokens | Read the CSS custom properties from the root element. Compare their resolved values with the documented ones. Allow 1 unit per channel for rounding. |
| Typography | Read computed `font-family`, `font-size`, `font-weight`, `line-height`, `letter-spacing`. Count the distinct values on the page. |
| Spacing and layout | Read bounding boxes and gaps between siblings. Compare to the documented scale or container width. |
| Shape and depth | Read computed `border-radius`, `box-shadow`, `background-image` (gradients), `backdrop-filter`. |
| Interactive targets | Measure bounding boxes of links, buttons, and inputs. Compare with the size the source requires. |
| Accessible names | Read the accessible name of each control. Compare it with the visible text. |
| Headings and landmarks | List the heading levels in order. List the landmarks. |
| Images | Read `alt`, `width` and `height` attributes, natural size against rendered size. |
| Motion | List running animations, durations, easing, and whether they loop. Check how the interface reacts to reduced motion if your tool can emulate it. |
| Responsiveness | Compare the layout at each width. Look for horizontal overflow, clipped or overlapping content. |
| Stability and speed | Read layout-shift and paint timings from the performance APIs. Note time until content appears. |
| Copy and voice | Read the visible text. Compare with the tone, casing, and vocabulary in the source. |
| Server output | Fetch the raw HTML (for example with `curl`). Compare it with the rendered page when a principle concerns robustness or content availability. |

## Evidence

- Record a selector, a measured value, a quote, a screenshot reference, or a source file and line for every finding.
- Prefer numbers over adjectives.
- Note the viewport and the appearance (light, dark) the evidence belongs to.
- When a measurement passes, remember it. It belongs in **What works well** and in the conformance counts.

## Limits

- If your tool cannot do something (for example emulate reduced motion, or measure paint timings), do not guess. List it under **Not assessed**.
- Sample, do not exhaust. For repeated components, measure a few instances and say that you sampled.
