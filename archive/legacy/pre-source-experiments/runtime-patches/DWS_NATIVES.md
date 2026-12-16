# DWS Natives Reference (`c3patch` Surface)

Catalog of DWS engine natives in `cossacks.exe` used by the `c3patch` plugins and host: names, addresses, signatures, and behavioral caveats.

Detailed lessons learned (race conditions, silent worker death, automatic `try/except` wrapping) are archived in `archive/pre-decomp-research/findings/meta/modding_lessons.md`.

Addresses are virtual addresses in `cossacks.exe`. Because ASLR is off and `ImageBase=0x00400000`, static VAs equal runtime virtual addresses and absolute hooks work directly.
Source: `derived/named_functions.json`.

---

## 1. Script Eval / Dispatch

| Native | Address | Signature (Pascal) | Return |
|---|---|---|---|
| `EvaluateCode` | `0x006c4a0c` | `procedure (const code: String)` | — (synchronous, main thread) |
| `EvaluateCodeThread` | `0x006c4a34` | `function (const code: String): Boolean` | `true` = compile+dispatch ok |
| `EvaluateFile` | `0x006c4a20` | `function (const filename: String): Boolean` | — |
| `EvaluateFileThread` | `0x006c4a48` | `function (const filename: String): Boolean` | — |

**Usage in `c3patch`:** `EvaluateCodeThread` only, through `c3::safe_eval(name, script)` ([shared/c3_eval.h](shared/c3_eval.h)).

Gotchas:
- The parameter is a Delphi `AnsiString` with an 8-byte header (`refcount: Int32, length: Int32`). Never pass a raw C string; wrap via `c3::make_delphi_string`.
- Returning `true` only means compilation and dispatch succeeded. **Runtime errors silently kill the worker.** Protection: SEH in `safe_eval` (native AVs) and `try/except` in Pascal (Delphi exceptions).
- Large local arrays cause a stack overflow that silently kills the DWS worker. Use `gIntegerList` or other heap collections instead.

---

## 2. Game State Queries

| Native | Address | Signature | Return |
|---|---|---|---|
| `GetProjectModeInt` | `0x006aa420` | `function: Integer` | `0`=menu, `1`=editor, `2`=match |
| `GetGameTime` | `0x006ac7f4` | `function: Float` | game-seconds since match start |
| `IsLanGame` | `0x00684010` | `function: Boolean` | `true` = multiplayer session |

`GetProjectModeInt` is the main gate for most plugins: tick only when `mode == 2` (match) or `>= 1` (including editor for visual plugins when `run_in_menu` is set in the manifest).

---

## 3. Player / World Object Handles

| Native | Address | Signature |
|---|---|---|
| `GetPlayerHandleByIndex` | `0x006948a0` | `function (idx: Integer): Integer` (`0` = none) |
| `GetPlayerGameObjectsCountByHandle` | `0x00696294` | `function (plhnd: Integer): Integer` |
| `GetGameObjectHandleByIndex` | `0x0064e6b4` | `function (idx: Integer, plhnd: Integer): Integer` |
| `GetGameObjectPositionXByHandle` | `0x006477dc` | `function (hnd: Integer): Float` |
| `GetGameObjectPositionYByHandle` | `0x00646abc` | `function (hnd: Integer): Float` |
| `GetGameObjectPositionZByHandle` | `0x00646aec` | `function (hnd: Integer): Float` |
| `GetGameObjectVisibleByHandle` | `0x0064d718` | `function (hnd: Integer): Boolean` |
| `GetGameObjectIsVolumeClippedByHandle` | `0x00652d30` | `function (hnd: Integer): Boolean` |
| `GetGameObjectPlayableObjectByHandle` | `0x0064ac80` | `function (hnd: Integer): Boolean` |

Canonical unit traversal pattern:

```pascal
for plInd := 0 to gc_MaxPlayerCount-1 do begin
  plh := GetPlayerHandleByIndex(plInd);
  if plh = 0 then continue;
  count := GetPlayerGameObjectsCountByHandle(plh);
  for i := 0 to count-1 do begin
    hnd := GetGameObjectHandleByIndex(i, plh);
    if hnd = 0 then continue;
    // GetGameObjectVisibleByHandle, GetGameObjectPlayableObjectByHandle,
    // _unit_GetTObj(hnd), ...
  end;
end;
```

