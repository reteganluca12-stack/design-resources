# Website dissections

**Fonts** = `@font-face` / `font-family` names found in the live CSS (2026-10-28).
**Colors** = the most frequent hex values in that CSS (a palette hint, not an official spec).
Each site then gets my notes on **Feel**, **Structure** and **Steal**. Section patterns
(P-numbers) refer to `landing-patterns.md`.

---

## 1. Apple-product archetype

### apple.com
- **Fonts:** SF Pro (Display/Text, per-locale variants). Its own icon fonts ("Apple Icons").
- **Colors:** #0071e3 / #0076df / #006edb (buttons and links), #1d1d1f-ish text (#272729, #18181a), #f5f5f7 / #ededf2 alternating sections.
- **Feel:** a museum. One product, one claim, a lot of air.
- **Structure:** a thin global nav (44 px, blurred), then stacked "tiles": each one is a full-width section with a 56–80 px headline, a one-line subhead, two links ("Learn more", "Buy"), and a huge product image. Product pages add sticky local navs with sub-pages, scroll-driven video, and comparison grids.
- **Steal:** P1 (hero tile), P12 (alternating white/#f5f5f7 tiles), P20 (sticky local nav). Text links styled as pills: a primary filled one and a secondary outline one.

### nothing.tech
- **Fonts:** Ndot (dot matrix, custom), NType82 (Headline/Regular), Geist / Geist Mono.
- **Colors:** #f4f4f4, #b1b3b3 grey, #27d4e0 cyan accent, black.
- **Feel:** industrial and transparent. The dot-matrix font *is* the brand.
- **Steal:** a signature display font used sparingly for headings, with a neutral grotesk for everything else.

### bang-olufsen.com
- **Fonts:** BeoSupreme, BeoLogue (custom), Fastpen (script accent).
- **Colors:** #191817 warm black, #fafafa, #fcfaee cream, #bf2839 red.
- **Feel:** luxury: warm black and cream, big lifestyle photography.
- **Steal:** a warm black (#191817) instead of #000 for premium dark sections.

### sonos.com
- **Fonts:** Aktiv Grotesk. **Colors:** pure black/white, greys #2e2e2e, #e0e0e0.
- **Feel:** a monochrome product catalogue. Color only comes from the photos.
- **Steal:** a strictly black-and-white UI, so product photos carry the color.

### dji.com / polestar.com
- **Fonts:** Open Sans + custom "Dji" / Polestar Unica (custom). **Colors:** DJI #303233 with #1890ff accent. Polestar is near-monochrome.
- **Steal (Polestar):** a Scandinavian minimum, with one custom grotesk, no accent color, and huge imagery.

---

## 2. Dev-tool dark archetype

### linear.app
- **Fonts:** Inter Variable / Inter Display (loaded in JS). **Colors:** #08090a-ish canvas, #3b3d45 borders, white text, and a purple/indigo glow.
- **Structure (read live):** an announcement pill, then an 8-word headline and 11-word subhead, then product screenshots; three value pillars captioned "Fig 0.1–0.3"; five alternating feature blocks (text + stylized UI); a changelog preview; quotes plus a "40,000+ teams" stat; a closing CTA with four buttons; a 6-column footer.
- **Feel:** precision. Gradient text that fades from white to grey, hairline 1 px borders at about 8% white.
- **Steal:** P2 (announcement pill), P5 (Fig-numbered pillars), P9 (changelog as proof of momentum). Use about 8% white borders on dark surfaces instead of shadows.

### vercel.com
- **Fonts:** **Geist** + Geist Mono (Vercel's own open-source family, free to use), GeistPixel (pixel display).
- **Colors:** #000 / #fff, #eaeaea, #1f1f1f, #4b4c57, accents only in illustrations (#de2670).
- **Feel:** Swiss and engineered. Grid lines are visible and part of the design.
- **Steal:** P14 (visible grid lines / crosshair corners), monochrome with color only in diagrams. Geist is a free, excellent default.

### raycast.com
- **Fonts:** Inter + **Instrument Serif** (display accents) + VT323 (pixel). **Colors:** #ff6363 brand red, #111214 / #0c0d0f canvas, #56c2ff.
- **Structure (read live):** a 4-word headline over an illustrated keyboard, an extension grid with category tabs, an AI section with a chat mock, a testimonial wall, an automation trio, a feature-tile gallery, community cards, a developer section, then a closing CTA ("Take the short way") with a 3D cube.
- **Steal:** P10 (testimonial wall), P7 (tabbed grid). Mix a sans for UI with a serif italic for one or two emphasised words.

### supabase.com
- **Fonts:** Inter, Source Code Pro, Manrope. **Colors:** #1c1c1c canvas, #ededed text, pastel accents #bda4ff / #ffcda1, brand green.
- **Steal:** the "code as hero" pattern (P16): show the 6 lines of code it takes.

### resend.com
- **Fonts:** **Domaine** (serif display), ABC Favorit (grotesk), Commit Mono. **Colors:** black, #62ffb3 mint glow, #70b8ff.
- **Feel:** "developer tool with taste". It uses a serif headline on a dark tool site, and that's unusual.
- **Steal:** a serif display headline combined with mono code. That contrast says "craft".

### cursor.com
- **Fonts:** **EB Garamond** (free) + Lato, CursorIcons. **Colors:** #26251e / #14120b warm darks, #edecec, #cf2d56, #1f8a65.
- **Feel:** a literary AI tool. Warm and bookish.
- **Steal:** warm near-blacks (#14120b) give dark mode a premium feel.

### x.ai / arc.net
- **x.ai fonts:** custom xVf + GeistMono. Cold greys from Tailwind (#111827, #6b7280).
- **arc.net fonts:** Marlin Soft SQ (rounded display), ABC Favorit Mono, Space Mono, Inter. **Colors:** #0b0b0b, #d2d2d2.
- **Steal (Arc):** a soft rounded display face makes a technical product feel friendly.

---

## 3. Fintech clean archetype

### stripe.com
- **Fonts:** **sohne-var** (Söhne by Klim, variable) + Source Code Pro. **Colors:** #635bff blurple, #533afd, #f8fafd canvas, gradient wave hues (#ffd601, #ee30fb, #ff6118).
- **Structure (read live):** a 7-word headline and a ~20-word subhead over an animated gradient wave; Get started + Google sign-up CTAs; an infinite logo marquee; a product card grid with live mini-visuals; a 4-stat row; enterprise/startup/platform segments; a developer section; a news carousel; the closing CTA; a giant footer.
- **Feel:** the gold standard of "serious but beautiful".
- **Steal:** P3 (logo marquee), P6 (product cards with live mini-UIs), P8 (stats row), P4 (gradient mesh hero confined to one area while the rest stays white).

### mercury.com
- **Fonts:** Arcadia (custom sans), **Tiempos Headline** (serif), IBM Plex Mono. **Colors:** #fbfcfd, #535461, #70707d, #f5f4fd lavender tint.
- **Feel:** a calm, private-bank feel. Very light, low contrast, a serif for gravitas.
- **Steal:** a serif headline plus a light lavender-grey canvas for "premium trust".

### ramp.com / brex.com
- **Ramp:** Lausanne + IBM Plex. #f4f2f0 warm canvas, #18a957 green, #5683d2.
- **Brex:** Inter (Display) + Space Mono. #15191e, orange #ff5900 accent.
- **Steal:** a mono font for numbers and labels makes them read as accounting precision.

### wise.com
- **Fonts:** **Wise Sans** (very heavy custom display) + Inter. **Colors:** #9fe870 bright green, #163300 forest, #ffd11a.
- **Feel:** loud, confident, and mass-market.
- **Steal:** a pair of a bright brand color with its own very dark shade (#9fe870 + #163300). Text sits on the bright color in the dark shade, never in white.

### revolut.com / monzo.com / coinbase.com
- **Revolut:** Aeonik Pro (+ capitalised variant), Inter. #0666eb, #1ac097, pastel tints #f4ebfd, #fde9f3.
- **Monzo:** MonzoSansDisplay/Text (custom), Maison Neue. #091723 navy, #ff4f40 coral ("hot coral" = the card), #f2f8f3.
- **Coinbase:** a full custom family: CoinbaseDisplay, CoinbaseSans, CoinbaseText, CoinbaseMono. Blue.
- **Steal:** a type *family* with separate Display and Text cuts, so headlines and body each get optically correct shapes.

### gumroad.com / lemonsqueezy.com
- **Gumroad:** ABC Favorit, neo-brutalist (thick black borders, offset shadows, pink).
- **Lemon Squeezy:** Circular Pro + Inter + JetBrains Mono. #5423e7 purple, #121217.
- **Steal (Gumroad):** neo-brutalism as a deliberate brand choice: 2 px black borders, a 4 px offset hard shadow, and flat bright fills.

---

## 4. Warm editorial / AI archetype

### anthropic.com
- **Fonts:** anthropicSans, anthropicSerif, anthropicMono (a custom trio). **Colors:** #faf9f5 cream canvas, #141413 warm black, #f0eee6 / #e8e6dc surfaces, #3d3d3a, #b0aea5 secondary.
- **Structure (read live):** a statement hero (mission sentence), a featured report block, a dated announcement feed of model cards, a "Learn more" carousel paged "01 / 04", and a 9-column footer.
- **Feel:** a calm, literary research lab. There's almost no saturated color.
- **Steal:** a warm neutral ramp (5 steps from #faf9f5 to #141413), serif for statements, and sans for UI.

### openai.com
- **Fonts:** OpenAI Sans (variable, custom), LF Serif. **Colors:** pastel washes #ede5fc, #e8f3fe, #fbe8db, #ffe5e0, #def3e5.
- **Steal:** soft pastel gradient cards behind content, where each product or topic gets one pastel.

### notion.com
- **Fonts:** NotionInter, **Lyon Text** (serif), iA Writer Mono. **Colors:** #f6f5f4 / #f9f9f8 warm off-white, #2383e2 link blue, warm greys #a39e98, #78736f.
- **Feel:** a friendly notebook, with hand-drawn black-ink illustrations.
- **Steal:** monochrome line illustrations instead of stock photos; warm grey text.

### superhuman.com / granola.ai
- **Superhuman:** Super Sans VF, Super Serif VF, Super Sans Mono VF (a custom trio). #fcfaf7 / #f7f5f2 cream, #d4c7ff lavender, #027e6f teal.
- **Granola:** melange + quadrant (custom). #292929, #72726e, #d1e043 chartreuse accent.
- **Steal:** one unexpected accent (chartreuse, lavender) on a warm neutral makes the page memorable without being loud.

### ouraring.com
- **Fonts:** **Editorial New** (serif display) + AkkuratLL. **Colors:** #ede9e4 / #e2dbd3 sand, #1c1c1c.
- **Steal:** an editorial serif plus a Swiss grotesk on sand, which is the "luxury wellness" formula.

---

## 5. Playful-brand archetype

### mailchimp.com
- **Fonts:** **Means** (serif), Graphik, Tally. **Colors:** #ffe01b Cavendish yellow, #231e15 warm black, #007c89 teal, #dbd9d2.
- **Steal:** a quirky serif plus bold yellow sections with warm-black text, and illustrations as the hero.

### duolingo.com
- **Fonts:** not in the static CSS (it's loaded by JS). Known: Feather Bold, a custom rounded family. **Colors (known):** #58cc02 feather green.
- **Steal:** chunky rounded type, a mascot, and 3D "pressable" buttons (a 4 px darker bottom border).

### discord.com
- **Fonts:** **gg sans** (custom) + ABC Ginto (display). **Colors:** #5865f2 blurple, #23272a, #15f5ba.
- **Steal:** a heavy display face (Ginto Nord style) set in all-caps for headlines, with a friendly sans for body.

### posthog.com
- **Fonts:** IBM Plex Sans Variable, RoundHog (custom rounded), Source Code Pro. **Colors:** #f5e2b2 parchment, #f54e00 orange, #1e1f23.
- **Steal:** a whole site built like a desktop OS, with personality everywhere. Proof that "not minimal" can still be organised.

### headspace.com / lego.com
- **Headspace:** Apercu, #f9f4f2 warm, #0061ef blue, orange accents. Soft blobs.
- **LEGO:** Cera Pro + LEGO Typewell. #fac400 yellow, #005ad2, red logo.
- **Steal:** geometric rounded sans (Cera, Apercu) for friendly brands.

---

## 6. Marketplace / consumer

### airbnb.com
- **Fonts:** **Airbnb Cereal VF** (custom). **Colors:** #ff385c Rausch, #222222 text, #fff, greys #8c8c8c, #c1c1c1.
- **Structure:** a search pill as the hero, a category icon strip, a photo grid of listings (rounded 12 px images, 4–6 columns).
- **Steal:** a search-first hero; photography gets all the space; the brand color only appears on the search button and the heart.

### spotify.com
- **Fonts:** **Spotify Mix** (UI + Title cuts, custom). **Colors:** #1ed760 green, #282828, and bold duotone poster colors (#ffd2d7, #491e00).
- **Steal:** duotone poster panels (a bright color plus its dark partner) for campaigns.

### nike.com
- **Fonts:** **Nike Futura ND** (condensed extra bold), Nike TG (Trade Gothic), Helvetica. **Colors:** black/white, #707072.
- **Steal:** CONDENSED, ALL-CAPS, ENORMOUS headlines over full-bleed athlete photography.

### ikea.com / playstation.com
- **IKEA:** Noto IKEA. #0058a3 blue, #fffefb warm white. Utility-first retail.
- **PlayStation:** SST (Sony), SST Condensed, Bebas Neue. #0072ce blue, dark sections.

---

## 7. Editorial / news

### bbc.com
- **Fonts:** **BBC Reith Sans + Reith Serif** (custom). **Colors:** #202224, #3a3c3e, #e6e8ea.
- **Steal:** a strict news grid (one lead story plus a 3–4 column grid) with serif headlines.

### medium.com
- **Fonts:** sohne (UI), **Charter** (reading serif), Source Serif. **Colors:** #242424, #1a8917 green.
- **Steal:** the reading experience: a 680 px column, 20–21 px serif body, line-height 1.6, and nothing else.

### wired.com / theverge.com
- **Wired:** Apercu, Breve Text, WiredDisplay, Lab Grotesque. #eb0000 red, #e0c04e.
- **Verge:** custom display + loud gradients and neon. A lean stylesheet.
- **Steal:** magazine pages can break the grid on purpose. Headlines can be enormous and condensed.

---

## 8. Enterprise / system

### ibm.com (Carbon)
- **Fonts:** **IBM Plex** Sans/Mono/Serif (open source). **Colors:** #0f62fe blue, #161616, #f4f4f4, #e0e0e0, #c6c6c6, #8d8d8d.
- **Steal:** Carbon's 16-column grid, 0 border radius, and strict grey steps. Plex is a free, complete family.

### gov.uk
- **Fonts:** GDS Transport. **Colors:** #0b0c0c text, #1d70b8 links, **#ffdd00 yellow focus ring**.
- **Steal:** the best accessibility model on the web: huge focus states, plain language, 19 px body.

### google.com
- **Fonts:** Google Sans, Google Sans Text. **Colors:** #0b57d0, #001d35, #dadce0.
- **Steal:** Material 3's tonal palettes (a primary container in a light tint with dark-tint text).

### asana.com / airtable.com / intercom.com / webflow.com / shopify.com
- **Asana:** TWK Lausanne. **Airtable:** Haas Groot Display, #1b61c9. **Intercom:** Saans + MediumLL, #ff5600 / #0007cb. **Webflow:** WF Visual Sans, #146ef5. **Shopify:** Shopify-Inter, deep green #061a1c.
- **Pattern:** SaaS giants converge on *Swiss grotesk + one saturated brand color + big product UI*.

---

## 9. Industrial / cult

### teenage.engineering
- **Fonts:** TechnoType, te-20 (custom). **Colors:** #e5e5e5, #000, #f1f2f2.
- **Feel:** a product manual. Small type, grids, orange accents on hardware only.
- **Steal:** small, technical type and lots of grey make the product photography feel precious.

### rivian.com
- **Fonts:** **Adventure** + Adventure Mono (custom), Canela (serif). **Colors:** #151515, #f2f2f2, #494949.
- **Steal:** outdoor photography plus a calm monochrome UI.

### mobbin.com / awwwards.com (design references themselves)
- **Mobbin:** Saans. **Awwwards:** Inter Tight, #fa5d29 orange.

---

## Cross-site numbers (from the 75+ studied)

| Measure | Typical value |
|---|---|
| Hero headline | 4–9 words, 48–96 px desktop, 36–48 px mobile, weight 500–700, tracking −1% to −4% |
| Subhead | 10–20 words, 18–22 px, secondary color, max ~560 px wide |
| Body | 16–18 px (reading pages 19–21 px), line-height 1.5–1.65 |
| Section padding | 96–160 px desktop, 64–96 px mobile |
| Content width | 1080–1280 px max; text 560–720 px |
| Radius | 0 (IBM, TE), 6–8 (SaaS), 12–16 (consumer), 999 (pill buttons) |
| CTAs above the fold | 1 primary + 1 secondary |
| Brand colors | 1 (most), 2 when meaning differs |
| Custom font | ~60% of the brands studied |
| Serif display | rising: Anthropic, OpenAI, Notion, Cursor, Resend, Raycast, Mercury, Oura, Superhuman, Mailchimp |
