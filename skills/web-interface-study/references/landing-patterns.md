# Landing-page anatomy + 30 section patterns

## The default page (works for 80% of products)

```
P2  Announcement pill      (optional; "New: X →")
P1  Hero                   headline 4–9 words · subhead 1 sentence · 2 CTAs · product visual
P3  Logo strip             "Trusted by" + 5–8 grey logos
P5  3 value pillars        icon/figure + title + one sentence each
P6  Feature blocks ×3–5    alternating text/visual, each one idea + "Learn more"
P8  Stats row              3–4 big numbers with small labels
P10 Testimonials           1 big quote or a wall
P11 Pricing teaser / FAQ   (optional)
P13 Closing CTA            restate promise + same 2 CTAs
P15 Footer                 4–7 columns + legal row
```
Dark sections (P12) break up long pages. Use them for one or two blocks, not alternating every block.

## Patterns

**P1 Hero (centered).** Headline 64–88 px, weight 600, tracking −0.03em, max 14ch per line. Subhead 20 px secondary, max 560 px. CTAs in a row (gap 12). A visual below, full container width, radius 12–16, with a subtle border. Seen at Linear, Vercel, Raycast, Stripe and Apple.

**P1b Hero (split).** Text left (5/12 columns), visual right (7/12). Better for B2B with a dense UI.

**P2 Announcement pill.** `[New] Feature name →`. A pill with a 1 px border, 13–14 px text, linked. Sits above the headline. (Linear, Vercel)

**P3 Logo marquee.** Monochrome logos at 40–60% opacity, height 24–32 px, infinite slow scroll (40–60 s loop), with a fade mask on the edges. (Stripe)

**P4 Gradient mesh hero.** An animated mesh gradient confined to the hero, or skewed behind it. The rest of the page is calm. (Stripe)

**P5 Value pillars.** Three columns: a small figure or icon, a 20 px title, and a 16 px secondary sentence. Optional "Fig 0.1" mono captions. (Linear)

**P6 Feature block.** A 2-column layout with an eyebrow (mono, uppercase, 12 px, accent), a 32–44 px title, a 2–3 line description, a "Learn more →" link, and a live-looking UI visual. Alternate sides on desktop and stack on mobile.

**P7 Tabbed showcase.** Tabs (segmented pill) switch the visual and copy. Cuts page length. (Raycast extensions, Stripe products)

**P8 Stats row.** 3–4 numbers at 48–64 px with tabular numerals, labels at 14 px secondary, and thin dividers between. (Stripe, Linear)

**P9 Changelog / momentum.** The 3–4 latest updates with dates. Proves the product is alive. (Linear)

**P10 Testimonial wall.** A masonry grid of cards (avatar, name, role, quote), or a single big quote at 28–36 px in serif. (Raycast, Linear)

**P11 Pricing.** 2–4 columns, with the recommended one highlighted (accent border plus a "Popular" badge). Monthly/yearly toggle. Feature list with checkmarks. Per-plan CTA. FAQ accordion below.

**P12 Dark band.** One full-width dark section with inverted tokens, used for the most "wow" feature. (Raycast, Stripe)

**P13 Closing CTA.** A restatement in 3–6 words ("Take the short way.") plus the same CTA pair, often over a visual.

**P14 Visible grid.** 1 px hairlines framing sections, with crosshair "+" marks at intersections. Engineering aesthetic. (Vercel)

**P15 Footer.** Logo + tagline, then 4–7 link columns (13–14 px), then newsletter, then a bottom row: © · legal · social icons · region/theme switcher.

**P16 Code as hero.** A short code snippet in a styled window (mono 14 px, syntax colors from the brand palette) next to the result. (Supabase, Resend)

**P17 Bento grid.** A 4–6 cell grid of mixed sizes (2×2, 2×1, 1×1) where each cell is one feature with a mini-visual. Radius 16–24, gap 12–16. (Apple event slides, Vercel, Linear)

**P18 Sticky scroll story.** Text steps scroll on the left while the visual on the right is sticky and changes per step.

**P19 Comparison table.** "Us vs them", or plans. A sticky header row, checkmarks, alternating row fills.

**P20 Sticky local nav.** A product sub-nav (name left, sections + CTA right) that sticks under the global nav. (Apple)

**P21 Search-first hero.** The hero *is* a search field. (Airbnb, Perplexity, Google)

**P22 Category strip.** A horizontally scrolling row of icon + label filters under the search. (Airbnb)

**P23 Media grid.** Cards with 4:3 or 1:1 images, radius 12, title + meta. Hover: slight image zoom (1.03). (Airbnb, Spotify)

**P24 Editorial lead.** One big story (image + serif headline), then a 3–4 column grid of smaller stories. (BBC, Medium)

**P25 Statement hero.** No visual, just one large serif sentence (40–64 px) about the mission. (Anthropic)

**P26 Pastel product cards.** Each product or topic gets one soft pastel background card. (OpenAI)

**P27 Neo-brutalist block.** 2 px black borders, a hard 4–6 px offset shadow, flat bright fill, and an uppercase grotesk. (Gumroad)

**P28 Duotone poster.** A bright color plus its dark partner, and huge type. (Spotify campaigns, Wise)

**P29 Community band.** Cards for Discord/Slack/X/YouTube with member counts. (Raycast)

**P30 Product-as-object.** A huge isolated product render on a neutral background, with a single headline above. (Apple, Nothing, Sonos)

## Mobile rules

- The hero headline drops to 36–44 px, and the CTAs go full-width and stack vertically (primary on top).
- Split layouts stack text first, then the visual.
- Logo marquee: keep it. Stats: 2×2 grid. Footer: accordion columns.
- Touch targets ≥ 44 px. The nav collapses to logo + menu button + one CTA.
