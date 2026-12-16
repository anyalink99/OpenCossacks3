# Cadencer + Collision: "Quantum Tunneling"

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: analyzed 2026-05-18 as part of closing 3 topics on load/collision/pathing.

## Summary

Units in C3 "pass right through" obstacles on weak machines. This is
**not a visual artifact and not a random glitch**, but a structural
consequence of two architectural decisions:

1. **`SetGameObjectPositionByHandle` writes position unconditionally** —
   there is no pre-collision check. Vtable hooks fire AFTER the write (they
   only react to what already happened).
2. **`dt` for per-unit `Progress`** is `cadencer.+0xc0`. On a weak PC,
   more real time elapses between ticks, `dt` grows, and
   `pos += dir * speed * dt` produces a large step — potentially larger
   than an obstacle's collision radius.

The cadencer **does have protection** via fixed-substep mode + `max_step`
clamping, but these parameters are **script-controlled** and not active by
default in all modes.

## `TCadencer` — Main Per-Tick Driver

Located at `*(DMScriptRoot + 0x4c) + 0x70`. Driven by `_TCadencer_Progress`
(`FUN_0050b090`, 1435 bytes).

### Layout (`/Cossacks/TCadencer`, partial, `0x180` bytes)

| Offset | Type | Name | Meaning |
|---:|---|---|---|
| `+0x30` | `TList*` | `listeners_list` | Subscribers (NOT units — managers) |
| `+0x38` | `double` | `time_multiplier` | Game speed multiplier |
| `+0x44` | `int` | `sleep_length_ms` | `Sleep(ms)` between ticks |
| `+0x48` | `byte` | `mode_byte` | `1` = fixed substep mode |
| `+0x60` | `double` | `max_step` | Cap on `dt` (anti-spiral-of-death) |
| `+0x70` | `double` | `fixed_substep` | When `mode_byte=1`, `dt` equals this |
| `+0x90` | `int` | `reentry_depth` | Re-entry guard |
| `+0xa0` | `int64` | `tick_counter` | Increments every tick |
| `+0xc0` | `double` | `current_dt` | **THE deltaTime** for the current tick |
| `+0xc8` | `double` | `accumulated_time` | Game seconds since match start |
| `+0xd0` | `int` | `fixed_n_substeps` | If `>0`, `dt = (1/N) * default_step` |

### Per-Frame Algorithm (`_TCadencer_Progress`)

```text
elapsed = now - last_time
elapsed *= time_multiplier             # game-speed

if fixed_n_substeps > 0:
    dt = default_step / N              # small fixed step
else:
    dt = elapsed                       # raw step

if 0 < max_step < dt:                  # CAP
    dt = max_step                      # discard "excess" time
    # accumulated_time does not catch up to real time → world slow-mo on hitch

for substep in (while elapsed >= dt):
    for listener in listeners_list:
        listener.Progress(dt, accumulated_time)
    accumulated_time += dt
    elapsed -= dt
```

**Key observations:**

1. **Subticks** update listeners multiple times in a single frame (when `dt`
   is small and `elapsed` is large). This is proper behavior protecting
   against tunneling at high `dt`.
2. **The `max_step` cap** **discards time** on a hitch. On a weak PC,
   game-time runs slower than real-time. This absorbs spikes, but **does not
   prevent overshoot on the first tick after the cap** — because `dt` is
   set to the cap itself, which may not be very small.
3. **Listeners are NOT units.** They are managers (sound, particles, AI).
   Units are updated separately (see below).

## Per-Unit `Progress` — Script-Driven

In C3 there is **no "cadencer calls `Progress` on every unit."** Instead,
the cadencer ticks managers, one of which is the script runner. A unit's
script explicitly calls inside its state handler:

```pascal
GameObjectDoProgressByHandle(self);
```

Which decompiles to:

```c
void GameObjectDoProgressByHandle(int gohnd) {
  TGameObject *go = ValidateGameObjectHandle(root, gohnd);
  if (go) {
    cadencer = root.+0x4c.+0x70;
    _TCadencer_GetCurrentDelta(cadencer, &dt_struct);   // (dt, accum)
    (**vtable[+0x30])(go, &dt_struct);                  // TGameObject.Progress
  }
}
```

So **`dt` comes from `cadencer.+0xc0`** (that same `double`).

If a script wants its own `dt` value (e.g. half-speed for slow-mo):

```c
void GameObjectDoProgressDeltaByHandle(int gohnd, float delta) {
  go = ValidateGameObjectHandle(root, gohnd);
  if (go) {
    _TCadencer_GetCurrentDelta(cadencer, &dt_struct);
    go.+0x148 = dt_struct.dt_double - delta;            // leftover
    dt_struct.dt_double = delta;                        // override
    (**vtable[+0x30])(go, &dt_struct);
  }
}
```

`go.+0x148` (`leftover_delta`) stores the remainder — either for later
accumulation or to correct drift against the cadencer.

## Main Tunneling Mechanism: `SetGameObjectPositionByHandle`

```c
void SetGameObjectPositionByHandle(int gohnd, float x, float y, float z) {
  go = ValidateGameObjectHandle(root, gohnd);
  if (go) {
    go->transform->position_x = x;            // ← UNCONDITIONAL write
    go->transform->position_y = y;
    go->transform->position_z = z;
    (**vtable[+0xa8])();                      // hook "before notify"
    FUN_004c9f24(go);                         // helper (spatial index?)
    (**vtable[+0xa4])(go, transform);         // hook "after change"
  }
}
```

