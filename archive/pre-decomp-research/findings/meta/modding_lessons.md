# Modding Lessons (DWS Eval Plugins)

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Collected while developing `native_mods/plugins/*` via the DWS
`EvaluateCodeThread` API. All non-trivial pitfalls are documented here to
avoid stepping on them again in future sessions.

## 1. Running Pascal Code via `EvaluateCodeThread`

**What works:** `EvaluateCodeThread(code: String): Boolean` @
`0x006c4a34` — compiles a Pascal snippet, dispatches it to the
`TDWSScriptEvalThread` worker, and returns a Boolean indicating **compile
+ dispatch success**, not runtime success.

**Key points:**

- The Pascal string is passed as a Delphi `AnsiString` (8-byte header:
  `refcount: Int32, length: Int32`, followed by data + null terminator). From C++,
  pass via `c3::make_delphi_string(c_str)`, which builds the proper header
  with `refcount = -1` (constant string).
- **Returning 1 ≠ successful execution.** If the script crashes at runtime
  (stack overflow, nil deref, out-of-bounds), the thread dies silently with
  no logs. To diagnose, add `Log(...)` calls inside the script and check
  DWS debug output (though we have not yet found how to view it).
- **Stack allocations of large arrays crash the worker.** For example,
  `var grpN: array[0..gc_MaxCountryCount-1, 0..255] of Integer;` is
  16×256 = 4 KB per field; a few of these add up to ~100 KB on the DWS
  worker stack. The worker dies silently (`1` returned from compile,
  no visible effects from the script).
- **Solution for aggregation:** use `gIntegerList` (script-global
  `TIntegerList`, heap-allocated), or `TFloatList` / other collections
  if available. **Do not** declare large `array [..] of T` locally inside
  an evaluated script.
- **`fopen_s` in a DLL crashes on concurrent writes** — `[1.5 lock]`
  Windows CRT defaults to deny-write. Multiple plugins writing in parallel
  cause the second to wait on the first and potentially hang/crash. Use
  `CreateFileA` with `FILE_SHARE_READ|WRITE|DELETE` (see `shared/c3_log.h`).

## 2. Debug-Rendering Native API

Two separate, non-overlapping collections:
- **Lines** in `DAT_008fa4dc` — `DebugDrawLine/Box/Sphere/Clean`
- **Text** in `DAT_008fa4e0` — `DebugTextWrite/Clean/IndexByID/WriteByIndex/Delete`

### Line API

| Native | What It Does | Caching |
|---|---|---|
| `DebugDrawLine(name, x1y1z1, x2y2z2, r,g,b)` | Draws a line in world-space | Same name **does NOT replace**—it **appends** (accumulates). Clean up manually. |
| `DebugDrawBox(name, x,y,z, size, r,g,b)` | 12× `DebugDrawLine` for cube edges | Same. |
| `DebugDrawSphere(name, x,y,z, radius, slices, stacks, r,g,b)` | Wireframe sphere | Same. |
| `DebugDrawClean(name)` | `name=''` → ALL entries. `name='foo'` → matched via `LStrEqu` (exact id). | No prefix match. |

### Text API

| Native | What It Does | Semantics |
|---|---|---|
| `DebugTextWrite(id, font, text, x,y,z, scale, r,g,b,a, align, layout)` | World-space text | **Stock: ADDS** a new entry on every call (even with the same id). With our `c3_debugtext_bridge.h` hook, it becomes REPLACE-by-id (see §6.11). |
| `DebugTextClean(id)` | `id=''` → ALL entries. `id='foo'` → exact match. | No prefix match. |
| `DebugTextIndexByID(id)` | Linear scan: returns index of entry by id, or `-1`. | Useful for our hook. |
| `DebugTextWriteByIndex(idx, id, font, text, ...)` | Updates existing entry in-place. | Does not create a new entry—modifies in-place. |
| `DebugTextDelete(idx)` | Deletes entry by index. | |
| `DebugTextCount` | Returns number of entries. | |
| `DebugTextReadByIndex(idx)` | Reads fields of an existing entry. | |

**Font** — string from the set: `'sans10'..'sans21'`, `'serif12'`.
If the font is not found, it is a silent no-op (see §3 for the full list).
Scale ~`0.03` for subtitle size; `1.0` = huge screen-filling text.
World-space coordinates. Align/layout: `1,1` = centered around `(x,y,z)`.

