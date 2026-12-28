# Studied palettes

Each: **roles** (Background · Surface · Text · Secondary · Accent · extras), the source,
my notes, and best use. Values are approximations observed from Apple apps/products/web;
in app code map Background/Surface/Text to semantic colors and only hard-code the accent.

## A. Apple UI palettes (neutral + one accent)

| # | Name | Background | Surface | Text | Secondary | Accent | Source / notes |
|---|---|---|---|---|---|---|---|
| 1 | Classic Blue | #F2F2F7 | #FFFFFF | #000000 | #3C3C43 @60% | #007AFF | Settings/Mail. The default — trustworthy, invisible. Productivity, utilities. |
| 2 | Classic Blue Dark | #000000 | #1C1C1E | #FFFFFF | #EBEBF5 @60% | #0A84FF | Dark twin of #1. |
| 3 | Paper | #FFFFFF | #F7F7F7 | #1C1C1E | #8A8A8E | #E5B300 (Notes yellow, darkened for contrast) | Notes. Writing, journaling. |
| 4 | Instrument | #000000 | #333333 / #A5A5A5 | #FFFFFF | #A5A5A5 | #FF9F0A | Calculator. Tools, timers, single-purpose apps. Three tones encode three roles. |
| 5 | Studio Red | #FFFFFF | #F2F2F7 | #000000 | #8E8E93 | #FA2D48 (Music red) | Music. Media, creative, loud brands. |
| 6 | Spoken Purple | #FFFFFF | #F2F2F7 | #000000 | #8E8E93 | #9933FF-ish (Podcasts purple) | Audio, community, warm. |
| 7 | Care Pink | #F2F2F7 | #FFFFFF | #000000 | #8E8E93 | #FF2D55 | Health. Wellness. Pair category colors on headers only. |
| 8 | Quiet Violet | #F6F4FB | #FFFFFF | #1C1C1E | #8E8E93 | #7D5CF0-ish | Journal-like personal apps. |
| 9 | Signal Yellow on Black | #000000 | #1C1C1E | #FFFFFF | #8E8E93 | #FFD60A | Camera. Pro tools, capture, active state = yellow. |
| 10 | Home Warm | #1C1C1E→ wallpaper | glass | #FFFFFF | #EBEBF5 @60% | #FF9F0A (on), #FFD60A (lights) | Home. Smart-home, controls where "on" is warm. |

## B. Data palettes (semantic, for charts & categories)

| # | Name | Colors | Source / notes |
|---|---|---|---|
| 11 | Activity Rings | Move #FA114F · Exercise #92E82A · Stand #1EEAEF on #000 | Fitness. Three metrics, max separation, glow on black. Only on dark. |
| 12 | Health Categories | Activity #FF9500 · Heart #FF2D55 · Sleep #5AC8FA-teal · Mindfulness #64D2FF/mint · Nutrition #34C759 · Body #AF52DE | Health. Many categories, used only as small labels. |
| 13 | Sleep Stages (monochrome ramp) | Awake #FF7F6E · REM #3FC1FF · Core #2E7BF6 · Deep #3C2CA8 | Ordered data → one hue family + one outlier for "awake". |
| 14 | Finance | Gain #34C759 · Loss #FF3B30 · Neutral line #8E8E93 | Stocks. Nothing else gets color. |
| 15 | Screen Time | Social #0A84FF · Entertainment #5AC8FA · Productivity #FF9F0A · Other #8E8E93 | Category bars + matching dots in list. |
| 16 | Calendar set | Red, Orange, Yellow, Green, Blue, Purple, Brown (system) | User-picked category color; each used as 4 pt leading bar + light tinted fill (@15%). |
| 17 | Monochrome ramp (generic) | accent @100% / 70% / 45% / 25% | Any ordered series. Safest chart palette. |

## C. Product & marketing palettes (apple.com)

| # | Name | Background | Text | Secondary | Accent | Notes |
|---|---|---|---|---|---|---|
| 18 | apple.com Light | #FFFFFF / #F5F5F7 alt sections | #1D1D1F | #6E6E73 | #0071E3 (buttons), #0066CC (links) | Near-black text, never #000. Alternating white / #F5F5F7 sections. Onboarding, paywalls, landing pages. |
| 19 | apple.com Pro Dark | #000000 / #161617 | #F5F5F7 | #86868B | #2997FF | Pro pages. Premium, dramatic. |
| 20 | Titanium | #F5F5F0 | #1D1D1F | #6E6E73 | #8F8A81 (warm grey) | iPhone Pro titanium finishes. Luxury neutral, almost no color. |
| 21 | Desert / Sand | #F3EDE4 | #2B2420 | #7A6E64 | #C49A6C | Warm titanium tones. Lifestyle, reading. |
| 22 | Midnight | #1E2530 | #F5F5F7 | #8E97A6 | #5E8BD6 | MacBook Air Midnight. Calm night mode brand. |
| 23 | Starlight | #F0EBE3 | #1D1D1F | #77706A | #D4BFA3 | Soft warm-white brand. |
| 24 | Sky Blue | #EAF3FB | #1D1D1F | #6E7B88 | #6AA6D8 | MacBook Air sky blue. Friendly, airy. |
| 25 | iMac Pastels | bg #FFFFFF; pick ONE of: #F7B9C7 pink · #F5D86F yellow · #F2B48A orange · #B8A9E0 purple · #9FC6E7 blue · #A9D8B4 green | #1D1D1F | #6E6E73 | the pastel's deep twin (e.g. #D3456A for pink) | Pastel for surfaces, deep twin for text/buttons on it. Playful consumer apps. |
| 26 | Space Black | #0B0B0C | #E8E8ED | #86868B | #FFFFFF (inverted buttons) | Pro hardware. Monochrome luxury: accent is white. |
| 27 | Product (RED) | #FFFFFF | #1D1D1F | #6E6E73 | #E11C2A | Charity / bold call-to-action. |

## D. Atmospheric (background-led, white text)

| # | Name | Background | Text | Notes |
|---|---|---|---|---|
| 28 | Clear Day | gradient #4A90D9 → #8BC2F0 | #FFFFFF, secondary @70% | Weather. Cards = white @15–20% fill (or glass). |
| 29 | Night Sky | #0B1026 → #2B3A67 | #FFFFFF | Weather night. Calm, sleep, meditation apps. |
| 30 | Sunset | #F2795B → #8E5EA2 | #FFFFFF | Weather sunset. Use MeshGradient, slow drift. |
| 31 | Artwork-derived | dominant color of the image, darkened 40% | #FFFFFF | Music Now Playing. Any media detail. |
| 32 | Aurora (mesh) | #0F2027, #203A43, #2C5364 + one hue spot | #FFFFFF | Ambient hero backgrounds behind glass. |

## E. Combination rules I derived

1. **Pick 1 accent. Add a second only if it carries a different meaning** (e.g. Messages blue/green).
2. **Warm neutrals for lifestyle, cool neutrals for tools.** #F5F5F7 (cool) vs #F3EDE4 (warm).
3. **Pastel surface → deep twin for text** (25). Never white text on pastel.
4. **On black, saturate; on white, deepen.** Rings glow on black; on white Apple uses deeper versions.
5. **Neutral UI makes content colorful.** Photos/Music/Wallet have no palette at all — the content brings it.
6. **Category colors at 15% opacity fill + 100% for the text/bar** (Calendar) keeps many colors calm.
7. **Never two saturated colors touching** (except data rings designed for it). Separate with neutral.
8. **Near-black, not black, on marketing-style light pages** (#1D1D1F). Pure black is fine in system UI and media.