Gotchas:
- `Playable` filters out decorations, effects, and projectiles.
- `Visible` reflects live/active object visibility, not fog of war.
- `IsVolumeClipped` is frustum culling, unrelated to fog of war.

---

## 4. Debug Visuals

| Native | Address | Signature |
|---|---|---|
| `DebugDrawLine` | `0x006ebda0` | `(id, x1,y1,z1, x2,y2,z2, r,g,b)` |
| `DebugDrawBox` | `0x006ebe80` | `(id, x,y,z, size, r,g,b)` |
| `DebugDrawSphere` | `0x006ec364` | `(id, x,y,z, radius, slices, stacks, r,g,b)` |
| `DebugDrawClean` | `0x006ebd30` | `(id)` — id `''` clears all |
| `DebugTextWrite` | `0x006ec710` | `(id, font, text, x,y,z, scale, r,g,b,a, align, layout)` |
| `DebugTextClean` | `0x006ec824` | `(id)` — id `''` clears all |

Fonts: `'sans10'..'sans21'`, `'serif12'`. Unknown font names silently no-op.

Gotchas:
- Reusing the same `id` **appends** rather than replacing, so call `DebugDrawClean` / `DebugTextClean` each tick.
- `DrawLine` and `TextWrite` use separate collections; `DebugDrawClean('')` does not clear text and vice versa.
- Calling `DebugDrawClean('')` erases lines drawn by other plugins. Use per-plugin ID prefixes.
- `align`/`layout` for text: `1, 1` centers on both axes (see `unit_groups`).
- `scale` for text: `0.03..0.05` is normal subtitle size; `1.0` is huge.

---

## 5. World-State Mutators

| Native | Address | Signature |
|---|---|---|
| `SetFOWEnable` | `0x006b817c` | `procedure (enabled: Boolean)` |

Other state is modified directly through DWS globals (`gbool_peacemode`, `gMap.settings.additional.<field>`, `gPlayer[i].setres[j]`, etc.). See the `game_settings` plugin for examples.

---

## 6. Logging / Strings

| Native | Address | Signature |
|---|---|---|
| `Log` | `0x0060dbd8` | `procedure (msg: String)` |
| `IntToStr` | `0x0060e140` | `function (n: Integer): String` |

`Log` is hooked in [shared/c3_log_bridge.h](shared/c3_log_bridge.h); calls from any DWS script are mirrored into `c3patch.log` with prefix `[dws_log]`, including stock engine `Log()` messages.

---

## 7. DWS Script Globals (Fields, Not Functions)

These do not have separate native function addresses; they are script runtime symbols accessible directly from any `EvaluateCodeThread` snippet.

### Players and Units

```pascal
gPlayer: array [0..gc_MaxPlayerCount-1] of TPlayer
  .res[gc_ResCount]         — current resources
  .setres[gc_ResCount]      — buffered, applied next tick
  .lanres[gc_ResCount]      — LAN-sync copy
  .objbase[cid][id]: TObjBase
    .maxhp                  — Integer
    .buildtime              — Float (game-seconds)
    .weapon[gc_obj_MaxWeapon] — array of TObjWeapon (may be nil)
      .damage               — Integer
      .pause                — Float (game-seconds between strikes)
    .price[gc_ResCount]     — Integer

gMap
  .settings.additional      — balloon/cannons/century18/limit/startingunits
  .players[plInd].color     — index into gKeyColor

gObjProp[cid][id]
  .bbuilding                — Boolean
  .vision                   — Integer (FOW radius, tiles)

gKeyColor[colorIdx]: array[0..2] of Float — RGB 0..1

gProfile
  .bCheatSwitchPlayer / .bCheatPeaceMode / etc. — Boolean
```

### Global Technical Flags

```pascal
gbool_peacemode    : Boolean
gfloat_peacetime   : Float  (game-seconds)
gIntegerList       : TIntegerList  (heap-allocated, safe for aggregation)
```

### Types for Casting Unit Pointers

