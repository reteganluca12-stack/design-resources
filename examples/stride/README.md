# Worked example: "Stride" (a step-tracking app)

This is the `logo-design` process run for real, including the mistakes the render tests caught.
Rebuild everything with `python3 build.py`, then render with `../../tools/render.swift`.

**Brief:** Stride, a step tracker. Encouraging, simple, energetic, not clinical. It lives as an
iOS app icon, a favicon and a widget.

## Concepts (`concepts.png`)

| | Idea | Verdict |
|---|---|---|
| A | rising steps (3 bars) | ✗ reads as a cellular-signal icon |
| B | progress ring + forward chevron | ✗ reads as a generic "next" button |
| C | an S drawn as one stride line | ~ distinctive, but it's just a letter |
| D | 3-fold rotational motion | ✗ reads as a fan or propeller, unrelated |
| **E** | **open progress ring + the next step (dot) in the gap** | ✓ meaning (daily progress) + form (motion), simple |

## Iterations of E

1. The dot was nudged forward and **touched the arc's end** (a tangent). At 16 px they merged. → I widened
   the gap to 90° and centered the dot in it.
2. The gap at the top made it **read as a power button**. → I rotated the gap to −40° (upper right),
   so the dot reads as moving ahead.
3. The first squircle path was **too blobby**. → I replaced it with a true superellipse (n=5) from
   `tools/squircle.py`.
4. The favicon got a heavier stroke (18 vs 14) so the dot survives at 16 px.

## Files

- `mark.svg`, `mark-white.svg`: the symbol on the 96 grid. One stroke weight (14); the dot = stroke weight.
- `app-icon.svg` / `app-icon.png`: orange (#FF8A3D→#F2651B, warm "activity") squircle, white mark at 62% width, optically nudged.
- `favicon.svg`: heavier variant with a dark-mode color swap.
- `icons.svg` / `icons.png`: a 6-icon UI set on the 24 grid (1.5 stroke, round caps and joins, keyline circle Ø18–20). The footprints are the weakest: they read lighter than the others and would need a bolder silhouette.
- `sizes.png`, `icon-sheet.png`, `favicon-sizes.png`: contact sheets at real sizes.

## Wordmark (left as a step)

No OFL font was installed on the machine, and SF Pro can't be used in logos (license). To finish:
install **Figtree** or **Manrope** (free, Google Fonts), then:
```bash
swift ../../tools/wordmark.swift "stride" "Figtree-Bold" 200 -25 "#141413" > wordmark.svg
```
Lock up horizontally: the symbol, then a gap of 0.4× symbol width, then the wordmark with its x-height centered on the ring.

## Scores (1–5)

Simplicity 5 · Distinctiveness 3 · Relevance 4 · Scalability 4 · Versatility 5 → **21/25**.
The open ring is a common fitness motif, so distinctiveness is the weak point. The dot placement is what owns it.
