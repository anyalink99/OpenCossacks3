# Disconnect — Why There Is No Rejoin and Why IP Change = GG

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Symptom in a player's words:

> "Disconnects happen for many reasons. Once the connection is lost, it
> can't be restored for that session. IP change = 100% gg."

This is an **architectural reality**, not a simple bug. Below is why it
happens — and why fixing it is non-trivial.

## Causal Architecture

C3 is server-authoritative. The server (host) holds the **full game state** —
all unit positions, production queues, XP, FOW, etc. Clients hold **only a
local copy** kept continuously in sync via server broadcasts.

### What "Losing Connection" Means

1. **The TCP layer breaks** (timeout, network blip, IP change). On the
   server, the `TConnectionWorkerThread` for that client receives EOF /
   `ECONNRESET` / etc. → the connection object is destroyed.
2. The binding between a "player slot" (`pid=N` with color X in the lobby)
   and an "active connection" is tracked on the host. After disconnect,
   that binding is **severed**.
3. The host continues simulating **without that pid**. If a 4-player match
   loses player 3, simulation continues with three; the disconnected player's
   units become neutral / handed to AI / or simply freeze.

## Why Rejoin Is Impossible

### Problem A: Client State Lag

When a client disconnects, its local copy of game state **freezes at the
moment of disconnect**. Meanwhile, the host advances another N ticks.

Rejoining would require:
- Taking a **snapshot** of server state (tens of MB).
- Transmitting it to the reconnecting client (tens of seconds on slow
  networks).
- All other clients **wait** while this happens (server blocked on transfer).
- Client applies the snapshot and signals "ready."
- Host resumes.

This is a **very expensive operation**. GSC evidently decided it was not
worth implementing for a real-time RTS — better for the player to join the
next match.

### Problem B: Identity Binding

After a disconnect, how does the host know *the same player* is trying to
rejoin? Possible options:

- By **player name** — not unique, trivially spoofed.
- By **Steam ID** — reliable, but Steam re-authentication into an active
  match session requires a separate flow.
- By **IP address** — Cossacks 3's original mechanism (LAN era). If the IP
  did not change, recovery is theoretically conceivable.

If the IP **changes** (mobile data switching to Wi-Fi, ISP DHCP rotation),
even IP-based identity fails → the host sees an unknown IP and rejects it.

### Problem C: PID Slot Reserved

After disconnect, the session's `pid` **remains reserved** for that player
(their units, resources, state). Simply opening the slot to a new client
would wipe the old state. Rejoin must **re-attach a new connection to an
existing `pid`** — requiring a remapping API that Cossacks 3 does not
appear to have.

## DWS API Available for Disconnect/Rejoin

(see `decompiled/lan/_misc.c`, `lan/public.c`)

| DWS Function | Purpose |
|---|---|
| `LanKillClient(pid)` | Host forcibly drops player |
| `LanShutdown()` | Server closes session |
| `IsLanGame()` | Check whether in a LAN session |
| `IsLanReady()` | Whether all clients reported ready |
| `LanMyInfoIP()` | Query own IP (shown in lobby) |
| `LanMyInfoSessionID()` | Unique session ID |

**Missing:**
- `LanRejoinClient(pid)` — attach a new connection to an existing slot
- `LanCheckpointState()` — capture snapshot for resend
- `LanResendStateTo(pid)` — resend full state to a client

In short, the **engine API has no concept of rejoin**. This is a
**fundamental limitation**.

## What Would Be Needed for Real Rejoin

### Engine-Level Changes (`cossacks.exe` patch)

1. **Snapshot serializer** — "full game state → buffer" (~50–200 MB in
   large matches).
2. **Snapshot deserializer** — inverse operation.
3. **`LanRejoinClient(pid, new_connection)`** — host-side API.
4. **"Frozen pid" mode** — slot still shown in game UI, inputs ignored,
   `pid` excluded from win-condition checks (otherwise any DC = instant loss).

### Network-Level Changes

1. **TCP keep-alive with long timeout** — give the game 30+ seconds to
   reconnect before permanent kill.
2. **Session ID auth** — on connect, give client `(pid, session_token)`.
   On reconnect, client sends `session_token` → host validates and rebinds
   `pid` to the new connection.
3. **IP-independent identity** — token, not IP.

All of this requires **major engine work**. A mod-level solution is
impossible.

## What Players Can Do Right Now

- **Stable connection** — wired Ethernet instead of Wi-Fi, static IP on
  router.
- **Do not switch networks mid-match** — on a laptop, dropping Wi-Fi and
  falling over to mobile tethering = new IP = GG.
- **Pick the most stable host** (hardware + network) — benefits everyone,
  and avoids host DC killing the entire match.
- **Host migration** (if supported) — apparently absent in C3:
  `LanShutdown` simply tears down the session.

## Investigation Roadmap

If digging deeper into the architecture:

### Step 1 — Find Snapshot/Serialize API

`SaveReplay` / `SaveCustom*` (`UserProfileSaveReplay`,
`UserProfileSaveCustomMap`) already serialize state to a file. The same
mechanism could potentially be reused for snapshot-and-resend. Decompile
`UserProfileSaveCustom*` to understand the format.

### Step 2 — Find the Kill-Client Point

`LanKillClient(pid)` — find where exactly it removes `pid` from the active
list. Could "temporarily freeze" be substituted for "remove"?

### Step 3 — Connection State Machine

`TConnectionWorkerThread.Execute` (`vtable[+4]` at `PTR_FUN_005aa4b4`) —
what does the worker do when the socket closes? Could a grace period be
added before notifying the main thread?

All three steps are deep engine RE, unreachable for practical mod purposes.

## Cross-References

- `systems/threading_model.md` §"`_TConnectionWorkerThread`" — per-connection
  workers
- `systems/replay_storage.md` — snapshot serializer already exists for
  replays and could potentially be reused for rejoin
- `systems/freeze_glitch.md` §"Hypothesis" — sync-wait timeout leads to
  kill via this same mechanism
- `meta/data_globals_registry.md` — global for "list of active connections"
  not yet found, but definitely lives there
