---
name: logo-design
description: Design original logos from scratch as clean SVG: a brief, concept generation, choosing a mark type (symbol, wordmark, lettermark, combination, mascot), geometric construction on a grid, optical corrections, outlining a wordmark from a real font, rendering and self-critique at 16 px to 1024 px, lockups, colors, and the deliverable kit (SVG, PNG, favicon, app icon, brand sheet). Ships two zero-dependency Swift tools: one outlines text in any installed font, one renders SVG to PNG. Use whenever the user asks for a logo, brand mark, wordmark, monogram, emblem, favicon or logo refresh. Part of the design-resources mind map.
---

# Logo Design

You design the mark yourself, in SVG, and **look at every version**. Never hand over a logo you
haven't rendered and looked at.

Tools (macOS, no installs needed):
```bash
# Text → outlined SVG paths, in any installed font. Tracking is in 1/1000 em.
swift ${CLAUDE_PLUGIN_ROOT}/tools/wordmark.swift "brand" "Inter Display SemiBold" 200 -30 "#141413" > wordmark.svg
swift ${CLAUDE_PLUGIN_ROOT}/tools/wordmark.swift --list inter          # find exact font names
# SVG → PNG to look at it (then Read the PNG). Several sizes → a contact sheet on light and dark.
swift ${CLAUDE_PLUGIN_ROOT}/tools/render.swift mark.svg mark.png 1024
swift ${CLAUDE_PLUGIN_ROOT}/tools/render.swift mark.svg sheet.png 16 32 64 128 256
```
**Font licenses matter for logos.** Apple's SF Pro / SF Rounded / New York may only be used to
design UI for Apple platforms, not in logos. macOS system fonts (Helvetica, Avenir…) are
licensed for use on the machine and are risky in a brand mark. Use an OFL font (Inter, Geist,
Figtree, Manrope, Fraunces, Instrument Serif… see `brand-identity-study/references/font-map.md`)
that the user has installed, or one with a commercial license they own. If none is installed,
tell the user which one to install and why. Don't silently fall back to a system font.

The renderer uses macOS's own SVG engine. It handles paths, basic shapes, groups, transforms,
`<use>` and solid fills well. Avoid filters, masks and text in the final file anyway, since they
break in many places a logo travels. To use a Google Font in a wordmark, the user must install it
first (or use a font already on the system).

## Step 1: Brief (ask for or infer these, in 5 lines)