### Cleanup Strategies — Do NOT Use `Clean('')` When a Second Text Plugin Exists

`DebugTextClean('')` wipes EVERYTHING—including other plugins' entries. If
two text plugins exist and both call `Clean('')` on their ticks, they cause
flicker (alternating wipes).

Strategies (in decreasing order of reliability):

1. **With the `c3_debugtext_bridge` hook installed** (installed by default
   in the host) → each plugin simply calls `DebugTextWrite(id, ...)` with a
   stable id. The hook performs an atomic replace-by-id. No `Clean` needed.
   **Recommended.**

2. **Without the hook** (if a plugin runs outside our host) — per-id
   `DebugTextClean(id); DebugTextWrite(id, ...)` pair. Each plugin erases
   only its own ids (using a prefix convention). Trade-off: between `Clean`
   and `Write` there is a ~1–2 ms window where the entry is physically absent,
   so the render thread can read during that gap and drop a frame, visible as
   slight flickering while moving the camera.

3. **On ACTIVE→INACTIVE transition**, calling `Clean('')` is fine—we are
   exiting to the menu, all plugins also exit and will re-clean themselves
   on the next entry.

For **lines**, similarly: `hp_bars` owns lines. There are no other line
plugins yet, so `DebugDrawClean('')` in `hp_bars` is safe. If more line
plugins are added later, per-id cleanup or a hook analogous to
`c3_debugtext_bridge` will be needed for lines.

## 3. Fonts for `DebugTextWrite`

Font names from `data/scripts/lib/classes.script:4707+`:

```
gc_font_none           → ''                     (empty → draws nothing)
gc_font_default        → 'sans12'
gc_font_default_sans   → 'sans12'
gc_font_default_serif  → 'serif12'
gc_font_sans_10        → 'sans10'
gc_font_sans_11        → 'sans11'
gc_font_sans_12        → 'sans12'
gc_font_sans_13        → 'sans13'
gc_font_sans_14        → 'sans14'
gc_font_sans_15..21    → 'sans15'..'sans21'
```

Pass the string directly to `DebugTextWrite`: `DebugTextWrite('id',
'sans14', ...)`. Passing `''` is a silent no-op.

## 4. Script Fields for Unit Iteration

**All players:**

```pascal
for plInd := 0 to gc_MaxPlayerCount-1 do begin
  var plh: Integer = GetPlayerHandleByIndex(plInd);
  if plh = 0 then continue;
  count := GetPlayerGameObjectsCountByHandle(plh);
  for i := 0 to count-1 do begin
    hnd := GetGameObjectHandleByIndex(i, plh);
    ...
  end;
end;
```

**Single local (UI) player:**

```pascal
myPlHnd := GetPlayerHandleInterfaceIO;
myPlInd := GetPlayerIndexByHandle(myPlHnd);
```

In the **editor**, `GetPlayerHandleInterfaceIO` can return `0` (no
local player). **Iterate all players** if you want your code to work
in the editor as well.

**Filters:**

```pascal
if not GetGameObjectPlayableObjectByHandle(hnd) then continue;
if not GetGameObjectVisibleByHandle(hnd) then continue;
// Only inside camera frustum (for double-click-style grouping):
if not GetGameObjectIsVolumeClippedByHandle(hnd) then continue;
```

**`TObj` fields** (via `pObj := _unit_GetTObj(hnd)`):

```pascal
TObj(pObj).cid      // country (nation) id
TObj(pObj).id       // unit type id within country
TObj(pObj).pl       // player index — owner
TObj(pObj).hp       // current HP
TObj(pObj).squad    // squad index or -1
```

**Stats** (per-player):

```pascal
gPlayer[plInd].objbase[cid][id].maxhp      // max HP on spawn
gPlayer[plInd].objbase[cid][id].buildtime  // build time
gPlayer[plInd].objbase[cid][id].price[r]   // cost for resource r
gPlayer[plInd].objbase[cid][id].weapon[w].damage  // damage of weapon w
gPlayer[plInd].objbase[cid][id].weapon[w].pause   // attack interval
```

**Stats** (global per-type):

```pascal
gObjProp[cid][id].bbuilding       // whether building (true) vs unit (false)
gObjProp[cid][id].vision          // vision radius
gObjProp[cid][id].walkintervalfactor  // anim speed (NOT movement speed!)
```

