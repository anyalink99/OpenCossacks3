# balance_tweaks plugin

Global multipliers for unit/building stats. Applied at the start of every
match via DWS Eval.

## Config

```ini
[balance_tweaks]
; Enable/disable plugin (1/0). Default 0 - even if the DLL is loaded,
; nothing happens without an explicit enabled=1.
enabled = 1

; All multipliers are Float, default 1.0 (no change).
; Applied as X := X * multiplier (rounded for integer fields).

unit_speed = 2.0    ; unit movement speed (NOT buildings)
buildtime  = 0.5    ; build/production time for everything; 0.5 = 2x faster
hp         = 1.0    ; max HP of units AND buildings
cost       = 1.0    ; cost across all resources for all units/buildings
```

## What changes

Overwrites fields in `gPlayer[i].objbase[j][k]` for all players, all nations,
and all unit/building types:

| `TObjBase` field | Config | Effect |
|---|---|---|
| `speed: Float` | `unit_speed` | Movement speed; units only (`not gObjProp[j][k].bbuilding`) |
| `buildtime: Float` | `buildtime` | Build time (buildings) or training time (units) |
| `maxhp: Integer` | `hp` | Starting max HP on spawn |
| `price[]: Integer` | `cost` | Cost across all 6 resource types |

## Limitations

- **Existing unit instances may not receive bonuses immediately.** The engine
  may cache stats at spawn time. Players start a match with 18 peasants
  already on the map — their speed/HP may stay at default, while newly
  spawned units receive full multipliers.
- **Does not cover damage (earlier version note)** — `weapon[]` is an array of
  `TObjWeapon`, requiring a separate weapon loop.
- **Does not cover upgrade times** — `gPlayer[i].country[j].upgrade[k]` was
  not fully mapped; TODO.
- **Multiplayer**: for rated/custom MP games, all players must run the same
  mod version with identical multipliers, otherwise desync occurs on the first
  diverging tick.
- **Match-state trigger**: applied by polling `GetProjectModeInt() == 2`,
  typically ~1 sec after actual match start.

## Usage examples

**"50,000 start" style — generally accelerated game:**
```ini
[give_resources]
enabled = 1
amount = 50000

[balance_tweaks]
enabled = 1
buildtime = 0.25     ; 4x faster everything
unit_speed = 1.5     ; +50% unit speed
```

**Fast construction only (for tech-tree testing):**
```ini
[balance_tweaks]
enabled = 1
buildtime = 0.1      ; 10x faster
```

**Hardcore mode — slow construction, higher costs:**
```ini
[balance_tweaks]
enabled = 1
buildtime = 2.0      ; twice as slow
cost = 1.5           ; 1.5x more expensive
```

## Diagnostics

`C:\Temp\cossacks_inject.log` should show after startup:
```
[balance_tweaks.dll PROCESS_ATTACH]
[balance_tweaks] config: enabled=1 unit_speed=2 buildtime=0.5 hp=1 cost=1
[balance_tweaks] script: var i, j, k, r: Integer; for i := 0 to ...
[balance_tweaks] match active, applying tweaks
[balance_tweaks] EvaluateCodeThread returned 1
```

If `returned 0` appears, the Pascal snippet failed to compile — meaning a
field or type does not exist in this build (check `data/scripts/lib/classes.script`).
