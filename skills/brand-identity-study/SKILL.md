---
name: brand-identity-study
description: A study of the brand identities of 60+ top companies (Apple, Nike, Airbnb, Stripe, Spotify, Google, IBM, Vercel, Linear, Notion, Figma, Discord, Dropbox, Mailchimp, Anthropic, OpenAI, Wise, Monzo, Coinbase, Duolingo, LEGO, Netflix, Uber, Tesla and more): their typefaces (real names from their CSS), logo construction, color systems, and what makes each work, with my conclusions and a proprietary→free font map. Use when choosing a brand font or font pairing, creating or refreshing a brand, picking brand colors, naming a brand personality, or before designing a logo or icon. Part of the design-resources mind map.
---

# Brand Identity Study

Files:
- `references/brands.md`: per-company teardown of logo, type and color, with my notes.
- `references/font-map.md`: font classifications, a proprietary→free alternative map, and proven pairings.

## The 12 conclusions (apply these when building any brand)

1. **A brand is three decisions: a shape, a typeface, a color.** The Swoosh + Futura + black.
   The Bélo + Cereal + Rausch. Everything else (illustration, motion) is decoration on top.
2. **The typeface is the biggest asset after the logo.** About 60% of the companies studied
   commission a custom font (Airbnb Cereal, Spotify Mix, Coinbase Sans, Monzo Sans, OpenAI Sans,
   Anthropic Sans/Serif, Wise Sans, figmaSans, gg sans, Netflix Sans, Uber Move, Google Sans).
   A small brand gets 80% of that effect by choosing one distinctive free font and using it
   *everywhere*.
3. **The Swiss grotesk is the default of the decade.** Söhne (Stripe, Medium), Inter (Linear,
   Framer, Cal, Supabase), Geist (Vercel, Nothing), Haas (Airtable), Akkurat (Oura), Lausanne
   (Asana, Ramp), Favorit (Resend, Gumroad). It's neutral, so the brand has to come from color and shape.
4. **The serif is how you add a soul.** AI and premium brands pair a grotesk UI with a serif
   display: Anthropic Serif, OpenAI's LF Serif, Notion's Lyon, Cursor's EB Garamond, Raycast's
   Instrument Serif, Resend's Domaine, Mercury's Tiempos, Oura's Editorial New, Mailchimp's Means.
   The serif says "human, considered, literary".
5. **Rounded type means friendly.** Duolingo, Arc (Marlin Soft), PostHog (RoundHog),
   SF Pro Rounded in Apple's Fitness. Use it for consumer, kids, health and games.
6. **Mono is the engineer's signature.** Geist Mono, Commit Mono, IBM Plex Mono and Space Mono
   show up as eyebrows, numbers and labels at dev-tool and fintech brands.
7. **Logos have simplified to geometry.** Flat, one color, built from circles and squares, and
   readable at 16 px. Gradients and 3D effects only appear in app icons or motion versions.
8. **One brand color, owned completely.** Stripe #635BFF, Airbnb #FF385C, Spotify #1ED760,
   Discord #5865F2, Mailchimp #FFE01B, Wise #9FE870, Monzo #FF4F40, IBM #0F62FE. People remember
   a single hue. Two or more colors only work as a system (Google, Figma, Microsoft).
9. **The neutrals are part of the brand.** Anthropic's #FAF9F5/#141413, Notion's #F6F5F4,
   Dropbox's #F7F5F2 and Apple's #F5F5F7/#1D1D1F. Warm neutrals feel human, cool ones technical.
10. **Name, shape and meaning interlock.** Airbnb's Bélo is a pin, a heart and an A at once.
    Amazon's smile is an arrow from a to z. Good marks hide 2–3 meanings in one simple line.
11. **Systems beat logos.** IBM (Plex + Carbon + 8-bar), Google (Material) and Apple (SF + HIG)
    win because everything matches, not because of the mark alone.
12. **Restraint is premium; loudness is mass-market.** Apple, Anthropic, Aesop and B&O are quiet.
    Wise, Duolingo, Mailchimp and Gumroad are loud. Both work. Mixing them doesn't.

## Brand personality → choices

| Personality | Type | Color | Shape | References |
|---|---|---|---|---|
| Premium / calm | grotesk + serif display, light weights for big sizes | warm neutrals + 0–1 muted accent | thin, simple, lots of space | Apple, Anthropic, Oura, Aesop |
| Precise / technical | grotesk + mono | monochrome + 1 electric accent | geometric, sharp | Vercel, Linear, IBM, Teenage Engineering |
| Trustworthy / finance | grotesk (or a serif for gravitas) | blue / deep green + white | solid, symmetrical | Stripe, Mercury, Coinbase, Revolut |
| Friendly / consumer | rounded or humanist sans | one bright warm color | soft corners, round forms | Airbnb, Duolingo, Headspace |
| Bold / energetic | condensed heavy sans, all caps | black + white (+ neon) | dynamic, diagonal | Nike, PlayStation, Wise |
| Playful / quirky | quirky serif or display, illustrations | yellow, orange, multi | hand-drawn, mascots | Mailchimp, PostHog, Discord |
| Editorial / intellectual | serif headlines, sans UI | ink black on paper white | wordmark-led | BBC, Medium, NYT, Notion |

## Workflow: building a mini brand

1. Write the brand in 3 adjectives plus 1 "not" (for example "calm, precise, warm — not corporate").
2. Pick the row above and 2 reference brands from `brands.md`.
3. Choose type from `font-map.md`: one family, at most one partner.
4. Choose color: one brand hue + a neutral ramp (warm or cool) + its dark partner for text on it.
5. Design the mark with `logo-design`, and the icons with `icon-design`.
6. Write it down as tokens (SwiftUI: `DesignTokens.swift`; web: `tokens.css`) and a one-page
   brand sheet (logo, clear space, colors with hex, type specimen, do/don't).
