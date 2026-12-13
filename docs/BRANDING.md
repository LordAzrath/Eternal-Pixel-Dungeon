# Eternal Pixel Dungeon — brand specification

## Product identity

- Display name: **Eternal Pixel Dungeon**
- Short form: **EPD**
- Brand concept: **The Obsidian Reliquary**
- Core line: **The depths remember.**
- Current display version: **0.0.0.5**
- Android application ID: `com.lordazrath.eternalpixeldungeon`
- Android version code: `1009`
- Android namespace: inherited launcher namespace retained for source compatibility.

## Visual direction

The identity evokes an ancient place sealed beneath the world: monumental dark stone, weathered masonry, relic metal, old bone, restrained ember light and a narrow spectral glow drawing the eye downward. The world begins grounded and becomes increasingly corrupted and supernatural as the player descends.

The primary mark is the **Reliquary Sigil**: a compact, symmetrical descent-gate built from dark stone and worn relic-gold, with spectral teal light descending through its centre. Use the mark without text at small sizes. Use the full product name in title and long-form contexts.

## Canonical palette

| Role | Colour |
| --- | --- |
| Void | `#080B11` |
| Night | `#0C1119` |
| Obsidian | `#111923` |
| Basalt | `#202C38` |
| Slate | `#354553` |
| Weathered stone | `#566878` |
| Bone | `#D8C9A7` |
| Relic gold | `#B58A4C` |
| Pale gold | `#E7C98B` |
| Ember | `#C66B46` |
| Deep teal | `#245D58` |
| Spectral teal | `#4F9E8B` |
| Pale spectral | `#9AD9C2` |
| Late-depth violet | `#76649B` |

Night and Obsidian form the foundation. Bone and Relic gold carry the title and important hierarchy. Teal is a restrained secondary accent; Ember and violet are reserved for meaningful world-state changes.

## Typography and interface

- Retain the existing crisp pixel font for in-game title and interface text.
- Use bone or pale gold for the title and spectral teal as a secondary accent.
- Keep secondary copy muted and readable.
- Use dark stone surfaces, restrained gold borders and carefully rationed teal focus states.
- Gameplay readability takes priority over decoration.
- Preserve hard pixel edges; do not blur, anti-alias or softly resample pixel-art masters.

## Release 0.0.0.5 identity scope

- Added the canonical brand guide and updated this specification.
- Replaced Android launcher vector/adaptive icon artwork with the Reliquary mark.
- Updated the title-screen lockup and added the line “The depths remember.”
- Removed alternate upstream-project selectors from player-facing About and Change History screens.
- Replaced inherited player-facing support/update copy with EPD-specific wording.
- Kept upstream source attribution, copyright notices and GPL-3.0 licence information intact.
- Preserved the Android application ID, signing identity, inherited Java namespace and save compatibility.

The Gallery project at `Projects/eternal-pixel-dungeon` is the canonical pixel-art source. The master Reliquary Sigil render is queued as `epd-brand-sigil-001`; verify its completed status and revision output before treating it as a rendered master. Android vector artwork is the scalable platform fallback.

## Source attribution

Eternal Pixel Dungeon is based on the open-source Estranged Pixel Dungeon codebase, which continues Re-ARranged Pixel Dungeon and Shattered Pixel Dungeon. Preserve all upstream copyright notices and the GPL-3.0 licence. The Android source namespace is deliberately retained to avoid breaking the inherited Java launcher class.
