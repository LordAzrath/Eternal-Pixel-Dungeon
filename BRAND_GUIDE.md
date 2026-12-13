# Eternal Pixel Dungeon — brand system

**Release baseline:** 0.0.0.5  
**Brand status:** New identity baseline  
**Product name:** Eternal Pixel Dungeon  
**Short form:** EPD  
**Android application ID:** `com.lordazrath.eternalpixeldungeon`  
**Android version code:** `1009`  
**Brand concept:** The Obsidian Reliquary

## Identity

Eternal Pixel Dungeon is an independent, dark-fantasy, turn-based roguelike about a descent into a world that grows older, stranger and more hostile the deeper the player travels.

The visual identity should feel like an ancient place sealed beneath the world: monumental stone, relic metal, old bone, ember-lit details and a narrow spectral light that draws the eye downward. The game should feel atmospheric and deliberate, not generically neon, cartoonish or excessively ornate.

**Core line:** The depths remember.

## Mark and icon

The primary mark is the **Reliquary Sigil**: a compact, symmetrical ancient descent-gate built from dark stone and worn relic-gold, with a narrow spectral-teal light descending through its centre. It must remain recognisable at launcher-icon size.

- Use the sigil without text for app icons, compact UI and small favicons.
- Use the complete name, **Eternal Pixel Dungeon**, in title treatments and long-form headers.
- Never substitute another Pixel Dungeon project's logo, icon, splash art or title treatment.
- Preserve hard pixel edges in game assets. Vector Android launcher resources are acceptable as scalable platform fallbacks, but the Gallery pixel-art master is the source of truth for the emblem.
- Do not put a tiny tagline inside the launcher icon.

## Colour system

| Token | Hex | Role |
|---|---|---|
| Void | `#080B11` | Deepest shadow, negative space |
| Night | `#0C1119` | Primary background |
| Obsidian | `#111923` | Panels and deep stone |
| Basalt | `#202C38` | Secondary surfaces |
| Slate | `#354553` | Stone midtone |
| Weathered stone | `#566878` | Neutral highlight |
| Bone | `#D8C9A7` | Main readable light text |
| Relic gold | `#B58A4C` | Primary brand accent |
| Pale gold | `#E7C98B` | Logo edge and focal highlight |
| Ember | `#C66B46` | Rare warmth, danger and fire |
| Deep teal | `#245D58` | Corruption and spectral shadow |
| Spectral teal | `#4F9E8B` | Secondary brand accent |
| Pale spectral | `#9AD9C2` | Rare magical highlight |
| Late-depth violet | `#76649B` | Late-game supernatural accent |

Use Night and Obsidian as the foundation. Bone and Relic gold carry the name and important hierarchy. Teal is a controlled secondary accent, not a universal glow. Ember and violet are reserved for meaningful world-state changes.

## Typography

- Use the existing crisp pixel font for in-game title and interface text.
- The full game name is always written **Eternal Pixel Dungeon** in prose and documentation.
- The title screen may stack the name as **ETERNAL** / **PIXEL DUNGEON** for fit, but it remains one product name.
- Use uppercase sparingly for short labels and the title lockup.
- Never use blur, bevel effects or soft shadows to imitate a pixel font.

## Voice and copy

The voice is restrained, atmospheric and direct. It suggests a world with history without inventing lore that has not been established.

Preferred motifs: descent, depth, stone, silence, memory, relics, thresholds, embers and things stirring below.

Avoid: generic “epic adventure” copy, jokey marketing language, claims about unfinished features, and references that present EPD as another game's edition or continuation.

## Interface direction

- Keep gameplay information readable before decoration.
- Use dark stone surfaces, restrained gold borders and carefully rationed teal focus states.
- Use bone for primary text and weathered stone for secondary text.
- Keep button states, selection, warnings and disabled states distinct without relying on colour alone.
- Do not recolour every inherited sprite sheet indiscriminately. Rebuild related asset families coherently and validate at native scale.
- The title screen should introduce the Reliquary identity and leave enough visual space for the title and menu.

## World progression

1. **Upper depths:** slate, worn stone, iron, bone and restrained ember light.
2. **Middle depths:** colder shadows, miasma teal, oxidised metal and diseased stone.
3. **Lower depths:** spectral teal, bruised violet and near-black, with rare pale highlights.
4. **Endless / higher difficulty:** familiar materials become progressively distorted; preserve visual continuity and tactical readability.

## Naming and attribution

- Public product name: **Eternal Pixel Dungeon**.
- Repository: `LordAzrath/Eternal-Pixel-Dungeon`.
- Android application ID: `com.lordazrath.eternalpixeldungeon` — keep stable for upgrades.
- The inherited Java namespace and upstream class names are implementation details; do not rename them as part of a visual rebrand.
- The About screen should identify EPD as the game and credit the original source project separately.
- Keep required upstream copyright notices, GPL licence text, source links and modification notices. Attribution is not product branding and must not be removed.

## Asset production

The Gallery project at `Projects/eternal-pixel-dungeon` is the canonical pixel-art source. New master assets belong in numbered revisions. Preserve all existing source jobs and outputs. The Reliquary Sigil render is submitted as `epd-brand-sigil-001`; only a completed Gallery status and verified output count as a finished render.

All pixel-art masters must use hard edges, controlled ramps, deliberate clusters, clean silhouettes and native-size readability. The Gallery visual reference board is for studying technique, not copying distinctive artwork.

## Release acceptance

- [ ] Product name remains Eternal Pixel Dungeon in every player-facing surface.
- [ ] Launcher icon and title treatment use the Reliquary identity.
- [ ] About and change-history screens no longer offer Shattered or Re-ARranged branding as alternate identities.
- [ ] Player-facing update/support copy is EPD-specific.
- [ ] Upstream attribution and GPL notices remain intact.
- [ ] Application ID, signing certificate and save compatibility are unchanged.
- [ ] Android build, resource merge, tests and APK validation pass.
- [ ] Gallery source job and rendered asset are preserved and verified.
