# RecordManager / RecordCustom / RecordSynch — Synchronization and Recording System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/record.c` (69 functions).
Date: 2026-05-18.

## Summary

`RecordManager` is a **universal serializer** used by Cossacks 3 in three modes simultaneously:

1. **Frozen state snapshots** (object sync) — via the `RecordSynch*` API. Serializes object fields by name or index. Supports delta variants (`TestChanges`) — writes only modified fields.
2. **Arbitrary state machines** (custom serialization) — via `RecordCustomBegin*/End` + a set of Read/Write primitives. Used when serializing SM state, GUI state, or custom structures.
3. **Playable replays** (replay recording) — the same buffers are written to disk as `.osw` files. `RecordPackages*` provides introspection of packet counts and sizes.

This is the exact "binary sync packet" (`EconomyPackage`) known from public documentation (`internals/engine/server_sync_packet_format.md`).

## Architecture

```
DMScriptRoot
  └─ +0x4c  main sub-manager
       └─ +0x6c  RecordManager  ← second hottest access chain (144 usages)
            ├─ +0x118  current write stream (ptr; nil if writing off)
            ├─ +0x130  recordEnabled (bool)
            ├─ +0x131  recordGroupEnabled (bool)
            ├─ +0x132  recordInitializeEnabled (bool)
            └─ +0xf1   gameMode (byte; record/replay/off?)
```

`RecordManager` is the **second most important** sub-manager after the `PathDataThread` pool (358 vs 144 usages in 2-level chains). Understanding this system is critical for a replay parser and for anti-cheat.

## RecordCustom — Arbitrary Typed Serialization

Complete set of primitives (mirrored write/read):

| Type | Write | Read | Size |
|---|---|---|---|
| `Bit` | `WriteBit(value: Boolean)` | `ReadBit` | 1 bit |
| `Boolean` | `WriteBoolean` | `ReadBoolean` | 1 byte |
| `Byte` | `WriteByte` | `ReadByte` | 1 byte |
| `Word` | `WriteWord` | `ReadWord` | 2 bytes |
| `SmallInt` | `WriteSmallInt` | `ReadSmallInt` | 2 bytes signed |
| `Integer` | `WriteInteger` | `ReadInteger` | 4 bytes |
| `Int24` | `WriteInt24` | `ReadInt24` | **3 bytes** — for values fitting in 24 bits |
| `Float` | `WriteFloat` | `ReadFloat` | 4 bytes |
| `PackedFloat` | `WritePackedFloat` | `ReadPackedFloat` | variable — lossy packed float representation |
| `String` | `WriteString` | `ReadString` | variable — length + UTF-8 |
| `ShortString` | `WriteShortString` | `ReadShortString` | variable — Pascal-style ShortString (1-byte length) |
| `Buffer` | `WriteBuffer(buf, size)` | `ReadBuffer` | variable — raw bytes |

**Bit-fields** — a separate mechanism for packing several booleans into a single byte:

- `RecordCustomWriteBeginBitFields()` — open bit-pack
- `RecordCustomWriteBit(value)` — append 1 bit
- `RecordCustomWriteEndBitFields()` — close, align to byte boundary
- Symmetric on read: `BeginReadBitFields` / `ReadBit` / `EndReadBitFields`

**Write contexts (Begin/End):**

| Begin Function | Context |
|---|---|
| `RecordCustomBegin(state: String)` | Current SM state |
| `RecordCustomBeginGUI(state: String)` | GUI SM state |
| `RecordCustomBeginMap(state: String)` | Map SM state |
| `RecordCustomBeginStateMachine(handle, state)` | Specific SM by handle |
| `RecordCustomBeginTagObject(...)` | GameObject (`taghandle`) — the largest, 198-byte body, 7 callees. Serializes the entire object. |
| `RecordCustomEnd()` | Close current context |

`RecordCustomBeginTagObject` is the largest and most complex entry point. Most likely, **this is the primary mechanism by which Cossacks serializes unit state** for network sync and replay snapshots.

**Size diagnostics:**

- `RecordCustomGetReadPackageSize(): Integer`
- `RecordCustomGetWritePackageSize(): Integer`

## RecordSynch — Synced Object-State Mirror

A **higher-level** API: instead of explicit typed Read/Write calls, it serializes variables by name or index from the current SM.

**Begin / End:**

- `RecordSynchBegin()` / `End()` — current SM
- `RecordSynchBeginByHandle(handle, ...)` — SM by handle. **135-byte body, 6 callees** — the most complex
- `RecordSynchBeginGUI(state)` — GUI
- `RecordSynchBeginMAP(state)` — Map
- `RecordSynchState(state)` — switch state mid-sync

**Field registration** (for delta sync):

- `RecordSynchIntRegister(name, ...)`
- `RecordSynchFloatRegister(name, ...)`
- `RecordSynchStringRegister(name, ...)`

**Stack-based value passing** (push-pull via stack):

| Function | Semantics |
|---|---|
| `RecordSynchStackIntByIndex(ind, value)` | Push int by index onto the sync stack |
| `RecordSynchStackIntByIndexTestChanges(ind, value)` | Same, but **mark dirty** and transmit only if changed |
| `RecordSynchStackIntByName(name, value)` | Push by name |
| `RecordSynchStackIntByNameTestChanges(name, value)` | + dirty check |
| `RecordSynchStackFloat/String*` | Equivalents for Float / String |

