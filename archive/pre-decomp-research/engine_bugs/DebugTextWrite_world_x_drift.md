# `DebugTextWrite` — Text Drift Proportional to World-X (Engine Bug)

**Module**: `cossacks.exe`
**Native**: `DebugTextWrite(id, font, text, x, y, z, scale, r,g,b,a, align, layout)` @ `0x006ec710`
**Symptom**: text screen position shifts away from its anchor proportionally to `world_x` relative to the map center (world `(0, _, 0)`). Symmetric: left half of map -> drifts left, right half -> drifts right.
**Frequency**: always, intrinsic.
**Workaround in `c3patch`**: empirically dialed compensation factor.

## Reproduction

1. Enable any text-overlay plugin using `DebugTextWrite` (e.g., `resource_chunks`, `unit_groups`).
2. Spawn in different parts of the map.
3. Text drifts away from its anchor proportionally to distance from the map center.

Independent of:
- `text_align` / `text_layout` (all combinations of `0`/`1`/`2`)
- `shadow_enabled` (disabling shadow does not help)
- Presence of a unit under the text (text drifts even without a unit)

Does not affect `DebugDrawLine` / `DebugDrawBox` — only `DebugTextWrite`.

## Hypotheses

1. **Camera-relative**: DISPROVEN. If the engine expected camera-relative coordinates, manually subtracting `GetCameraAbsolutePosition` would compensate. Testing showed it made the drift worse (double subtraction).
2. **`text_scale` × `world_x` mixed in projection**: possible, unconfirmed. Drift is constant regardless of scale, though scale changes visual perceptibility.
3. **`DebugTextWrite` is an editor-only API never tested by GSC in match mode**. Confirmed: grepping `data/scripts/` for `DebugTextWrite` gives 0 hits. Most likely the API was written for the editor camera (top-down ortho, no panning), and in a match with a tilted perspective camera the projection skews.

## Empirical Compensation

Pass `world_pos * (1 - drift_factor)` instead of `world_pos` to `DebugTextWrite`:

```pascal
x := GetGameObjectPositionXByHandle(hnd) * (1 - 0.035);
z := GetGameObjectPositionZByHandle(hnd) * (1 - 0.035);
DebugTextWrite(id, 'sans14', text, x, y + height_offset, z, ...);
```

`drift_factor = 0.035` empirically yields ~95% compensation. The exact factor may depend on map / zoom level / FOV — not yet investigated (at standard default zoom in rated matches this value is "good enough").

## Implementation in `c3patch`

`resource_chunks.cpp` and `unit_groups.cpp` expose INI knobs:
```
drift_x = 0.035
drift_z = 0.0
```
Tunable live in a match (INI is re-read every ~1.5 s). If an exact formula is found, update the default in code and here.

## Root Cause (Not Found)

After string/font arguments, `DebugTextWrite` calls `FUN_00890ca4(piVar4[0x11])`, `FUN_00890bbc(piVar4[0x14])`, `FUN_004e9bf0(piVar4[0x2d])` — these consume float args (`x`/`y`/`z`/`scale`/`r`/`g`/`b`/`a`) from the stack. Ghidra decompilation does not show their full bodies cleanly. Finding the exact drift formula requires Pass-2 RE and tracing through the rendering pipeline down to screen-space emission.

See also: `0x53C340_font_charwidth_nil.md`, `0x53D33E_text_layout_wild_ptr.md` — other AVs in the same ~`0x53Cxxx`/`0x53Dxxx` area (font/text layout helpers receiving nil/uninit params on early `mode 0 -> 2` ticks).
