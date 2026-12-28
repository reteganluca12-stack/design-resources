# Design Resources

A Claude Code plugin that holds a mind map of design knowledge.

```
DESIGN RESOURCES
├─ BUILD (Apple)  swiftui-craft · liquid-glass-native · sf-symbols-icons
├─ BUILD (Web)    web-craft                (tokens.css + a complete starter page)
├─ LOOK           color-combinations · typography · layout-placement
├─ MAKE           logo-design · icon-design
├─ LEARN          apple-interface-study    (49 Apple interfaces + 25 patterns)
│                 web-interface-study      (75+ sites, real fonts and colors from their CSS, 30 section patterns)
│                 brand-identity-study     (60+ brands, a free alternative for each paid font, pairings)
├─ FEEL           motion-haptics
└─ CHECK          design-review            (apps /16, web, logos /25)
```

`design-resources` is the root skill. It routes to the branches.

- `templates/`: `DesignTokens.swift` and `GlassComponents.swift`. Both typecheck against the iOS 27 and macOS 27 SDKs.
- `tools/`: these are zero-dependency macOS tools.
  - `render.swift` turns SVG into PNG or a contact sheet.
  - `wordmark.swift` turns text into SVG outlines, using any installed font.
  - `squircle.py` makes Apple-style icon shapes.
- `examples/stride/`: a worked logo, app icon, favicon and icon set, with notes on each iteration.

## Install

### In the Claude app (no terminal)

1. On this page, click the green **Code** button, then **Download ZIP**.
2. In the Claude app, open the plugins screen and upload the ZIP.
3. Start a new session and ask for a design, for example "design a settings screen in SwiftUI".

If your browser unzips the download, right-click the folder and choose **Compress** to turn it back into a ZIP.
To get a newer version, download the ZIP and upload it again.

### In the terminal

Type `claude` to open Claude Code, then run these one at a time:

```
/plugin marketplace add reteganluca12-stack/design-resources
```

```
/plugin install design-resources@luca-design
```

Start a new session so the skills load. To get a newer version later, run `/plugin marketplace update luca-design`.

## Grow it

- Add new apps to `skills/apple-interface-study/references/system-apps.md`.
- Add new sites to `skills/web-interface-study/references/sites.md`.
- Add new brands to `skills/brand-identity-study/references/brands.md`.
- Add new palettes to `skills/color-combinations/references/palettes.md`.
- Each new branch is a `skills/<name>/SKILL.md`. Add it to the map in `skills/design-resources/SKILL.md`.

## License

MIT. See [LICENSE](LICENSE).
