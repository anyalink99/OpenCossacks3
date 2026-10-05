# Cossacks 3: host minimize multiplayer lag fix

## Summary

When the host minimizes the Cossacks 3 window, the normal world-render traversal stops, but the scene/update traversal continues.

Immediately around the minimize transition, an explicit `TXShadowMap` scene pass can leave the attached `TXSpacePartition` with **full-map active bounds**. While the window is visible this is harmless because a later camera/world render pass narrows the bounds again. When the window is minimized, that later narrowing pass no longer runs, so the full-map bounds remain stale while `TXSpacePartition_Update` continues executing.

The production fix does **not** disable rendering code or forbid full-grid bounds globally. It lets the original explicit pass run, then repairs only the stale full-grid state created at the minimize transition.

---

## Relevant objects

### `TXShadowMap`

Runtime VMT:

```text
VA  0081B028
RVA 0041B028
```

Relevant field:

```text
TXShadowMap + 0x1A4 -> TXSpacePartition
```

### `TXSpacePartition`

Runtime VMT:

```text
VA  0081EE2C
RVA 0041EE2C
```

Relevant fields:

```text
+A4  dimensionX
+A8  dimensionY
+C8  activeMinX
+CC  activeMinY
+D0  activeMaxX
+D4  activeMaxY
```

The bound names above are reverse-engineering names based on observed behavior, not recovered original Delphi symbols.

---

## Normal call flow

There are two important paths: a render/refresh path and an update path.

### Render/refresh path

A normal world frame eventually traverses the scene tree:

```text
OpenGL_RenderScene_004D2140
    -> RenderWorldFrame_004CFFDC
        -> 004D01D5 CALL 004CBD38
            -> TOSWSceneRootObject
                -> child traversal 004CBFB4
                    -> TXRenderTree_005DB610
                        -> TXShadowMap_0081B97C
                            -> TXSpacePartition_RefreshActiveBounds_00827908
```

This path updates the active spatial region from the current world/camera state and normally leaves a relatively small region around the visible area.

Example from a large map:

```text
x = 266..289
y = 257..287

24 x 31 = 744 cells
```

### Update path

Independently, `TXShadowMap` continues updating its children:

```text
TXShadowMap_Update_0081BE68
    -> 0081BE72 CALL 004CBB04
        -> TXSpacePartition_Update_00828264
```

`TXSpacePartition_Update` consumes the bounds already stored in `+C8/+CC/+D0/+D4` and walks that grid region.

This update path continues while the game window is minimized.

---

## What goes wrong on minimize

Another scene pass exists inside the function currently identified as `004D02B4`:

```asm
004D063A  CMP [EBP+param_4],0
004D063E  JNZ 004D064C

; default object
004D0642  MOV EAX,[EDI+38]
004D0645  CALL 004CBD38
004D064A  JMP 004D0656

; explicit object
004D064E  MOV EAX,[EBP+param_4]
004D0651  CALL 004CBD38
```

Runtime tracing showed that the explicit call at `004D0651` can run for the tracked `TXShadowMap` during the minimize transition.

That pass can legitimately write exact full-grid bounds:

```text
activeMinX = 0
activeMinY = 0
activeMaxX = dimensionX - 1
activeMaxY = dimensionY - 1
```

For example:

```text
128 x 128 -> 0..127 / 0..127 = 16,384 cells
320 x 320 -> 0..319 / 0..319 = 102,400 cells
```

Full-grid bounds are **not inherently a bug**. They also occur occasionally during normal operation. Normally a later world/camera pass narrows them again.

The minimize failure is the ordering:

```text
1. explicit 004D0651 TXShadowMap pass
       -> bounds become full-grid

2. window becomes minimized
       -> normal SceneRoot / TXRenderTree world-render traversal stops

3. the usual later TXShadowMap refresh no longer runs
       -> bounds are never narrowed again

4. TXShadowMap_Update / TXSpacePartition_Update continue
       -> the stale full-grid region is repeatedly processed
```

