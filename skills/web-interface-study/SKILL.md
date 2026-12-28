---
name: web-interface-study
description: A study of 75+ top websites (Apple, Stripe, Linear, Vercel, Airbnb, Notion, Figma, Raycast, Anthropic, OpenAI, Spotify, Nike, Wise, Monzo, IBM, BBC, Oura, Teenage Engineering, Nothing and more), with real fonts and colors pulled from their CSS, a dissection of each site's structure, and the landing-page patterns they share. Use when designing a website, landing page, marketing page, portfolio, pricing page, docs or web app UI, or when the user wants a site to look premium, minimal, modern or "like Stripe/Linear/Apple". Part of the design-resources mind map.
---

# Web Interface Study

Files:
- `references/sites.md`: a dissection of each site, grouped by archetype, with real data.
- `references/landing-patterns.md`: the section anatomy of a great landing page, plus 30 reusable section patterns.

The real data (font families and most-used hex colors) was pulled from each site's live
CSS on 2026-10-28. Treat colors as "dominant in the stylesheet". They're a strong hint
about the palette, not an official brand spec.

## How to use it

1. **Classify the site** into one of the archetypes below.
2. Read 2–3 sites of that archetype in `sites.md`.
3. Build the page from `landing-patterns.md` sections. Most great pages use 6–9 sections.
4. Implement with `web-craft` (tokens, layout, components). Type and color come from
   `brand-identity-study` and `color-combinations`.
5. Name the reference sites you borrowed from, so the user can open them.

## Archetypes

| Archetype | Feel | Study |
|---|---|---|
| **Apple product** | huge type, giant product images, one idea per section | apple.com, Nothing, Bang & Olufsen, Sonos, DJI, Polestar |
| **Dev-tool dark** | dark canvas, mono accents, glowing UI screenshots | Linear, Vercel, Raycast, Supabase, Resend, Cursor, x.ai, Arc |
| **Fintech clean** | white/cool canvas, one saturated brand color, trust stats | Stripe, Mercury, Ramp, Brex, Wise, Revolut, Monzo, Coinbase |
| **Warm editorial / AI** | cream backgrounds, serif display, calm | Anthropic, OpenAI, Notion, Superhuman, Granola, Cursor, Oura |
| **Playful brand** | bright color, mascots, rounded type, illustrations | Mailchimp, Duolingo, Discord, PostHog, Headspace, Gumroad, LEGO |
| **Marketplace / consumer** | photography first, search first, one accent | Airbnb, Spotify, Nike, IKEA, PlayStation |
| **Editorial / news** | serif headlines, dense grids, strong hierarchy | BBC, Medium, Wired, The Verge |
| **Enterprise / system** | design-system rigor, grids, accessibility | IBM (Carbon), GOV.UK, Google, Microsoft, Atlassian |
| **Industrial / cult** | mono/technical type, grids, a hardware look | Teenage Engineering, Nothing, Rivian, Arc |

## Thesis: what top sites have in common

1. **The headline is a promise in 4–9 words.** Linear's is 8, Stripe's 7 and Raycast's 4.
   The subhead is one sentence of 10–20 words that says what the product actually is.
2. **The product is the hero image.** Real or stylized UI screenshots, not stock photos.
   Linear even captions them like figures ("Fig 0.1").
3. **Two CTAs, max.** A primary one (solid, brand color) and a secondary one (ghost or text).
   The same pair repeats at the end of the page.
4. **Social proof sits early.** A logo strip right under the hero, then a stats row later.
5. **Sections alternate rhythm**, between full-bleed visuals and text-plus-card grids, and
   between light and dark blocks (Raycast, Stripe).
6. **About 90% neutral.** One brand color is used on CTAs and a few accents. Warm neutrals
   (#faf9f5, #f6f5f4, #f7f5f2) are replacing pure white at premium brands.
7. **A custom typeface is the real logo.** Most leaders ship their own font. Everyone else
   picks Inter, Geist, Söhne-like grotesques, or a serif for warmth.
8. **Generous space.** Section padding is 96–160 px on desktop and 64–96 px on mobile,
   and text is never wider than about 65 characters.
9. **Motion is subtle.** Fade or slide 8–16 px on scroll, and nothing on scroll-jacking
   timers. The product UI animates. The page doesn't.
10. **The footer is a sitemap**: 4–7 link columns, small type, a newsletter field and a legal row.