**`TestChanges` variants** implement **delta-encoding**: a value is written to the stream only if it differs from the previous value. This saves bandwidth on fields that rarely change (player name, nation, etc.).

This is how Cossacks 3 keeps sync packet sizes reasonable even for thousands of units simultaneously: most fields do not change between ticks, and `TestChanges` skips writing them.

## Replay Introspection

| Function | Description |
|---|---|
| `RecordPackagesCount(): Integer` | Number of accumulated packets |
| `RecordPackagesCursor(): Integer` | Current position in stream |
| `RecordPackagesSize(ind, ...): Integer` | Size of the Nth packet |
| `RecordPackagesTotalSize(): Integer` | Sum of sizes of all packets |

Thus `RecordManager` **holds a buffer of all packets** in memory, and these getters allow inspecting what has accumulated. A replay file (`.osw`) is probably a dump of this buffer to disk.

## Recording Controls

- `GetRecordEnabled / SetRecordEnabled(bool)` — global switch
- `GetRecordGroupEnabled / SetRecordGroupEnabled(bool)` — recording for groups
- `GetRecordInitializeEnabled / SetRecordInitializeEnabled(bool)` — recording for the match init phase
- `GetRecordManagerGameMode(): Integer` — current mode (3 values, not yet decoded: likely `none=0`, `record=1`, `replay=2`)
- `ClearRecordManager()` — full buffer clear

## Implications for Desync Investigation and Replays

1. **A replay parser** must know the **exact formats** of Read/Write primitives. From function names and body sizes we can determine:
   - `Int24` — 3 bytes (notable non-standard width)
   - `PackedFloat` — variable/packed byte count (lossy)
   - `BitFields` — aligned to byte boundary on `End`
2. **`RecordCustomBeginTagObject`** — main entry point for unit serialization. Detailed decompilation will yield the layout of all `TGameObject` fields sent over the network.
3. **`RecordSynch*TestChanges`** — this is **the exact delta-sync** hypothesized from public reverse-engineering work, now confirmed at the binary level.
4. **`gameMode` byte** at `+0xf1` — runtime flag switching recording between record, replay, and off. If `gameMode` differs between two clients during sync, that signals a deeper issue (e.g., one in replay mode and one in a normal game).

## `PackedFloat` Format — Uncovered

`RecordCustomWritePackedFloat(value, minfloat, maxfloat)` via `_Stream_WritePackedFloat` (`0x005b46e0`):

```c
normalized = (value - min) / (max - min);   // in [0, 1]
if (normalized > 1.0) normalized = 1.0;
if (normalized < 0.0) normalized = 0.0;
uint16_repr = float_to_uint16(normalized);  // via FUN_004a6a5c, ~ uint16(x * 65535)
WriteBytes(stream, &uint16_repr, 2);
```

So **`PackedFloat` = 2 bytes `uint16`**, representing `value` in `[min, max]` with ~16 bits of precision. Used in network sync for fields that do not need full 32-bit precision (angles, fractions, normalized values).

**Decoding in a replay parser:**
```python
raw = read_uint16_le(stream)
value = minfloat + (raw / 65535.0) * (maxfloat - minfloat)
```

**Important subtlety:** `min`/`max` **are not written to the stream** — they are **implied** by context. Each call site supplies its own `min`/`max` constants. Therefore, parsing a specific `PackedFloat` field requires **knowing its semantic range**, determined by whichever `RecordCustomWritePackedFloat` call wrote it. The parser needs a mapping "field X in state Y -> min=N, max=M."

Internal representation in `RecordManager`:
- `+0x118` = current **write** stream pointer
- `+0x128` = current **read** stream pointer (separate from write)

## Open Questions

1. **Exact behavior of `FUN_004a6a5c`** (`float -> uint16` conversion) — needed for bit-perfect reproduction. Most likely `int(x * 65535 + 0.5)` or similar rounding; needs empirical verification.
2. **Decompile `RecordCustomBeginTagObject`** (`0x685c6c`, 198 bytes, 7 callees) — to get the list of `TGameObject` fields transmitted over the network.
3. **Decompile `FUN_005b4760`/`FUN_005b468c`/...** (RTL/stream internals around `0x5b4xxx`) — implementation of Read/Write primitives at the buffer-streamer level. Likely reveals alignment, byte order, and exact `PackedFloat` semantics.
4. **What is `+0x114` or similar (read stream)?** All `Write*` calls use `+0x118` (write stream). `Read*` calls should use another pointer — needs confirmation.
5. **Where does `RecordPackagesCount` come from?** It represents an in-memory packet queue; need to understand how packets are created and flushed to disk.

## Cross-References

- Public `internals/engine/server_sync_packet_format.md` — prior knowledge of packet format from open sources, now confirmed by decompilation.
- Public `internals/data/replay_format.md` — `.osw` file format, now understood at its origin (`RecordManager` buffer).
- `findings/systems/state_machine.md` — `RecordCustom` uses SM as context (`Begin(state: String)`).
- `findings/meta/struct_layouts.md` — `+0x4c -> +0x6c` is the `RecordManager` chain.
