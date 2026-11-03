# Complete object route planning

`TPlanner.Plan(AMode, Context, Flags)` is the complete native entry `007E0D8C`:
10,044 full/indexed Pascal bytes, 2,807 instructions, no outside-index addition.
PlanningProbe is a compile-only MAP host and is never loaded. PlanningChecks
is an owned CPU executable. PlanningProbe is a compile-only MAP host and is never loaded. PlanningChecks
is an owned CPU executable. The recovered EXE installs only this entry. Its existing callers, including the
batch29 default wrapper, reach it through the original native address.

The method installs the temporary planning context, validates/snaps destinations,
recovers targets by worker category, relocates objects, refreshes dirty topology,
groups destinations in first-appearance order and sorts each group by graphical
start zone. It builds shared zone routes, creates per-object paths, trims or
repairs both ends, sets path state and restores context on normal completion.
This completes source recovery of the linked six-body route-planning batch;
it does not complete the movement, topology or save/replay subsystem.

## API, layouts and ownership

`AMode` is the geometric connection/clip mode. `Context` is the temporary native
context selector; `Flags` is the temporary context byte. The topology's `Mode`
remains a distinct field used by filtering and some fallback connections.

Worker, movement, graphic, list, context, parent and zone-group classes describe
borrowed native prefixes. Never allocate/free native objects using these prefix
sizes, copy owning native objects through them or transfer their ownership.
Owned CPU fixtures deliberately allocate separate synthetic classes; they do not
establish the full native allocation sizes. The shared `TTopology`/`TZone` source
and managed `TTrackPoints` descriptors retain their previous verified contracts.

Movement points are16 bytes: flags at0 and a12-byte XYZ position at4. They differ
from topology track points, whose enabled flag is at12. `TGrid` is a packed8-byte
pair. Zone grouping temporarily uses integer count/first-index words at1C/20;
the prefix is not an owning replacement for the larger zone class. The game
binding is a pointer-to-pointer global: two loads, settings at5C, distribution
byte at14. CPU offset/width checks and the independent frame contract check these
boundaries. The288-byte native frame has two unreferenced words at-34/-70; they
remain uninitialized, without filler operations.

Only Plan is installed from this carrier. Source helper bodies are guarded CPU
models or compile-time facades; original native addresses supply list/movement,
geometry, math, lifetime and previously recovered topology/smoothing services in
the EXE. `PlanningModels` defaults toFalse. Tests explicitly opt in and provide a
`PlanningHook`; callback input/view pointers are valid only during that call.
Models and stock/native facade identities receive no source coverage.

## Evidence and supported editing

Run from a configured checkout through the current shared claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-31/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-31/edit_demo.py --storage C:/cossacks-deep/w
```

The verifier freshly reproduces the entire unchanged batch30 chain. It checks
independent index/MAP/closed-CFG bounds, every non-address byte and all address
bindings, the ordinary288-byte frame, prior metadata/runtime descriptors and
native service/data preimages. The separate large ordinary-body bounder uses the
original closed-CFG/address checker unchanged. It rejects SEH, indirect jumps,
external tails, overlaps, unowned gaps, unsupported instructions and invalid
image immediates. Its ownership wrapper requires all10,044 indexed bytes.

580 bounded owned CPU scenarios contain148,370 assertions and71,044 explicit
service-model calls. Independent goldens cover empty/direct paths, explicit or
graphical start positions, target snapping, fallback jitter, zero/matching
category recovery, contiguous destination groups, start-zone order, group counts,
context/flag restoration, an obstructed direct connection followed by visible
end trimming, model opt-in and observed exception state. These are natural-frame
CPU fixtures with callback geometry and synthetic object/list/movement services.
They are not natural gameplay or save/replay compatibility tests.

The owned edit demo changes `HopSearch(StartZone, True)` toFalse in an isolated
project, builds the full EXE, requires only the two flag-setup bytes to change,
and runs revised CPU expectations through the actual edited Plan. This proves
that the caller requests a different expansion policy; native route-generation
behavior with that policy still needs its own behavior tests.

## Remaining boundaries

Hard alternative-route and leading-clip repairs are fully byte-exact source but
are not covered by current CPU fixtures. Natural routing, malformed/NaN data,
missing indices, object lifetime, rendered frames and saves/replays remain
unverified. Preserve native quirks: SearchPoint can remain uninitialized when a
path is too short; the leading clip loop tests AfterGroup rather than its segment
cursor; the head builder uses CurrentZone while extracted storage and smoothing
use StartZone. The method has no finally restoration: an owned throwing Hop
fixture confirms the temporary context survives that exception. Do not silently
repair these behaviors in baseline recovery.

Next development work should cover hard endpoint repair and the movement path
consumer/persistence boundary before claiming this subsystem complete.
