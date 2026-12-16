# Frozen-Game Glitch — Hypothesis + Investigation Roadmap

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Symptom in players' words (see original description in backlog):

> "At some almost random moment everything goes haywire: the picture
> freezes for 1–25 seconds (depending on PC specs), unfreezes for ~1/3 of
> a second, and repeats in a loop. During that brief unfreeze, sometimes
> the camera looks down at the game and units as if from ISS altitude, and
> on the very next frame it is back to normal height. Sometimes after 5–25
> cycles it recovers; sometimes it seems caused by a specific player — right
> after the lag spike it says player 'name' lost connection, and then
> everything runs smoothly again."

Status: **unverified via RE** (runtime profiling unavailable), but there
is an architecturally grounded hypothesis.

## Primary Hypothesis: One-Sided Sync-Wait Timeout

Scenario:

1. The host maintains a deterministic server tick.
2. One client (slow CPU, transient network blip, or RAM pressure)
   **fails to process a sync packet in time** for the next server tick.
3. The host **waits for an ack from that client** before sending the next
   broadcast — because server-authoritative mode requires ALL clients to
   stay on the same tick.
4. All other clients freeze as well (the host sends them nothing).
5. After `N` seconds of timeout (config-dependent — typically 5–25 sec),
   the host either:
   - **receives the client's response** and resumes (unfreezes for ~0.3 s) →
     the cycle repeats (that client is chronically falling behind);
   - or **kicks the client** with "name lost connection" → simulation
     proceeds smoothly without them.

This picture matches the player's report exactly: "unfreezes for 1/3 sec
cyclically" = the lagging client briefly catches up several times → "after
5–25 lag cycles it reports N lost connection" = timeout tripped and kicked
them.

### Indirect Confirmations

- `decompiled/lan/_misc.c` contains `LanKillClient` (`0x006840e4`) — the
  exact "forceful disconnect" function, almost certainly invoked by the
  server after timeout.
- In `findings/systems/threading_model.md` we noted that
  `TConnectionWorkerThread` is per-client. If a client's thread on the
  host fails to process incoming client input in time, sync stalls.
- In `findings/systems/collision_and_cadencer.md`, the cadencer has a
  re-entry guard (`+0x90 reentry_depth`) and cap (`+0x60 max_step`) —
  the cadencer tries to self-throttle, but that does not help when the
  stall is on the network side.

## Hypothesis for the "Camera from ISS Altitude"

Symptom: for a single frame during a freeze, the camera renders as if from
extreme altitude, and the next frame is back to normal height.

Possible mechanisms:

### A. Camera Target Invalidated During Freeze

If the camera tracks a unit (follow-camera mode) and that unit stops
receiving updates (because simulation is paused), its **target position**
may drift outside the expected range, causing the camera to snap toward a
default position.

### B. Frustum Culling Reset

While simulation is frozen, the render thread keeps running (it is not
blocked on sync wait). On an empty frame the renderer sees its camera
matrix without applied cadencer updates. Camera distance may fall back to
an elastic default (`SetCameraElasticDistance`).

### C. Single Frame with Stale Projection Matrix

The graphics renderer uses the view matrix computed on the previous frame.
If the cadencer put the frame into an emergency state (`max_step` clamp),
the view matrix may contain stale data from an earlier "zoomed out" state.

**All three are hypotheses.** Exact determination requires a runtime debug
trace.

## Investigation Roadmap

### Step 1 (Lite) — Find the Sync-Wait Timeout

Decompile `LanKillClient` and its callers. If an `if (time_since_last_ack > N) kill(client)`
check appears inside, that gives the exact timeout `N` (usually a code
constant or config field).

### Step 2 (Medium) — Find the Wait-Loop in the Server Cycle

Decompile the main server tick — somewhere there should be a
`while (not all_clients_acked) sleep(1)` loop. Find its entry point and
check which timer drives the timeout.

### Step 3 (Deep) — Trace Cadencer Cycle During a Freeze

Decompile `_TCadencer_Progress` (`0x0050b090`, already named) paying close
attention to the `reentry_depth > 0` branch — what does the cadencer do if
re-entered during an in-progress tick? Most likely nothing (just `return`).
On a client that means a frame renders without fresh server inputs → the
camera can land in a weird state.

### Step 4 (Deep) — Camera State During a Freeze

Locate where camera distance is saved/restored. If there is a fallback
distance (e.g. "max zoom out" on target loss), that explains the "ISS view."

## What Players Can Do

- **On weak client PCs** — ask the host to reduce tick rate (if an option
  exists). A lower tick rate gives more time between server broadcasts and
  reduces the chance of falling behind.
- **If someone constantly stalls the match** — switch host to a stronger
  player, or ask the slow client to lower graphics settings (freeing CPU
  for sync processing).
- **Exclude `cossacks.exe` from antivirus** — AV scanners often inspect
  network traffic, adding 10–50 ms to packet handling.

## What Could Be Done with a Mod

Nothing substantial without an engine patch:
- Changing the timeout requires patching a constant in `cossacks.exe`.
- Changing wait-loop logic requires patching `cossacks.exe`.
- Best mod-level workaround: script-side **rate limiting** on expensive
  operations (bulk production orders, upgrades) — shrinks sync packet size
  and reduces stall probability.

## Cross-References

- `systems/threading_model.md` §"`TConnectionWorkerThread`" — per-connection
  workers
- `systems/collision_and_cadencer.md` §"`TCadencer.Progress`" — main thread
  cycle + re-entry guard
- `systems/desync_sources.md` §F — packet drops
- `meta/global_state.md` §2 — `submanager.+0x6c.+0x118 = write_stream`
  (where sync packets are written)