**No collision check before writing.** Vtable hooks fire AFTER — they can
only **react**:

- `vtable[+0xa8]` — pre-notify (update grid-cell references?)
- `FUN_004c9f24` — not yet analyzed; likely updates the spatial index
  (`TWorldGrid` cell to which this object is attached)
- `vtable[+0xa4]` — post-notify (trigger collision event, spawn particle?)

This is a "trust the caller" pattern. If a script calls
`SetGameObjectPosition(go, x_target, y_target, z_target)` with a large
step, the position genuinely jumps by that step without any raycast
between old and new points.

## Inside `vtable[+0x30]` (`TGameObject.Progress`) — Not Yet Analyzed

This virtual method is the actual unit motion integrator. It reads
`refspeed` (via the animation system → `refspeed.acl`), computes the
direction to the next waypoint, and steps `pos += dir * speed * dt`.

**Hypothesis about tunneling inside the integrator:** just like
`SetGameObjectPosition`, movement via `transform.position_x/y/z` is
unconditional. If the integrator does single-step integration (one step ==
one `dt`), a large `dt` → large step → tunneling.

Possible mitigations inside the integrator (unconfirmed):

1. **Sub-stepping inside `Progress`.** If the integrator itself splits the
   step into N smaller steps, overshoot cannot happen.
2. **Raycast along path.** Before writing the new position, raycast from
   old to new to find the first obstacle.
3. **Snapping to next waypoint:** if a waypoint lies within the step, the
   unit advances past it — usually safe because waypoints are chosen by the
   pathfinder from walkable cells.

Confirming or refuting this requires decompiling
`*(int *)(TGameObject_vtable + 0x30)`. The vtable address is
`PTR_FUN_007c31ac` (see `_System_IsClass` calls using this symbol).

## Collision Data on `TGameObject`

| Offset | Type | Name | Source |
|---:|---|---|---|
| `+0x98` | `ptr` | `collision_data` | `Get*Collision*ByHandle` |
| `+0x98 + 0x28` | byte | collision-detect enable | `GetGameObjectCollisionDetectionByHandle` |
| `+0xa0` | byte | `collision_radius_uses_vector` | `_TGameObject_GetCollisionRadius` |
| `+0xb4` | int | `state_collision_object_handle` | `GetGameObjectStateCollisionObjectByHandle` (what the unit is currently colliding with) |
| `+0x148` | double | `leftover_delta` | `GameObjectDoProgressDeltaByHandle` |
| `+0x19c` | byte | `collision_inertia` | `GetGameObjectCollisionInertiaByHandle` |

**Collision detection is opt-in** (`go.+0x98 + 0x28` boolean flag). A unit
without `collision_detection = true` **physically passes through everything**.
That is intentional for invisible/scripted objects. However, if a script
accidentally disables collision detection on a combat unit, it literally
flies through everything.

## Answer to "Unstable Collision"

**Tunneling in C3 is structural**, not a race condition.

| Condition | Effect |
|---|---|
| Low FPS (weak PC) | Larger `dt` → larger integrator step → can exceed obstacle's `collision_radius` |
| `cadencer.max_step` (`+0x60`) unconfigured or too large | `dt` clamping doesn't help — cap is still high |
| `cadencer.fixed_n_substeps` (`+0xd0`) == 0 | Cadencer runs in variable-`dt` mode (no subticks), raising tunneling chance |
| `cadencer.mode_byte` (`+0x48`) != 1 | Same — no fixed substep |
| Integrator performs no raycast | Large step = instant teleport |
| Collision detection disabled on unit | Tunneling guaranteed |

**Why "weaker PC = more frequent":**
1. On a weak PC a single frame takes 50–100 ms instead of 16 ms.
2. Cadencer passes a large `dt` to per-unit `Progress`.
3. Integrator takes a large step.
4. If the step exceeds an obstacle's collision radius, the unit "passes right through."

On a strong PC, `dt = 16 ms × speed`: infantry `0.96 t/s × 0.016` = **0.015 tiles**
per tick. On a weak PC, `dt = 100 ms` → **0.096 tiles** per tick — still
within limits. But for **fast units** (`fasthorse` `2.88 t/s`):
- 16 ms → `0.046` tiles per tick
- 100 ms → `0.288` tiles per tick
- 200 ms (very weak PC) → `0.576` tiles per tick — **larger than typical collision radius (~0.5)**!

This explains why **cavalry tunnels through units more often than infantry**,
and why it happens more frequently on weak PCs.

## What's Needed for the Final Picture

Next step: decompile `*(int *)(PTR_FUN_007c31ac + 0x30)` (`TGameObject.Progress`)
and check whether it contains:
- raycast `old_pos → new_pos`
- sub-stepping (inner loop over `dt`)
- read-only call to `_World_IsCellWalkable` before `SetPosition`

Until then, the **"structural tunneling" hypothesis** is the most plausible
explanation and matches all user-observed behavior.

## Cross-References

- `findings/systems/pathfinding.md` — pathfinder returns waypoints followed
  by the integrator; walkability predicate is described there too.
- `findings/meta/struct_layouts.md` — `TGameObject` (extended with collision
  fields), `TCadencer` (new).
- `decompiled/cadencer.c` — script-facing wrappers.
- Public `internals/engine/ticks_and_subticks.md` — ticks vs. subticks at
  a behavioral level.