⚠ `weapon[w]` can be **`nil`** for unused slots or after certain upgrades.
Always check `if weapon[w] <> nil then ...` before accessing its fields.

⚠ `walkintervalfactor` controls **only** walk animation speed, not actual
movement speed. Changing actual movement speed requires another mechanism
(TODO: investigate `refspeed.acl`).

## 5. "Match Active" Trigger

`GetProjectModeInt(): Integer` — reads `submanager.field_0x74`:

| Value | Meaning |
|---|---|
| 0 | `pmNone` (main menu) |
| 1 | `pmEdit` (editor) |
| 2 | `pmRun` (active match OR test-play from editor) |

In the stock editor without test-play, mode = 1. When pressing Test → mode = 2.
In normal Single Player / Multiplayer, mode = 2 once the map is loaded.

For visual overlays (`hp_bars`, `unit_groups`) — `mode IN (1, 2)`.
For game-state mods (`give_resources`, `balance_tweaks`, `peacetime`) —
`mode == 2` (editor is empty without test-play).

## 6. Visual Overlays — Practical Notes

### World-Space Text — Gotchas and Solutions

**Centering**: `DebugTextWrite(id, font, txt, x,y,z, scale, r,g,b,a, align, layout)`.
By default `align=0, layout=0` anchors at left/top; text renders
RIGHT+DOWN from `(x,y,z)`. To center around `(x,y,z)`, pass `align=1, layout=1`.

**Color**: passed as `R,G,B,A` floats in `0..1`. Specific player's color:
- `gMap.players[plInd].color` — integer color index
- `gKeyColor[colorIdx][0..2]` — RGB triplet floats. Bounds-check
  against `gc_MaxColorCount`.

**Shadow for readability**:
- One dark copy slightly offset `(X, -Y, ±Z)` gives a clean subtle outline
  without visual noise. Multi-direction outlines (4–8 copies) look noisy.
- Empirical default: `offset = (0.03, -0.06, -0.06)` — shadow below and
  shifted in depth.
- Call order matters: C3 renders "earlier-on-top"—the first draw call
  ends up HIGHER in final output. So to put the shadow UNDER the text, write
  shadow FIRST, main text SECOND.
- Cleanup: see §2 "Cleanup Strategies". With the `c3_debugtext_bridge` hook,
  just use a stable id with no `Clean` calls.

### DPS Calculation for Different Unit Types

`weapon[w]` fields in `gPlayer[pl].objbase[cid][id].weapon[]`:
- `damage: Integer` — damage per attack
- `pause: Float` — pause between attacks (game seconds). **For melee = 0**
  (timing comes from the `.acl` animation, not from script)

DPS strategy:
1. Try to find a ranged weapon: first with `pause > 0` and `damage > 0` →
   `DPS = damage / pause`
2. If no ranged weapon exists, fall back to `weapon[0]` with `DEFAULT_MELEE_PAUSE`
   (`1.5` sec — reasonable empirical default)
3. **Do not use only `weapon[0]`**: for Polish musketeers,
   `weapon[0]` = bayonet (melee, `pause=0`), `weapon[1]` = musket (ranged) —
   you need the second slot. For grenadiers, `weapon[0]` = musket (ranged) —
   you need the first slot.

```pascal
const DEFAULT_MELEE_PAUSE = 1.5;
var perUnitDps: Float = 0;
var w: Integer; var wp: Pointer;
for w := 0 to gc_obj_MaxWeapon-1 do begin
   wp := gPlayer[plInd].objbase[cid][id].weapon[w];
   if wp = nil then continue;
   if TObjWeapon(wp).damage <= 0 then continue;
   if TObjWeapon(wp).pause <= 0 then continue;  // skip melee when searching for ranged
   perUnitDps := TObjWeapon(wp).damage / TObjWeapon(wp).pause;
   break;
end;
if perUnitDps = 0 then begin  // fallback to melee
   wp := gPlayer[plInd].objbase[cid][id].weapon[0];
   if (wp <> nil) and (TObjWeapon(wp).damage > 0) then
      perUnitDps := TObjWeapon(wp).damage / DEFAULT_MELEE_PAUSE;
end;
```

### Defensive Patterns