```pascal
_unit_GetTObj(hnd): Pointer          — script helper
TObj(p)                              — cast Pointer -> TObj record
  .pl                                — player index (Integer)
  .cid                               — country id (Integer, 0..gc_MaxCountryCount-1)
  .id                                — unit type id (Integer, 0..gc_country_maxmembers-1)
  .hp                                — Integer (0 = dead)

TObjWeapon(p)                        — cast Pointer -> weapon record
  .damage, .pause                    — see above
```

---

## 8. DWS Script Constants

| Name | Meaning |
|---|---|
| `gc_MaxPlayerCount` | max player count (8) |
| `gc_MaxCountryCount` | max nation count |
| `gc_country_maxmembers` | max unit IDs per nation |
| `gc_obj_MaxWeapon` | weapon slots per unit |
| `gc_ResCount` | number of resource types |
| `gc_MaxColorCount` | `gKeyColor` palette size |

Avoid hardcoding numeric limits; use `for i := 0 to gc_X-1 do`.

---

## 9. Bounds Checks (Required Before Accessing `gPlayer`/`gObjProp`)

When `hp = 0` or for transient objects, `pl`/`cid`/`id` can be out of range, causing an AV (`Read of 0x00000030`, offset of `.damage`/`.maxhp`). Canonical guard before indexing `gPlayer[pl].objbase[cid][id]` or `gObjProp[cid][id]`:

```pascal
pl  := TObj(pObj).pl;
cid := TObj(pObj).cid;
id  := TObj(pObj).id;
if (pl  < 0) or (pl  >= gc_MaxPlayerCount)     then continue;
if (cid < 0) or (cid >= gc_MaxCountryCount)    then continue;
if (id  < 0) or (id  >= gc_country_maxmembers) then continue;
if TObj(pObj).hp <= 0                          then continue;
```

And for `weapon[w]`:

```pascal
wp := gPlayer[pl].objbase[cid][id].weapon[w];
if wp = nil                       then continue;
if TObjWeapon(wp).damage <= 0     then continue;
if TObjWeapon(wp).pause  <= 0     then continue;
```

**Note: DWS does not short-circuit boolean expressions.** Writing `if (wp <> nil) and (TObjWeapon(wp).damage > 0) then ...` crashes with `Read of 0x00000030` because DWS evaluates both operands of `and`. Always use separate `if ... then continue` guards or nested `if` statements:

```pascal
if wp <> nil then
  if TObjWeapon(wp).damage > 0 then ...
```

Also wrap inner loops in Pascal `try ... except end;` to catch Delphi exceptions (while SEH in `safe_eval` catches native AVs).

---

## 10. Game Parser (Config Tree, Reserved)

| Native | Address | Purpose |
|---|---|---|
| `ParserGetIntValueByKeyByHandle` | `0x006eabd4` | Reads an int from a `.script` tree at runtime |

Declared in `c3_addrs.h` for cases that override config values without `EvaluateCodeThread`.

---

## 11. LAN / Session Management (Reserved)

| Native | Address | Purpose |
|---|---|---|
| `LanShutdown` | `0x006841ec` | Close networking stack |
| `LanTerminateGame` | `0x00685354` | Terminate active match |

Declared for potential GUI actions or disabling cheats in rated sessions.

---

## 12. Not Covered Here

- `Mod*` family (`ModLibrary*`) — runtime mod script hot-reload (unexplored).
- `StateMachineLibrary*` — modifying behavioral state machines (unexplored).
- Animation API (`GetGameObjectAnimation*`) — potential use for visual overlays.
- `_unit_*` script helpers beyond `_unit_GetTObj` — see `data/scripts/lib/unit.inc/`.

---

## Sources

- Native addresses: `derived/named_functions.json`.
- Signatures and semantics: `data/scripts/lib/classes.script`, `data/scripts/lib/unit.inc/*`, decompiler analysis.
- Behavioral caveats: `archive/pre-decomp-research/findings/meta/modding_lessons.md`.
- Reference Pascal patterns: [plugins/unit_groups/unit_groups.cpp](plugins/unit_groups/unit_groups.cpp), [plugins/hp_bars/hp_bars.cpp](plugins/hp_bars/hp_bars.cpp).
