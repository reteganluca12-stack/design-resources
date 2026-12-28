"""Rebuilds the Stride example mark, app icon and favicon. usage: python3 build.py
Concept: an open progress ring (a day's activity) with the next step (the dot) already ahead in the gap."""
import math, pathlib, subprocess, sys
here = pathlib.Path(__file__).parent
SQ = subprocess.run([sys.executable, "-I", str(here / "../../tools/squircle.py"), "1024", "5"], capture_output=True, text=True).stdout.strip()
GAP_CENTER, GAP = -40, 90          # degrees (0 = right, clockwise); gap up-right reads as forward motion
f = lambda v: f"{v:.2f}".rstrip("0").rstrip(".")

def ring(r, w, cx=48, cy=48):
    a0, a1 = GAP_CENTER + GAP / 2, GAP_CENTER - GAP / 2 + 360
    pt = lambda a, R: (cx + R * math.cos(math.radians(a)), cy + R * math.sin(math.radians(a)))
    ro, ri = r + w / 2, r - w / 2
    p1, p2, p3, p4 = pt(a0, ro), pt(a1, ro), pt(a1, ri), pt(a0, ri)
    d = (f"M{f(p1[0])} {f(p1[1])}A{f(ro)} {f(ro)} 0 1 1 {f(p2[0])} {f(p2[1])}A{f(w/2)} {f(w/2)} 0 0 1 {f(p3[0])} {f(p3[1])}"
         f"A{f(ri)} {f(ri)} 0 1 0 {f(p4[0])} {f(p4[1])}A{f(w/2)} {f(w/2)} 0 0 1 {f(p1[0])} {f(p1[1])}Z")
    dx, dy = pt(GAP_CENTER, r)
    return f'<path d="{d}"/><circle cx="{f(dx)}" cy="{f(dy)}" r="{f(w/2)}"/>'

mark = ring(32, 14)
svg = lambda body, vb="0 0 96 96": f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{vb}">{body}</svg>\n'
(here / "mark.svg").write_text(svg(f'<g fill="#141413">{mark}</g>'))
(here / "mark-white.svg").write_text(svg(f'<g fill="#ffffff">{mark}</g>'))
(here / "favicon.svg").write_text(svg('<style>g{fill:#F2651B}@media (prefers-color-scheme:dark){g{fill:#FF8A3D}}</style>'
                                      f'<g>{ring(30, 18)}</g>'))
(here / "app-icon.svg").write_text(svg(
    '<defs><linearGradient id="bg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FF8A3D"/>'
    f'<stop offset="1" stop-color="#F2651B"/></linearGradient></defs><path fill="url(#bg)" d="{SQ}"/>'
    f'<g fill="#fff" transform="translate(205 196) scale(6.4)">{mark}</g>', "0 0 1024 1024"))
print("built mark.svg mark-white.svg favicon.svg app-icon.svg")
