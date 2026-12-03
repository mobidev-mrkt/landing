Local changes to the it-reelsmaker kit (Remotion project in ../reels-remotion, not tracked in git).
`setup.sh` of the webinar-shorts skill copies this folder over `../reels-remotion/src/` after `kit.py new` / `kit.py update`.
Files mirror their paths under `src/`.

- `ReelKit.tsx`
  - EndCard: a long CTA (the 60-character checklist CTA) is broken by meaning into 2–3 lines on their own plates instead
    of being shrunk to ~30 px on one line.
  - MobiDev Brand Book 2026 backdrops: `colors.extra.backdrop` is drawn under the framed video (the glow sits below the
    window, never behind text); `colors.extra.backdrop_cta` under the end card (glow at the top, like the book's CTA slide).
- `kit/scenes/types.ts`, `parts.tsx`, `SceneLayer.tsx`, `Stat.tsx`, `List.tsx` (Brand Book 2026 cards):
  - `colors.extra.card` turns the light overlay card into a dark card (`card`) with white text and a 2 px border in
    `colors.extra.card_border` (Main Green); stat numbers take the accent color; past list items get bordered plates.
  - A scene with `"risk": true` (a problem, mistake, decline or risk) uses `colors.extra.risk` (Main Red #DE7356) for
    its plate, accent and border, with a 10 % red fill, as the book prescribes for negative cards.
