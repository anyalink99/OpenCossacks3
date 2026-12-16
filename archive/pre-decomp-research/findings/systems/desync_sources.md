# Desync — Catalog of Known Desynchronization Sources

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Summary document: where in the C3 architecture visual or state divergences
between host and clients can originate. Most items are already analyzed in
other findings — here they are **tied together** with their mechanism and
relative frequency.

## Architectural Context

C3 is **server-authoritative**, not lockstep. That is, the host makes
decisions on physics/AI/RNG, and clients receive broadcast updates and
synchronize their state from them. Divergences happen when:

1. Host and client have **different inputs** for the same decision
   (e.g. a different RNG seed).
2. A client's state drifts and **fails to synchronize in time** for the
   next server tick.
3. A message is **dropped** or **arrives late** → the client sees an
   outdated picture longer than intended.

## Desync Sources — Catalog

### A. Race Condition in Pathfinding

**Where:** [`systems/pathfinding.md`](pathfinding.md) §"Key Findings for Desync Investigation"

**Mechanism:** `TPathDataThread` is an asynchronous pool of A* workers. If
the main thread reads a path result BEFORE the worker finishes writing it,
the order of operations depends on the OS scheduler. Across two machines
with different CPUs this produces different timings → different states.

**Engine mitigation:** `PathDataThreadSafeClean()` acts as a barrier. If
scripts query results WITHOUT a barrier, a race condition is real.

**Frequency:** rare (only under a flood of path requests), but a
**guaranteed desync candidate**.

### B. `Random()` in the Wrong Places

**Where:** [`systems/rng_implementation.md`](rng_implementation.md) §7

**Mechanism:** C3 has **four independent seed stores**:
- `System.RandSeed` (`DAT_008f2008`) — used by `Random()`, **not**
  controlled by `SetRandomKey`.
- `RandomKey64` (`DAT_009048d4/d8`) — used by `RandomExt()`, controlled
  by `SetRandomKey`/`SetRandomExtKey64`.
- `MapGenState.seed` — for map generation.
- `GlobalMapGenState.seed` — separate system.

If a **gameplay-critical path** calls `Random()` (instead of `RandomExt`),
its seed (`System.RandSeed`) is **not synchronized across clients** — each
client runs with a locally evolving seed. Any branch driven by `Random()` →
instant desync.

**Suspect callsites:** 30+ callers of `_System_Random` (visible in its
xrefs). Among gameplay-relevant ones: `FUN_007c5594`, `FUN_007c57c4`
(`GameObject` collision/animation?), `FUN_007d496c` (pathfinding area).
**Unverified** — targeted RE of these functions is needed.

**Frequency:** scenario-dependent; forum reports often tie desyncs to
specific actions (building certain units, using abilities) — consistent
with the "`Random()` in gameplay code" hypothesis.

### C. Quantum Tunneling from Variable `dt`

**Where:** [`systems/collision_and_cadencer.md`](collision_and_cadencer.md)

**Mechanism:** On a weak PC, cadencer `dt` grows. `SetGameObjectPosition`
writes coordinates **unconditionally** (no pre-check). A unit "tunnels"
through a collider whenever `speed × dt > collision_radius`. Host and
client with different hardware performance end up with **different
positions** on the same game tick → visual desync.

**Mitigation:** Cadencer cap (`+0x60 max_step`) limits `dt`. However, if
the script does not set the cap (or sets it too high), overshoot remains
possible.

**Frequency:** frequent in mixed-spec lobbies (one player on a 13900K,
another on an i3-7100).

### D. Stale Topology Graph → Different Paths

**Where:** [`systems/pathfinding.md`](pathfinding.md) §"Cause A: Stale Topology Graph"

**Mechanism:** When a building is placed, `TopologyUpdate(bbox)` must
recompute the zone graph. If the script skips calling it, or passes too
small a bbox, the graph becomes inconsistent — the host picks one path
while a client (whose graph updated differently) picks another.

**Frequency:** during mass building placement. Visible in dense construction
moments when units take diverging routes.

### E. Recorder Asymmetry (False Desync)

**Where:** [`reference_replay_recorder_vs_host`](https://github.com/anyalink99/cossacks-3-almanac) (public)

**This is NOT a real desync**, though often mistaken for one: a replay
contains BOTH the recorder's outgoing intents AND server broadcasts. When
watching a replay, different clients appear to "see" different things, which
can be misread as a desync.

In actual multiplayer, clients do NOT see other players' outgoing intents,
only server broadcasts. So this is a **replay analysis artifact**, not a
gameplay bug.

### F. Packet Drops on the UDP/TCP Side

**Where:** [`systems/threading_model.md`](threading_model.md) §"Connection Workers"

**Mechanism:** If `TConnectionWorkerThread` for a specific client falls
behind in processing packets (weak PC → CPU starved → worker cannot drain
network data fast enough), packets pile up in the OS buffer and eventually
get **dropped by the TCP/UDP stack** upon overflow. The client misses a
sync packet and its view falls behind.

**Frequency:** host-side only, and only on a weak host.

### G. Miscellaneous "Scripted Random" via Tables

**Suspected, unverified.** Some units have randomness in their behavior
(e.g. civilian wandering). If their state machine calls `Random()` (classic
Delphi) instead of `RandomExt()`, desync is baked in. This would explain
the classic observation "on my screen the peasant went left, on yours he
went right."

**Where to look:** `lib/unit.script` for each unit class, grep for `random`.

## What Is NOT a Desync Source (Ruled Out)

- **Map generation** — after initial generation (or loading), the map is
  identical for everyone. `MapGenState.seed` is synchronized at match start.
- **Client-side replay parsing** — replays are written locally, not
  transmitted between clients in real time.
- **Host AI decisions** — server-side only; nothing is computed on clients.

## Frequency Ranking (Estimate from RE Observations)

| # | Source | Frequency | Player Action |
|---|---|---|---|
| 1 | **C: quantum tunneling** | very frequent | play on comparable hardware tiers with allies |
| 2 | **D: stale topology** | frequent during mass building | avoid chaining dense buildings together |
| 3 | **F: packet drops** | when host is weak | do not host on weak PCs |
| 4 | **G: scripted `Random()`** | suspected, frequent | avoid vanilla scripts on old mods |
| 5 | **B: `Random()` in hot path** | rare, but fatal | — (engine-level fix needed) |
| 6 | **A: path race** | rare | — (engine-level fix needed) |

## What GSC Would Need to Fix (If Source Were Open)

1. **Replace all `Random()` in gameplay code with `RandomExt()`** — synchronized seed.
2. **Add a barrier before reading path results.**
3. **Continuous collision in the integrator** (raycast from `old_pos` to `new_pos`).
4. **Auto-extend bbox in `TopologyUpdate`** to neighboring zones.
5. **Targeted desync logging** on clients — checksum game state every N ticks, send to host, and on mismatch emit a diff packet.

## Cross-References

- `systems/rng_implementation.md` — details on the 4 seeds
- `systems/threading_model.md` — all 7 `TThread` descendants
- `systems/collision_and_cadencer.md` — quantum tunneling deep-dive
- `systems/pathfinding.md` — stale topology + race conditions
- `systems/record_sync.md` — sync packet format
