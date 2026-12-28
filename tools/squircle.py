"""squircle.py — print an SVG path for an Apple-style continuous-corner squircle (superellipse).
usage: python3 squircle.py [size=1024] [n=5] [points=240]
n=4 rounder · n=5 close to the iOS app icon · n=6+ boxier. Pure stdlib."""
import math, sys
size = float(sys.argv[1]) if len(sys.argv) > 1 else 1024
n = float(sys.argv[2]) if len(sys.argv) > 2 else 5
k = int(sys.argv[3]) if len(sys.argv) > 3 else 240
h = size / 2
pts = []
for i in range(k):
    t = 2 * math.pi * i / k
    c, s = math.cos(t), math.sin(t)
    x = h + h * math.copysign(abs(c) ** (2 / n), c)
    y = h + h * math.copysign(abs(s) ** (2 / n), s)
    pts.append(f"{x:.1f} {y:.1f}")
print("M" + " L".join(pts) + "Z")
