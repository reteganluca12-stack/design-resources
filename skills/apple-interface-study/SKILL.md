---
name: apple-interface-study
description: A study of Apple's own minimalist interfaces — 45+ screens from iOS/iPadOS/macOS/watchOS system apps and apple.com, each dissected (structure, hierarchy, color, type, placement, what to steal) plus the cross-cutting patterns behind them. Use when designing any screen and wanting it to feel like Apple made it, when looking for a reference app for a screen type ("what would Apple do for a dashboard / settings / detail / onboarding / empty state"), or when critiquing a design against Apple's taste. Part of the design-resources mind map.
---

# Apple Interface Study

Two files hold the study:

- `references/system-apps.md` — one dissection per interface (45+), grouped by job.
- `references/patterns.md` — the 25 patterns that repeat across all of them, each with SwiftUI.

## How to use it

1. **Classify the screen you're building** using the index below.
2. Read the 1–3 matching dissections in `system-apps.md`.
3. Apply the patterns they cite from `patterns.md`.
4. State in one line which Apple screen you are borrowing from and why, so the user can
   look at it on their own phone.

## Index: "I'm building a… → study these"

| Screen job | Study |
|---|---|
| Dashboard / summary of numbers | Fitness Summary, Health Summary, Weather, Screen Time, Battery |
| Single hero metric | Weather (temp), Activity rings, Stocks detail, Clock timer, Sleep |
| Feed / list of items | Mail, Messages, Reminders, Podcasts Up Next, News |
| Settings / preferences | Settings, Wallet card details, Focus, Control Center edit |
| Detail page with hero media | App Store app page, Music album, TV show, Books, Maps place |
| Grid of media | Photos, Music Library, TV, Wallpaper picker |
| Creation / editing | Notes, Freeform, Journal, Reminders new item, Calendar event |
| Onboarding / welcome | "What's New" sheets, Journal intro, Apple Invites, Passwords |
| Empty states | Journal, Reminders list, Files, Wallet, Find My |
| Map / spatial | Maps, Find My, Weather map |
| Player / controls | Music Now Playing, Podcasts player, Voice Memos, Camera |
| Utility with one job | Calculator, Clock, Translate, Magnifier, Compass, Flashlight |
| Commerce / product | apple.com product pages, App Store Today, Apple Store app |
| Glance (tiny screen) | Lock Screen, widgets, Dynamic Island, Live Activities, watchOS |
| Mac productivity | Finder, Notes (Mac), Mail (Mac), System Settings, Xcode inspector |

## The thesis (my conclusions after studying all of them)

1. **Apple's minimalism is not emptiness — it's *ranking*.** Each screen ranks its
   information ruthlessly: one hero, a few supporting facts, everything else one tap away.
   Weather shows ~5 things large and puts 30 things in cards below.
2. **Color is semantic, almost never decorative.** Fitness red/green/blue = Move/Exercise/
   Stand. Health pink = heart data. Wallet's colors come from the cards themselves. When an
   app has no data color, the whole UI is grey-scale + one tint (Notes yellow, Mail blue).
3. **Type does the layout.** Apple screens have very few lines and boxes. Big bold title,
   regular body, secondary-grey metadata — the eye groups things by type style and spacing,
   not by borders.
4. **Grouping is done with fill, not stroke.** Inset grouped lists and cards are a slightly
   different fill (`secondarySystemBackground`) on the base background. No borders, almost
   no shadows.
5. **Controls live at the edges; content owns the center.** Since iOS 26, controls float on
   glass at top/bottom; the content runs underneath, full bleed.
6. **The primary action is reachable and obvious; the destructive one is far and red.**
7. **Numbers are typography heroes.** SF Pro Rounded / large, bold, monospaced digits for
   anything that ticks (timers, temperature, rings, stocks).
8. **Every app has a signature moment** — one bespoke, delightful element (rings, weather
   backgrounds, Dynamic Island, the Wallet card stack) surrounded by completely standard UI.
   Spend your design budget on ONE such moment; keep the rest native.
9. **Apple reuses the same 10 components everywhere.** List rows, grouped sections, cards,
   segmented control, toolbar, tab bar, sheet, menu, search field, large title. Their
   "minimalism" is consistency.
10. **Density depends on the job.** Utilities (Calculator, Clock) are sparse; tools for
    experts (Mail on Mac, Stocks, Xcode) are dense — but density is still organised by
    alignment and type, never by adding colors.
