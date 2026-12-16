# give_resources (archived 2026-05-18, merged into game_settings)

This was the first working community-mod plugin: configurable starting resources
written into `gPlayer[i].setres/res/lanres` via DWS `EvaluateCodeThread` at the
start of every match.

**Merged into [`plugins/game_settings/`](../../plugins/game_settings/)** as the
`starting_resources = N` field (a single value instead of a separate section).
The logic is identical — just relocated.

Architectural rationale: "50,000 at start" is a **game setting** from the
player's perspective, just like "peacetime = 20 minutes" or "balloons = no".
Splitting `give_resources` and `game_settings` was artificial.

This file is retained as a reference if a standalone module is ever needed.
