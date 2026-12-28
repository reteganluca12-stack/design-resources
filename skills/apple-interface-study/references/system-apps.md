# Dissections — Apple's interfaces, one by one

Format for each: **Structure** · **Hierarchy** · **Color** · **Type** · **Placement** ·
**My take** (what makes it work) · **Steal** (what to copy into SwiftUI).
Described as of iOS/macOS 26–27 with Liquid Glass. Pattern numbers refer to `patterns.md`.

---

## A. Dashboards & numbers

### 1. Fitness — Summary
- **Structure:** Scrolling stack of cards; first card = Activity rings with Move/Exercise/Stand values; then steps, distance, trends, awards, sessions.
- **Hierarchy:** Rings are the hero. Each card: small title (headline) + one big number + tiny trend chart.
- **Color:** Black background (iOS dark default for Fitness). Ring colors carry all meaning: Move red-pink, Exercise yellow-green, Stand cyan. Text white + grey.
- **Type:** Numbers in SF Pro Rounded, bold, large; units small and in the ring's color.
- **Placement:** 2-column grid of square cards under one full-width card.
- **My take:** The best example of *color = data*. No decoration anywhere; the three colors are a legend you learn once and recognize everywhere (watch, widgets).
- **Steal:** Pattern 3 (semantic data colors), 7 (rounded numerals), 11 (card grid). Use unit text at ~60% size of the number, same color.

### 2. Health — Summary
- **Structure:** Large title "Summary", Pinned section of cards, then Highlights with sentences + mini charts.
- **Hierarchy:** Each card: category icon + category name (colored, small, semibold) → value (large) → time (secondary, trailing).
- **Color:** White/grouped grey background. Category color only on the tiny header (heart pink, activity orange, sleep teal, nutrition green).
- **Type:** Category label `.subheadline.weight(.semibold)` colored; value `.title.bold()` rounded; unit `.subheadline` secondary.
- **Placement:** Full-width cards, 16 pt margins, 10–12 pt between cards.
- **My take:** Color is a *label*, never a fill. That's why 20 categories can coexist without chaos.
- **Steal:** Pattern 3 + 12 (tinted header, neutral body). The "Highlights" pattern: a plain sentence ("You walked more this week than last") above a chart is more human than a chart title.

