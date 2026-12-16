# AV 0x53C340 — font char-width lookup on nil font handle

**Module**: `cossacks.exe`
**Instruction**: `mov reg, [eax + 0x44]` (`count`) -> `param_1 = nil`
**Bad operand**: `EAX = nil` -> read `[0x44]`
**Triggered by**: GUI text rendering before the font atlas is resolved
**Frequency**: occasional (transient, early after `mode 0 -> 2`)

## Disassembly (Ghidra Pseudocode)

```c
// FUN_0053c340(param_1, param_2)  body=18
undefined4 FUN_0053c340(int param_1, int param_2) {
    if (param_2 < *(int *)(param_1 + 0x44)) {        // ← CRASH if param_1 = 0
        return *(undefined4 *)(*(int *)(param_1 + 0x40) + param_2 * 0x24);
    }
    return 0;
}
```

`param_1` is a `TFont` handle (struct with array pointer at `+0x40` and count at `+0x44`, stride `0x24` bytes per char entry). Callers: `FUN_0053c368`, `FUN_0053c558`, `FUN_0053c8e0`, `FUN_0053cbac`, `FUN_0053d3b8`, `GetGUIFontCharWidth`.

## Diagnosis

`GetGUIFontCharWidth` takes a font handle and char code, returning the character's width in the font atlas. If the handle is `nil`, glyphs have not yet been loaded or the font name has not been resolved.

When this happens for our plugins: one of the visual plugins (`resource_chunks` / `unit_groups` / `hp_bars`) calls `DebugTextWrite(..., 'sans14', ...)` on the very first tick after `mode 0 -> 2`, before `'sans14'` is registered in the GUI font cache. The internal font-by-name lookup returns `nil`, passed into `FUN_0053c340` -> AV.

Same class of bug as AV `0x4A585D` (frustum cull on nil camera state during early ticks) — init race vs polling.

## Workaround in `c3patch`

`g_known_avs[]` entry `{0x0053C340, REG_EAX, ...}` — VEH replaces `EAX` with `g_zero_buf` (256 zero bytes). Then `[EAX+0x44] == 0` (count), condition `param_2 < 0` is false, and the function returns `0`. The caller receives a "zero-width glyph" and continues. Inside the render pass this produces empty/zero width for one glyph on one frame; ~1 frame later the font finishes loading and everything normalizes.

## Alternative Fix (TODO)

Gate initial evaluation in plugins on font readiness:
```pascal
var fnt: Integer = GetGUIFontIndexByName('sans14');
if fnt > 0 then DebugTextWrite(...);
```

Currently plugins do not perform this check — evaluation runs unconditionally. VEH covers the race window.

## Root Cause (Not Found)

Exact font-cache structure, initialization point, and registration timing of `'sans14'` relative to mode transitions have not been traced. The workaround is sufficient to prevent crashes.

## Reproducibility

Occasional: at match start with visual plugins enabled.