A unit can die mid-iteration → `pObj` becomes invalid → access violation.
Guard against this:
```pascal
if hnd = 0 then continue;
pObj := _unit_GetTObj(hnd);
if pObj = nil then continue;
if TObj(pObj).hp <= 0 then continue;  // dying unit
cid := TObj(pObj).cid; id := TObj(pObj).id;
if (cid < 0) or (cid >= gc_MaxCountryCount) then continue;
if (id < 0) or (id >= gc_country_maxmembers) then continue;
```

### DWS Strict `var` Placement — Cannot Auto-Wrap External Scripts

DWS Pascal requires `var` declarations to be **at the start of a scope**.
Specifically: inside a `begin..end` block, placing `var x: Integer;` after
the first statement is a compile error.

Example of how this broke `c3::safe_eval` v1:
```pascal
// user wrote:
gMap.settings.X := 8;
var i: Integer;
for i := ... do ...

// safe_eval v1 auto-wrapped it into:
try begin
  gMap.settings.X := 8;     // statement
  var i: Integer;            // <-- var AFTER statement → compile fail!
  for i := ... do ...
end except ... end
```

`EvaluateCodeThread` returns `1` because **dispatch** to the worker
succeeded—but compilation itself fails silently inside the worker and the
script never executes. Externally it looks like "everything succeeded but
nothing happened."

**Rule**: Do NOT automatically wrap user scripts in extra `begin..end`
or `try..except` blocks. Each plugin should decide for itself where inner
`try/except` is needed. `safe_eval` is now passthrough-only + perf metrics
+ logging on compile failure.

If wrapping is truly required: either preprocess the script (hoist `var`
declarations to the start of the wrapped block), or use procedure-based
wrapping (`procedure Inner; begin ... end; Inner();` — though does that
lose global scope?).

### `try/except` in DWS Pascal — Primary Defense Against Random Crashes

DWS supports Delphi-style `try/except`. **Without it, any uncaught
exception in an evaluated script triggers the game's error dialog "Access
violation at 0x..., read of 0x..." and halts the simulation.**

Wrap all per-unit logic:
```pascal
try
   for ...iterate units... do begin
      try
         ... per-unit work ...
      except end;
   end;
except end;
```

Inner `try` skips a problematic unit and continues with the rest.
Outer `try` protects in case the iteration itself explodes.

**Cost**: exceptions are silently swallowed. For debugging, add
`Log(e.Message)` in the `except` clause (note that `Log()` writes to the
internal DWS log, which is not visible from a C plugin without a pipe
bridge, TODO).

## 6.5. DWS Booleans — Full Evaluation, Not Short-Circuit

By default DWS evaluates **both** operands of `and`/`or`, unlike Delphi
C-style short-circuiting (`and then`/`or else`). This means:

```pascal
// BUG: crashes if wp = nil — second operand still dereferences .damage
if (wp <> nil) and (TObjWeapon(wp).damage > 0) then ...
```

**Rule:** if the right-hand side of `and`/`or` dereferences a pointer field,
do not combine it with a `nil` check in a single `and`. Use nested `if`
statements only:

```pascal
if wp <> nil then
  if TObjWeapon(wp).damage > 0 then
    perUnitDps := TObjWeapon(wp).damage / DEFAULT_MELEE_PAUSE;
```

Or a cascade of `if ... continue` checks (as in the main DPS loop in `unit_groups`).

## 6.7. Vectored Exception Handler to Suppress Engine-Bug Popups

When an engine bug triggers a Delphi-handled AV (Cossacks catches it via
`Application.ShowException` → modal popup that freezes the game until OK is
clicked), we typically cannot patch the engine code directly. Instead, we
can install a **Vectored Exception Handler** in our DLL that runs BEFORE the
Delphi handler and swallows the specific exception.

Pattern (see `native_mods/host/host.cpp` for a live example with
frustum-cull `0x4A585D`):

```cpp
constexpr DWORD64 KNOWN_BUG_ADDR = 0x004A585D;
static float g_safe_buffer[4] = {0,0,0,0};

LONG CALLBACK veh_handler(EXCEPTION_POINTERS *info) {
    auto er = info->ExceptionRecord;
    if (er->ExceptionCode != EXCEPTION_ACCESS_VIOLATION) return EXCEPTION_CONTINUE_SEARCH;
    if ((uintptr_t)er->ExceptionAddress != KNOWN_BUG_ADDR) return EXCEPTION_CONTINUE_SEARCH;
    // Substitute the register with a valid pointer and retry the instruction:
    info->ContextRecord->Esi = (DWORD)(uintptr_t)g_safe_buffer;
    return EXCEPTION_CONTINUE_EXECUTION;
}

// In DllMain DLL_PROCESS_ATTACH:
g_veh_handle = AddVectoredExceptionHandler(/*first=*/1, veh_handler);
// In DLL_PROCESS_DETACH:
RemoveVectoredExceptionHandler(g_veh_handle);
```

