# game_settings plugin

Overrides lobby/match settings that are absent from the stock rated UI
(balloons, peacetime, 18th century start, unit limit, etc.). GSC has not
updated rated settings in a long time — this plugin experimentally overwrites
`gMap.settings.additional.X` fields at match start.

## Config

```ini
[game_settings]
enabled = 1

; All fields: integer or -1 (= do not touch, keep default).
; Applied at match start and re-applied over 30 sec in case the engine
; overwrites them.

balloon          = -1    ; balloons: 0=no, 1=yes
cannons          = -1    ; cannons: 0=no, 1=yes
peacetime        = 30    ; peacetime in game minutes
century18        = -1    ; starting era 18th century: 0=18, 1=17 (?)
capture          = -1    ; building capture: 0/1
marketdip        = -1    ; market/diplomacy: 0/1
teams            = -1    ; team mode: 0/1
limit            = 8000  ; unit limit (500..8000)
gamespeed        = -1
adviserassistant = -1
startingunits    = -1    ; starting peasants (default 18)
```

## Expected compatibility

| Field | Likelihood | Why |
|---|---|---|
| `limit` | high | checked when spawning every new unit |
| `balloon` | medium | checked when attempting to research the upgrade |
| `cannons` | medium | checked when attempting to build an artillery depot |
| `peacetime` | high | counts down per frame, can be reset mid-match |
| `capture`, `marketdip` | high | checked per action |
| `century18` | low | likely checked when creating `TPlayer.cid`, cannot change after start |
| `startingunits` | very low | only used in `CreateStartPointPeasants` prior to match start |

If a field is already read-only by the time `mode == 2` (our trigger), the
override will not take effect; an earlier hook invoked before match init would
be needed.

## Limitations

- **Match-state trigger**: applied when `GetProjectModeInt() == 2`, typically
  ~1-2 sec after match start. Fields read during setup before `mode == 2` are
  missed.
- **Mid-match override**: for reliability, eval is repeated 16 times (1 initial
  + 15 retries) every 2 sec (~30 sec total).
- **Multiplayer**: for rated/custom MP, all players must share the same
  `c3patch.ini` overrides, otherwise desync occurs.

## Examples

**"No balloons, no cannons, 20 min peacetime, 8000 unit limit":**
```ini
[game_settings]
enabled = 1
balloon = 0
cannons = 0
peacetime = 20
limit = 8000
```

**Peacetime only:**
```ini
[game_settings]
enabled = 1
peacetime = 60
```

## Diagnostics

In `C:\Temp\cossacks_inject.log`:
```
[game_settings] config: enabled=1 balloon=0 cannons=0 peacetime=20 ...
[game_settings] script: gMap.settings.additional.balloon := 0; ...
[game_settings] match active, applying overrides (first)
[game_settings] eval returned 1
```

If `eval returned 0`, a field or type does not exist in this build (verify
against `data/scripts/lib/classes.script:58`).

Verify in-game by opening the settings menu (if it displays current settings)
or playing to confirm balloons cannot be researched, peacetime counts down
from the configured value, etc.