### 3. Weather
- **Structure:** Hero (city, huge temperature, condition, H/L) → hourly strip card → 10-day card → grid of square "module" cards (UV, wind, humidity, feels like…).
- **Hierarchy:** One giant thin number. Everything else is ~1/6 its size.
- **Color:** The animated sky IS the background; cards are translucent tinted material over it; all text is white.
- **Type:** Temperature ~96 pt **thin/light** weight (the only place Apple goes thin) — big + light reads elegant, big + bold would shout. Card headers are uppercase-ish small caps with an icon, secondary opacity.
- **Placement:** Centered hero (it's a poster), then left-aligned cards. Cards collapse their header as you scroll.
- **My take:** The best "atmosphere" app: background carries mood, foreground is strictly monochrome white so it works over any sky.
- **Steal:** Pattern 1 (one hero), 9 (monochrome text over dynamic background), 14 (module card with icon+caps header). Light weight only at ≥60 pt.

### 4. Screen Time
- **Structure:** Daily average + stacked bar chart → most used list → limits.
- **Color:** Category colors in the stacked bars (social blue, games, productivity) — the list below uses the same colors as tiny dots. 
- **My take:** Shows how to connect a chart and a list: same color = same thing.
- **Steal:** Legend-by-repetition instead of a separate legend box.

### 5. Battery (Settings)
- **Structure:** Big percent + charge chart (level green bars, activity blue bars), then per-app list with percentages.
- **My take:** Charts in Apple apps have no gridline clutter: 2–3 faint horizontal lines, labels in caption2 secondary.
- **Steal:** Swift Charts with `.chartYAxis { AxisMarks(values: .automatic(desiredCount: 3)) }`, light grid.

### 6. Stocks — detail
- **Structure:** Symbol + name + big price + change pill → time range segmented control → chart → stats grid → news.
- **Color:** Green/red ONLY for change; everything else grey-scale. Chart line uses the change color with a faint gradient fill.
- **Type:** Monospaced digits so numbers don't jitter (`.monospacedDigit()`).
- **Steal:** Pattern 7, 3. Stats grid: label secondary left, value primary right, hairline separated — a "two-column definition list".

### 7. Sleep (Health) / Clock Sleep
- **Structure:** Large duration ("7 hr 32 min") + stages chart (Awake/REM/Core/Deep in shades of one hue family).
- **My take:** Analogous colors for ordered categories (stages are a spectrum) instead of rainbow.
- **Steal:** For ordered data use one hue at 4 lightness steps (see color-combinations, "monochrome ramp").

---

## B. Lists & feeds

### 8. Mail (iOS)
- **Structure:** Large title mailbox → rows: unread dot · sender (headline) · date (trailing, secondary) → subject (subheadline) → 2-line preview (secondary). Categories tabs at top (Primary, Transactions, Updates, Promotions).
- **Placement:** Compose button bottom-trailing in glass toolbar; search bottom. Swipe actions both directions.
- **My take:** A masterclass in 3-level row hierarchy using only weight and grey.
- **Steal:** Pattern 5 (row hierarchy). Leading unread dot (8 pt, accent) instead of bolding the whole row.

### 9. Messages — conversation list & thread
- **Structure:** List with 44–52 pt avatars; thread with bubbles (blue = iMessage sender, grey = received, green = SMS).
- **Color:** Bubble color encodes *channel*, a semantic meaning users learned.
- **Placement:** Input bar is a glass capsule at the bottom; "+" leading for attachments.
- **Steal:** Pattern 2 (glass bottom input), corner radius ~18 continuous on bubbles, 2 pt spacing between consecutive bubbles from same sender and 8+ between senders — grouping by proximity.

### 10. Reminders
- **Structure:** Home: 2×2 grid of smart list tiles (Today, Scheduled, All, Flagged, Completed) with colored circular icons + counts → "My Lists" inset list with colored icons.
- **Row:** Empty circle checkbox (tap target 44) → title → notes/date secondary.
- **Color:** Each list picks one color that is reused on its icon, title, and checkboxes. 
- **My take:** Personalization through a single per-list color; never more than one per screen.
- **Steal:** Pattern 11 (tile grid with count in top-trailing, rounded bold), 4 (one accent per context).

### 11. Notes (iOS)
- **Structure:** Folders → notes list (title bold, date + first line secondary) → editor.
- **Color:** Yellow accent only (checklists, toolbar icons). Paper is plain background.
- **Placement:** New note button bottom-trailing.
- **My take:** The canonical "tool that disappears". The only color is the accent and it's on actions only.
- **Steal:** Accent color on interactive elements only — never on static text.

### 12. Podcasts / Music — Up Next & libraries
- **Structure:** Artwork-led rows (artwork 56–60 pt, 8–10 pt corner), title, show secondary, progress bar.
- **Steal:** Artwork carries the color; UI stays neutral. Tiny progress capsules under the title.

### 13. News Today
- **Structure:** Editorial cards: big image top, publisher logo, headline in bold serif-like weight, time secondary.
- **Steal:** When content is editorial, let one heavy headline per card dominate.

### 14. Files
- **Structure:** Browse: Locations / Favorites / Tags sections; folders as icon grid or list toggle.
- **Steal:** View-mode toggle in the toolbar menu (`Menu` with `Picker` inside) instead of a visible segmented control.

---

## C. Settings & forms

### 15. Settings (iOS)
- **Structure:** Inset grouped list; each row = 29 pt rounded-square colored icon (white glyph) · title · trailing value secondary · chevron. Account card at top, search on top.
- **Color:** Icon backgrounds use the system palette per *category* (blue connectivity, red notifications/sound, grey general, green battery…). Rows themselves neutral.
- **Placement:** Most-used at top; sections of 3–6 rows; destructive actions at the bottom in red, alone in their section.
- **My take:** The colored icon squares are the only color and they make 60 rows scannable.
- **Steal:** Pattern 6 (Settings row), 15 (section footers explaining consequences). Icon square corner = ~23% of size, continuous.

### 16. Wallet — card details
- **Structure:** The card itself is the hero at the top; below, an inset grouped list of options.
- **My take:** "Object then options": show the thing, then the controls about it.
- **Steal:** Hero object + Form underneath.

### 17. Focus settings
- **Structure:** Each Focus has an icon + color you choose; detail screen shows big icon then grouped sections (People, Apps, Lock Screen previews).
- **Steal:** User-chosen color propagates to the whole flow — same idea as Reminders lists.

### 18. Control Center (and edit mode)
- **Structure:** Grid of glass modules in 1×1, 2×1, 2×2 sizes; active toggles fill with their color (Wi-Fi blue, Airplane orange, Focus purple…).
- **My take:** State is expressed by **filling** with color, inactive = neutral glass. Clear on/off at a glance.
- **Steal:** Pattern 8 (filled = on). Use `symbolVariant(.fill)` + accent fill for the "on" state.

### 19. Passwords app
- **Structure:** Grid of category tiles (All, Passkeys, Codes, Wi-Fi, Security, Deleted) with colored icons & counts, then a list.
- **Steal:** Same tile grid as Reminders — Apple reuses its own patterns. So should you.

---

## D. Detail pages with hero media

### 20. App Store — app page
- **Structure:** Large icon + name + subtitle + Get button → ratings strip (horizontally scrolling stats separated by hairlines) → screenshots carousel → description → ratings & reviews → info list.
- **Type:** Stats strip: caption caps label secondary on top, big bold value, caption subtitle below.
- **Placement:** Get button is capsule, tinted, trailing of the title block; top bar shows mini icon + Get when scrolled.
- **Steal:** Pattern 10 (stats strip), 13 (collapsing header that reveals a compact version in the toolbar).

### 21. Music — album / Now Playing
- **Structure:** Album: big artwork (centered, ~70% width, 10 pt corners, soft shadow — one of the few shadows Apple uses: artwork floats), title, artist in accent, Play/Shuffle glass buttons, track list.
- **Now Playing:** Background = blurred, animated artwork colors. Big artwork, title bold, artist secondary, scrubber, transport controls large, volume.
- **My take:** Color is extracted from the artwork — the app has no palette of its own.
- **Steal:** Derive accent from image (average/dominant color) for media screens; buttons as pair "Play" (prominent) + "Shuffle" (secondary) of equal width.

### 22. TV app — show page
- **Structure:** Full-bleed key art with title treatment, gradient scrim to background, Play button, metadata row (year · rating · genre · duration) separated by middots.
- **Steal:** Pattern 16 (metadata row with " · ").

### 23. Books — book page
- **Structure:** Cover with shadow, title, author, Get/Read, then "From the Publisher", ratings.
- **Steal:** Same as App Store: Apple keeps detail pages identical across stores — consistency over novelty.

### 24. Maps — place card
- **Structure:** Glass bottom sheet with detents: header (name, category · distance), action buttons row (Directions prominent + Call, Website, More), photos strip, info sections.
- **Placement:** Map controls float top-trailing in a glass group; search field in bottom sheet.
- **My take:** The sheet is the app. The map never leaves.
- **Steal:** Pattern 2 + 17 (detented sheet as primary UI). Equal-width action buttons, first one prominent.

### 25. Find My
- **Structure:** Map + bottom sheet with tabs (People, Devices, Items) inside the sheet.
- **Steal:** When the map is the content, put navigation in the sheet, not a tab bar.

---

## E. Grids & media

### 26. Photos (iOS 26)
- **Structure:** One scroll: library grid at top, collections below (Recent days, People, Memories, Trips…). Toggle Years/Months/All in a glass segmented control at the bottom.
- **Color:** Near-zero UI color; photos are the color.
- **Spacing:** 1–2 pt gutters in the grid (content density), but 20 pt+ around collections.
- **Steal:** Pattern 18 (tight gutters for media, loose for sections).

### 27. Camera
- **Structure:** Viewfinder full screen, mode wheel (Photo/Video/Portrait…) as text carousel, big shutter centered at bottom, thumbnail bottom-leading, flip bottom-trailing.
- **Color:** Black + white + **yellow** for active mode/state (and red for recording).
- **My take:** Thumb-zone placement: the main action is dead center bottom.
- **Steal:** Pattern 19 (one huge center action).

### 28. Wallpaper / Lock Screen editor
- **Structure:** Full-screen preview, swipe between options, small glass controls, fonts/colors picker sheet.
- **Steal:** Edit "in place" on the real preview rather than a separate form.

---

## F. Creation & editing

### 29. Freeform
- **Structure:** Infinite canvas, floating glass toolbar with tool icons at the bottom, no chrome otherwise.
- **Steal:** For canvases, everything is a floating glass cluster that morphs (liquid-glass-native Step 3).

### 30. Journal
- **Structure:** Entries as cards with media collage on top + text; big "+" button bottom center; suggestions sheet.
- **Color:** Soft purple-ish accent; warm, quiet.
- **Steal:** Pattern 20 (friendly empty state), center bottom "+" for the one thing users do here.

### 31. Calendar — event editor
- **Structure:** Modal sheet: Cancel (leading) · title · Add (trailing, bold); grouped form fields.
- **Steal:** Pattern 21 (modal navigation contract: Cancel left, confirm right, title centered).

### 32. Reminders — quick entry
- **Steal:** Inline creation (new row appears in the list with keyboard) beats a separate form for small objects.

### 33. Voice Memos
- **Structure:** List of recordings, big red record button centered bottom; recording view shows live waveform.
- **Steal:** Red = record, universally. Waveform in the accent, on neutral background.

---

## G. Utilities (one job each)

### 34. Calculator
- **Structure:** Display (huge, light weight, right-aligned) above a grid of circular buttons: grey digits, lighter-grey functions, orange operators.
- **My take:** 3 tones encode 3 roles. Nothing else.
- **Steal:** Pattern 4 — max one accent + two neutrals for role coding. Numbers right-aligned.

### 35. Clock — Timer / Stopwatch
- **Structure:** Huge monospaced digits, two circular buttons (Cancel grey, Start green / Pause orange) left and right.
- **Steal:** Pattern 7. Button color tells you the *next* state's meaning.

### 36. Translate
- **Structure:** Two language buttons on top, conversation cards, big mic.
- **Steal:** Symmetry for symmetrical tasks.

### 37. Compass / Level / Magnifier
- **Steal:** When the content is a single measurement, the whole screen is the instrument. No navigation.

---

## H. Onboarding & empty states

### 38. "What's New" / welcome sheets
- **Structure:** Large title (often two lines, bold, centered) → 3 rows of feature (colored SF Symbol 40 pt · bold title · secondary description) → big full-width prominent Continue button at the bottom.
- **Steal:** Pattern 22 — the canonical onboarding layout. Max 3 features.

### 39. Empty states (Journal, Wallet, Files, Reminders)
- **Structure:** Centered large SF Symbol (secondary color), title, one sentence, one button.
- **Steal:** `ContentUnavailableView("No Trips Yet", systemImage: "airplane", description: Text("…"))` — it's built in.

### 40. Apple Invites / Passwords onboarding
- **Steal:** A single beautiful image/graphic + one sentence + one button. Restraint sells.

---

## I. Glanceable surfaces

### 41. Lock Screen
- **Structure:** Date small above huge time (custom weights, the only place users pick a font), widgets in one row of up to 4 small slots under the time.
- **Steal:** Time as a typographic object; everything else tiny.

### 42. Widgets (Home Screen)
- **Structure:** Corner radius matched to the system (use `ContainerRelativeShape`), 16 pt padding, one key value + one label; tap opens deep link.
- **Steal:** Pattern 23 (one widget = one question answered).

### 43. Dynamic Island / Live Activities
- **Structure:** Compact: leading icon + trailing value. Expanded: still ≤3 pieces of info.
- **Steal:** Design for the smallest size first; the big state is an expansion, not a different design.

### 44. watchOS — Activity, Workout, Smart Stack
- **Structure:** Black background, full-width, huge rounded numbers, color per metric, digital crown scrolls a vertical stack.
- **Steal:** If it works on watchOS it's minimal enough. Black + one data color + one number.

---

## J. Mac & web

### 45. macOS Notes / Mail (3-column)
- **Structure:** Sidebar (glass, translucent, source list) · list · content. Toolbar unified with the window, icons only.
- **Density:** Rows ~28–44 pt (vs 44+ on iOS); `.body` is 13 pt on Mac.
- **Steal:** `NavigationSplitView` + `.listStyle(.sidebar)`; never port iOS sizes to Mac literally.

### 46. macOS System Settings
- **Structure:** Sidebar with colored icon squares (same as iOS) → right pane of grouped forms.
- **Steal:** `Form { }.formStyle(.grouped)` on macOS.

### 47. Finder
- **Steal:** Toolbar groups with `ToolbarSpacer`; view-mode segmented control; path bar in caption size.

### 48. apple.com product pages (iPhone, MacBook Air, AirPods)
- **Structure:** Each section = one idea: giant headline (60–96 pt bold, tight tracking), one short sub-headline in secondary grey, one huge product image, links "Learn more ›" / "Buy ›" in accent blue.
- **Color:** White (or black for Pro) background; text near-black #1D1D1F (never pure black); secondary #6E6E73; links #0066CC / #0071E3 for buttons. Product color pages: gradient-free, color shown on the product only.
- **Type:** SF Pro Display, headlines semibold/bold, letter-spacing negative at large sizes.
- **Placement:** Centered, enormous vertical whitespace (100–160 pt between sections).
- **My take:** Marketing minimalism = one claim per screen, the product doing the talking.
- **Steal:** Pattern 24 (one-idea section) for onboarding and paywalls. Near-black text (`#1D1D1F`) for marketing-style screens.

### 49. Apple Store app — product configurator
- **Structure:** Product image hero, options as large selectable cards with a blue selected stroke (the rare stroke use — for *selection*).
- **Steal:** Pattern 25 (selection by accent stroke + checkmark).

---

## What surprised me (thoughts)

- **How few colors there are.** Most screens use: background, grouped background, label,
  secondary label, separator, one accent. That's six. Data apps add their data palette.
- **Shadows are almost extinct.** Only floating physical objects (album art, book covers, the
  Wallet card) get them — to say "this is a thing you could pick up".
- **Thin type is reserved for giant numbers.** Everywhere else: regular and semibold/bold.
- **Apple bolds titles more than before.** iOS 26 large titles and section headers are heavier
  and slightly larger; the contrast between title and body is wider than in older iOS.
- **Rounded font = personality.** Fitness, Health numbers, Weather modules, widgets, Clock use
  SF Pro Rounded for numbers; productivity apps don't.
- **Center vs leading alignment** maps to purpose: posters/heroes/onboarding center,
  everything you read or scan aligns leading.
- **The bespoke element is always data-driven** (rings, sky, artwork color) — it is never
  decoration for its own sake.