1. Name, plus what the product does in one sentence.
2. Three adjectives + one "not" (for example "calm, precise, warm — not corporate").
3. Audience and category, plus 2–3 competitors (so the mark doesn't look like theirs).
4. Where it lives: app icon? favicon? merch? (This decides how much detail is allowed.)
5. Constraints: existing colors or fonts, symbol vs wordmark preference.

Then map it to a personality row in `brand-identity-study` and pick 2 reference brands.

## Step 2: Concepts (go wide before you go deep)

Write a **concept list of 8–12 ideas** across three sources, one line each:

- **Name:** the initial, a letter combination, the word's shape, a double meaning in the name.
- **Meaning:** what the product does, as a metaphor (speed → arrow/motion lines, time → arc/clock,
  growth → stacked/rising, connection → loop/continuous line, safety → shield/enclosure).
- **Form:** a primitive (circle, square, triangle), a negative-space trick, rotational symmetry,
  a pixel/grid, a continuous line, stripes/cuts.

The best marks combine **two** of these, like the Bélo (A + pin + heart) or Amazon (a→z + a smile).
Reject anything that needs explaining, or anything that looks like an existing famous mark.

Draw the **best 4–6 as quick SVG thumbnails** on one 1200×300 sheet, render it, and look:
which ones read in under a second? Keep 2–3.

## Step 3: Choose the mark type

| Type | Use when | Watch out |
|---|---|---|
| Wordmark | short, distinctive name (≤ 8 letters) | needs one custom detail or it's "just a font" |
| Lettermark / monogram | long name, or an app icon needed | 1–2 letters, built, not typed |
| Symbol + wordmark (combination) | most startups and apps | design both to share stroke weight and corners |
| Abstract symbol | big ambitions, many products | needs heavy use before people learn it |
| Mascot | consumer, kids, community, humor | build it from primitives so it scales |
| Emblem | heritage, food, local, sports | weak at small sizes; make a simplified symbol too |

## Step 4: Construct it on a grid (this is where marks become professional)

Read `references/construction.md` for the SVG recipes. The rules:

- **Work on a 96×96 (or 24-unit) grid** with `viewBox="0 0 96 96"`. Every coordinate should be a
  round number or a clear fraction. Ugly decimals are a smell.
- **Build from primitives**: circles, rounded rects, straight segments. Combine them by
  overlapping (union) or by cutting with the background color, then rebuild as one clean `<path>`
  for the final file.
- **One stroke weight, one corner radius family.** If the symbol uses 8-unit strokes, the wordmark's
  stems should match visually.
- **Optical corrections:**
  - Circles and points overshoot. A circle looks smaller than a square of the same height, so make it
    about 3–6% larger, and let triangles' points overshoot about 8–10%.
  - Horizontal strokes look heavier than vertical ones, so make horizontals about 5–10% thinner.
  - The visual center sits above the geometric center. Nudge the mark up about 2–4%.
  - Where curves meet straight lines, use a smooth (G2-like) transition, not a hard tangent.
    Prefer superellipse/squircle corners over plain `rx` on large shapes (formula in construction.md).
  - Avoid tangents (shapes that barely touch). Either overlap clearly or leave a clear gap of at
    least the stroke width.
- **Counter-space:** interior gaps must be at least the stroke width, or they fill in at 16 px.

## Step 5: The wordmark

1. Pick the class from `brand-identity-study/references/font-map.md` to match the adjectives.
2. Outline it with `wordmark.swift`, trying 3 weights and 3 trackings (big type wants −20 to −40).
3. **Customize at least one thing:** cut a terminal, join two letters (ligature), replace a counter
   or dot with the symbol, cut the crossbar of a "t", round or square the dot of the "i", or
   adjust the "a" or "g".
   Do it by editing the path, or by overlaying shapes in the background color and then flattening.
4. **Kern by eye:** render large, and equalize the *areas* between letters, not the distances.
   Tight pairs to fix are usually: "rv", "ry", "Te", "To", "LT", "AV", "f" + anything.
5. Lowercase reads friendly, Title Case reads established, UPPERCASE reads strong/luxury (add +5–10% tracking).

## Step 6: Color

- Design in **black first**. If it isn't good in one flat color, color won't save it.
- Then one brand color (see `color-combinations`). The mark must work in: full color, black,
  white on dark, and one-color on brand color.
- Gradients only in the app-icon version, never the master logo.

## Step 7: Test (render every one and look at it)

| Test | How | Pass when |
|---|---|---|
| Small size | `render.swift … 16 32 64` | recognisable at 16 px, no filled-in gaps |
| Squint / blur | look at the 32 px render | the silhouette is still distinctive |
| Mono / reversed | swap fill to #fff on a dark rect | still works |
| App icon | place in a 1024 squircle with ~20% padding | balanced, centered optically |
| Uniqueness | compare against the 2–3 competitors | doesn't resemble them or a famous mark |
| Memory | describe it in 5 words | "a circle cut by a rising line" |

Score each concept 1–5 on: simplicity, distinctiveness, relevance, scalability, versatility.
Show the user the top 2–3 with the scores, side by side on one rendered sheet.

## Step 8: Deliverables

```
brand/
  logo-symbol.svg   logo-wordmark.svg   logo-horizontal.svg   logo-stacked.svg
  logo-*-white.svg  logo-*-black.svg
  png/  (512, 1024, 2048 of each)
  favicon.svg + favicon-32.png + apple-touch-icon-180.png
  app-icon-1024.png (for Xcode / Icon Composer layers: foreground SVG + background color)
  brand-sheet.html  (logo, clear space = height of the symbol's main stroke ×2, min size, colors with hex, type, do/don't)
```
- Final SVGs: only `<path>`/`<circle>`/`<rect>`, no `<text>`, no strokes (convert strokes to fills),
  rounded to ≤ 2 decimals, `viewBox` tight to the shape.
- Lockups: horizontal (symbol left, wordmark right, gap = 0.5–0.75 × symbol width, wordmark cap
  height ≈ 50–60% of symbol height) and stacked (symbol on top, centered).

## Never

- Copy, trace or closely imitate an existing logo, even with a different name.
- Use clip art, emoji or stock icons as the mark.
- Ship a mark with more than 3 colors, thin hairlines, or text smaller than the mark itself.
- Ship without rendering it at 16 px and 1024 px and looking at both.
