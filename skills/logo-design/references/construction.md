# SVG construction recipes

All on `viewBox="0 0 96 96"` unless noted. Fill-only. Colors are placeholders.

## 1. Primitive marks

```svg
<!-- Circle (optically +4% vs a 80-unit square) -->
<circle cx="48" cy="47" r="41.6"/>
<!-- Triangle with optical overshoot: points extend past the 8-unit margin -->
<path d="M48 6 L91 84 H5 Z"/>
<!-- Rounded square -->
<rect x="8" y="8" width="80" height="80" rx="22"/>
```

## 2. Squircle (superellipse) — Apple-style continuous corners

Don't hand-write it with 4 cubic curves (that gives a blob, not Apple's shape). Generate a true
superellipse:
```bash
python3 ${CLAUDE_PLUGIN_ROOT}/tools/squircle.py 1024 5     # size, exponent n (4 rounder, 5 ≈ iOS, 6 boxier)
```
It prints a path `d` for a size×size box. Use it as the icon background, or as a container shape.
For UI cards, a plain `rx` is fine, since the difference only shows at large sizes.

## 3. Cut (negative space) without masks

Draw the shape, then draw the cut in the **background color** to prototype. For the final file,
rebuild as one path using `fill-rule="evenodd"` (an inner subpath becomes a hole):
```svg
<!-- Ring = circle with a circular hole -->
<path fill-rule="evenodd" d="M48 8a40 40 0 1 1 0 80a40 40 0 1 1 0-80Z M48 28a20 20 0 1 0 0 40a20 20 0 1 0 0-40Z"/>
```
Note: arcs written as two half-circles (`a r r 0 1 1 0 2r` twice) are the robust way to write
circles in a path.

## 4. Stroke-built forms → fills

Prototype with strokes (fast to iterate):
```svg
<path d="M20 70 L48 26 L76 70" fill="none" stroke="#111" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/>
```
For the final file, convert to an outline. Either compute offset polygons, or keep strokes only if
the user's toolchain accepts them (Figma, Illustrator: "Outline stroke"). If you can't outline,
state it clearly and deliver the stroke version + the PNGs.

## 5. Rotational symmetry (OpenAI / Polestar / Slack style)

Design one petal, then repeat it with `<use>`:
```svg
<defs><path id="p" d="M48 48 C48 30 56 14 70 10 C66 26 60 40 48 48Z"/></defs>
<g fill="#111">
  <use href="#p"/><use href="#p" transform="rotate(90 48 48)"/>
  <use href="#p" transform="rotate(180 48 48)"/><use href="#p" transform="rotate(270 48 48)"/>
</g>
```
3-fold = 120°, 4-fold = 90°, 6-fold = 60°. For delivery, flatten the `<use>`s (expand them to paths)
if the target doesn't support `<use>`.

## 6. Continuous line (Airbnb / Meta style)

One open path with a constant stroke and round caps/joins, and no line crossing itself more than once.
Build it from arcs and straight segments that meet tangentially:
```svg
<path d="M28 74 C28 50 48 22 48 22 C48 22 68 50 68 74 C68 86 56 90 48 78 C40 90 28 86 28 74Z"
      fill="none" stroke="#FF385C" stroke-width="9" stroke-linejoin="round"/>
```

## 7. Stripes / cuts (IBM style)

Repeat horizontal background-colored bars over the mark, with bar height = gap height.
In the final file, use evenodd subpaths, or build the mark from the bars themselves.
```svg
<g fill="#fff"><rect x="0" y="20" width="96" height="4"/><rect x="0" y="32" width="96" height="4"/></g>
```

## 8. Letter + symbol merge

1. Outline the letter with `wordmark.swift` (for example "a" in a geometric font at size 96).
2. Find the counter (the hole) in the path. It's the inner subpath.
3. Replace or alter it (for example swap the round counter for a leaf, a dot or an arrow), or extend a
   stroke into the symbol.
4. Re-render and compare against the original letter at 32 px.

## 9. Pixel / grid marks

Use an 8×8 or 12×12 grid of squares (cell = 12 units in the 96 viewBox) and draw with `<rect>`s. Then merge
neighbouring cells into larger rects (fewer elements). Readable at 16 px if the grid is ≤ 8×8.

## 10. Lockup template

```svg
<svg viewBox="0 0 420 96" xmlns="http://www.w3.org/2000/svg">
  <g><!-- symbol at 0..96 --></g>
  <g transform="translate(132 26) scale(0.22)"><!-- wordmark paths, cap height ≈ 52 units --></g>
</svg>
```
Gap symbol→wordmark ≈ 0.4 × symbol width. Align the wordmark's x-height center or cap center to the
symbol's *optical* center, not its bounding box.

## 11. App icon from the mark

```svg
<svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
  <path fill="#2F5BFF" d="…paste output of: python3 ${CLAUDE_PLUGIN_ROOT}/tools/squircle.py 1024 5…"/>
  <g transform="translate(212 200) scale(6.25)" fill="#fff"><!-- 96-grid mark → 600px, nudged up 12px --></g>
</svg>
```
The mark fills about 55–62% of the icon width. For iOS 26+ with Icon Composer, export the mark as the
foreground layer SVG and the background color separately. The system adds the glass.