Rules:
- **Filter strictly by `ExceptionAddress`** — never suppress "all AVs"
  or we will hide real bugs in our own code.
- **`CONTINUE_EXECUTION` retries the instruction** with the updated context
  — choose a substitution so computation proceeds safely.
- **Do not skip instructions** via `Eip += instr_size` — this leaves FPU/stack
  state inconsistent. Prefer a valid retry with a substituted register.
- **Log only the first occurrence + every N-th** — popups can fire dozens of
  times per second; do not flood the log.
- **Check the decompilation** to see which register holds the bad pointer
  and what constitutes a safe default (usually a zeroed buffer).

When to apply: engine bug whose root cause is unreachable (or has too much
private RE debt), where the exact crash site and register are known.

See `systems/frustum_cull_math.md` §"Workaround v2" for our real case.

## 6.6. Crash Signature `Read of 0x00000030` ≠ `TObjWeapon.damage`

This exact AV signature (`Access violation at 0x004A585D, Read of
0x00000030`) comes from a completely different subsystem — frustum culling.
Full investigation and raw disassembly: see
[`systems/frustum_cull_math.md`](../systems/frustum_cull_math.md).

Brief summary of the difference:
- `0x4A585D` is `fmul dword ptr [esi]` inside `_Plane_SignedDistance`.
  `esi = 0x30` ⇒ the point pointer has constant value `0x30`, not a `nil` deref
  of a weapon struct.
- Triggered on the **first tick** after `GetProjectModeInt() == 2`,
  when the scene has not finished initializing.

**Workaround**: `SETTLE_MS = 2500` ms delay in `hp_bars`/`unit_groups`
after an ACTIVE transition. Empirical, not root-cause — the exact caller
chain cannot be traced statically in Ghidra (all 4 direct callers of
`_Frustum_TestPoint` pass valid `&local_<vec3>`, and there are no obvious
indirect callers via function pointers — requires a runtime debugger).

**Misdiagnosis hazard**: for this same signature, four "fixes" adding `nil`
checks on `weapon[w]`/`maxhp` were made in earlier sessions and solved
nothing. If this AV appears, do not automatically dig into weapon code—check
timing first (fresh ACTIVE transition?).

## 6.8. Env Objects (Trees/Stones/Fields) — Iteration and Access

**Where they live.** Env objects (`leaftree`, `spruce`, `pine`, `oak`, `stones`,
`rocks`, `field`, mines like `minegold`/`minecoal`/`mineiron`) are full
`TObj` instances, but **they do NOT belong to a game player**. Therefore,
iterating `for i := 0 to GetPlayerGameObjectsCountByHandle(plh)-1 do ...`
does NOT return them. (Mines are an exception: they are buildings owned by
the player who built them.)

**Where to find env objects.** Global `gResGrid : array [0..159][0..159] of
TResGridList` — a spatial index with pre-aggregated stats:

```pascal
gResGrid[gx][gy].fResCount[restype]                  // # resources in cell
gResGrid[gx][gy].fWorkerCount[plInd][restype]        // workers per player per restype
gResGrid[gx][gy].GetCount                            // # objects in cell
gResGrid[gx][gy].Get(idx)                            // handle of specific env object
```

`gc_resgrid_size = 4` (tiles per cell), `gc_resgrid_countx = 160`,
`gc_resgrid_county = 160` → 640×640 tile grid (map area).

**Max concurrent attackers** per restype — global constants:

| restype | Constant | Value |
|---|---|---|
| `wood` | `gc_gameplay_resource_maxattackers_wood` | **2** |
| `stone` | `gc_gameplay_resource_maxattackers_stone` | **3** |
| `food` | `gc_gameplay_resource_maxattackers_food` | **3** |
| `none` | `gc_gameplay_resource_maxattackers_none` | 4 |

So the cap for a cluster is `fResCount[type] × maxattackers_type`.

**Per-object access.** If specific fields are needed, call
`_misc_GetObjectArgData(hnd, gc_argenv_res)` — returns a `TRes` pointer:

