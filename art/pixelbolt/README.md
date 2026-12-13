# Pixelbolt art prototype

This branch contains an **unvalidated first-pass** Pixelbolt recipe for an original EPD Gravebound Skeleton.

## Run from Termux

From the EPD repository root:

```sh
npx -y pixelbolt@latest validate art/pixelbolt/gravebound-skeleton.pixel.json
npx -y pixelbolt@latest inspect art/pixelbolt/gravebound-skeleton.pixel.json --out /tmp/epd-gravebound-skeleton-inspect.png --native --diagnostics
npx -y pixelbolt@latest render art/pixelbolt/gravebound-skeleton.pixel.json --out /tmp/epd-gravebound-skeleton-render --look
```

Pixelbolt requires Node.js 20 or newer. It is MIT-licensed, has no API key or image-model requirement, and renders locally. The recipe is the editable source; exported PNGs are generated outputs.

Do not integrate this sprite into the game yet. First review it at native size, confirm the transparent background and exact 12 × 15 dimensions, and decide whether the silhouette is good enough to expand into idle, walk, attack and death frames.

## Files

- `gravebound-skeleton.pixel.json`: editable Pixelbolt recipe.
- `gravebound-skeleton.brief.md`: art direction and acceptance checks.

## Status

- [x] Reference study and original art brief.
- [x] Initial recipe authored.
- [ ] Pixelbolt CLI validation.
- [ ] Native-size visual inspection.
- [ ] User approval.
- [ ] Animation and game integration.
