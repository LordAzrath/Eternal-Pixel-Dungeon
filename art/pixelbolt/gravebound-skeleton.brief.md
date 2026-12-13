# EPD Gravebound Skeleton — Pixelbolt prototype

## Purpose
First technical/art-direction test for an original Eternal Pixel Dungeon enemy sprite. This is a prototype, not approved final game art.

## Reference study
- Pixel Dungeon's mob sprite convention uses compact, tightly framed sprites. The original and Estranged skeleton sprite code defines a 12 × 15 frame.
- Keep the sprite readable at native size and legible against dark dungeon tiles.
- Study reference projects for proportions and readability only. Do not copy their pixel designs.

## Art direction
- Subject: a Gravebound Skeleton, an early-to-mid dungeon undead guard.
- Canvas: 12 × 15 native pixels, matching the skeleton frame dimensions used by the Estranged code.
- Projection: front-facing, top-down game sprite convention.
- Silhouette landmarks: skull, narrow ribcage/armour mass, separated legs, small shield and broken blade.
- Palette roles: near-black plum outline; warm ivory bone; muted iron; dried-blood rust; restrained red eye accents.
- Light: upper-left, expressed through discrete palette steps; no gradients or anti-aliasing.
- Background: transparent.
- Export scale: 1×; the game handles display scaling.

## Acceptance checks
1. Pixelbolt validates the recipe without errors.
2. PNG is exactly 12 × 15 with transparent background.
3. No anti-aliasing or off-palette colours.
4. Silhouette reads as an undead humanoid at 1×.
5. Shield and blade remain distinguishable at native size.
6. Do not integrate into the game until the rendered preview has been reviewed.

## Current limitations
This first pass is a still sprite only. Idle, walk, attack and death frames are deliberately deferred until the base silhouette is accepted.