```pascal
type TRes = record
   baseid: Integer;
   hp: Integer;          // remaining HP
   itype: Integer;       // restype (wood/stone/food)
   radius: Integer;
   worktransorm: Integer;
   timetransormlast: Float;
   resgrid: Integer;
   brised: Boolean;
end;
```

List of "current peasants working this tree" — `gc_argenv_attlist`:
```pascal
pAtt := _misc_GetObjectArgData(hnd, gc_argenv_attlist);
if pAtt <> nil then cur := TIntegerList(pAtt).GetCount;
```

**Note on coordinates for `DebugTextWrite`.** If the text Y position does not
match actual terrain height, the render pass goes haywire in frustum culling
and the text does NOT render (plus gives the VEH work to do). Take Y ONLY
from a real env object: `GetGameObjectPositionYByHandle(hnd) + offset`.
A fixed `y := 5` does not work, even if X/Z are valid.

## 6.9. DWS `var` — NO Statements Between Declarations at Top Level

Top-level `var` declarations in DWS-evaluated scripts must appear in **ONE
contiguous block** without interleaved statements. Otherwise the script
silently fails to execute (compile returns `true`, but execution dies before
the first `Log()`).

**Bad** (silently dies, no error):
```pascal
DebugTextClean('');
var x: Integer;
x := 0;            // <-- statement BETWEEN var declarations
var y: Integer;    // <-- DWS does not handle this
for ...
```

**Good** (`unit_groups` pattern):
```pascal
DebugTextClean('');
gIntegerList.Clear;
const X = 1;
var x, y: Integer;
var p: Pointer;
for ...
```

Statements → `const` → `var` → `for`. Inside `begin...end` blocks, inline
`var` with initializer works (`var z: Integer = 5`), but NOT at top level.

**Diagnostic**: if `safe_eval: SLOW dispatch ...` appears, `compile FAILED`
does NOT appear, and DWS `Log` output is silent, this rule was almost
certainly violated.

## 6.11. `c3_debugtext_bridge` — Atomic Replace-by-ID for `DebugTextWrite`

Hook on `DebugTextWrite (0x6ec710)` in `shared/c3_debugtext_bridge.h`,
installed in the host (`c3patch.dll`) upon injection. Changes semantics:

- **Without hook**: every call ADDS a new entry to `DAT_008fa4e0`, even if
  an entry with that id already exists. Plugins must do a `Clean(id); Write(id)`
  pair, which is race-prone (the render thread can hit the window when the
  entry is missing from the collection).

- **With hook**: the handler first calls `DebugTextIndexByID(id)`. If an
  entry with that id already exists → `DebugTextWriteByIndex(idx, ...)` for
  an in-place update. Otherwise → fall through to the original `DebugTextWrite`
  via trampoline (creates a new entry).

Plugins can call `DebugTextWrite('myid', font, txt, ...)` without a prior
`Clean` and without potential flicker. Same-id calls update the existing
entry atomically (the entry never disappears from the collection, so the
renderer always sees it in some valid state).

This pattern is reusable for other engine natives that need to be made
idempotent. Template in `c3_log_bridge.h` (hook on `Log`); copy-paste and
adjust addresses/signatures.

## 6.10. DWS Evaluated Script — Top-Level `Log()` Does Not Fire If Lower Code Is Invalid

If a script contains a compile-OK-but-runtime-bad construct (such as a
top-level `var`-with-init), even the **very first `Log('start')` statement
does not execute**. It appears DWS performs 2-phase processing (parse → run),
and if runtime-prepare hits a problem, execution never starts at all.

Diagnostic checkpoints like `Log('checkpoint 1')` at the top of the script
only help if the ENTIRE script passed runtime-prepare.

## 7. Cross-References

- `decompiled/debug.c` — `DebugDraw*`/`DebugText*` implementations
- `decompiled/_misc/_misc.c` — `EvaluateCode`/`Thread` implementations
- `native_mods/shared/c3_eval.h` — `make_delphi_string` helper
- `native_mods/shared/c3_log.h` — concurrent-safe `CreateFileA`-based logger
- `native_mods/plugins/hp_bars/` — example line-based per-unit overlay
- `native_mods/plugins/unit_groups/` — example text + aggregation
- `native_mods/plugins/game_settings/` — example lobby override via
  direct globals (`gfloat_peacetime`, `gMap.settings.additional.*`)