On the tested `320 x 320` partition, a normal narrow `TXSpacePartition_Update` was roughly a few tenths of a millisecond, while isolated full-grid passes reached tens of milliseconds. The original bug turned that expensive full-grid state from a temporary condition into a persistent one.

The exact final mechanism by which this host-side workload produces the multiplayer world-sync stalls was not fully reconstructed, but the stale full-grid state was isolated experimentally and repairing it removed the observed client lag in repeated multiplayer tests.

---

## Production fix

The production fix wraps **only the explicit call at `004D0651`**.

Patch site:

```text
VA:             004D0651
RVA:            000D0651
expected bytes: E8 E2 B6 FF FF
original target: 004CBD38
```

The original call always executes. This is important because NOPing `004D0651` was tested and broke minimap content.

### Before the original call

The wrapper:

1. verifies that `EAX` is a `TXShadowMap` by checking its runtime VMT;
2. reads `TXShadowMap + 0x1A4`;
3. verifies that the attached object is a `TXSpacePartition`;
4. reads the partition dimensions and current bounds;
5. remembers the current bounds only if they are valid and not already full-grid.

### After the original call

The wrapper restores the previous narrow bounds only when all safety conditions hold:

- the game window is minimized;
- the scene object was a verified `TXShadowMap`;
- the same `TXSpacePartition` is still attached;
- dimensions did not change;
- the post-call bounds are **exactly** full-grid;
- a valid narrow restore candidate exists.

Conceptually:

```text
before 004D0651:
    bounds = 266/257/289/287

original 004D0651 pass:
    bounds = 0/0/319/319

production fix after the pass, while minimized:
    bounds = 266/257/289/287
```

If any validation fails, the fix does nothing. It must never restore cached bounds into a different ShadowMap, SpacePartition, map size, or game instance.

---

## Optional minimized subtree throttle

A second experimental hook was added at:

```text
VA:             0081BE72
RVA:            0041BE72
expected bytes: E8 8D FC CA FF
original target: 004CBB04
```

This hook can reduce how often the `TXShadowMap` child subtree runs while minimized. It does not throttle the global game cadencer, networking, or simulation.

The important later A/B result is that the multiplayer bug also appears fixed with:

```ini
[Fixes]
MinimizedHostLag=1
MinimizedShadowHz=0
```

That means the best current interpretation is:

```text
stale full-grid bounds repair = correctness fix
minimized child throttle      = optional CPU optimization
```

Therefore the throttle should not be considered necessary to explain or fix the original multiplayer bug unless future regression testing shows otherwise.

---

## Why several tempting fixes are wrong

The investigation tested and rejected these approaches as the primary fix:

- forcing `Application.Active = true`;
- NOPing the VCL `WaitMessage` path;
- forcing `IsIconic` to return false;
- synthetic `WM_PAINT` or custom GUI wake messages;
- forcing the normal OpenGL render loop to keep running;
- changing the global cadencer timing;
- NOPing `004D0651`;
- globally forbidding full-grid `TXSpacePartition` bounds.

The last two are especially important: `004D0651` is needed for correct minimap rendering, and full-grid bounds are legitimate when they are temporary.

---

## Safety rules for the DLL

The fix is version-specific and should fail closed.

Before installing hooks:

- derive addresses from the loaded EXE base using RVAs;
- validate the expected bytes at every patch site;
- validate object VMTs before reading/writing object fields;
- validate partition dimensions and bounds;
- install multiple patches transactionally and roll back on partial failure;
- restore page protection and flush the instruction cache;
- avoid per-frame production logging.

The production module should remain independent of the heavy reverse-engineering diagnostics.

---

## Current status

Observed acceptance results:

- normal solo rendering remained correct;
- minimap content remained correct;
- repeated minimize/restore cycles showed no visible regression;
- multi-minute host/client tests did not reproduce the original lag;
- the fix also appeared to work with `MinimizedShadowHz=0`, which strongly points to stale bounds repair as the essential fix.

The production implementation lives in the dedicated minimized-host-lag fix module; the old diagnostic instrumentation is not required for normal builds.
