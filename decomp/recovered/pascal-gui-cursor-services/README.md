# Cursor host and control propagation

Three exact candidate Pascal bodies /85 indexed bytes implement the services below the
recovered cursor Refresh. `TCursorHostView.SetIcon` (`0057C630`) sets the window
cursor and then the host control cursor. `TWindowCursorView.SetCursor` (`0057BB88`)
stores a changed SmallInt and forwards it to its optional control.
`TControlCursorView.SetCursor` (`0048BD40`) stores a changed SmallInt and sends
message `$B00F` with zero WParam/LParam through the native Perform boundary.
This is an **uninstalled source pilot**, with zero accepted credit. Exact proofs
and the baseline source CPU fixture passed; the full build/edit route was interrupted
and its retry encountered a leftover cache lock. It has not passed.
Aliased window/host controls preserve call order and suppress redundant baseline
notifications. No ownership or input validation is added to the original APIs.

All three types are borrowed native prefixes, not owning classes. Never allocate,
copy, finalize or free them. Their observed prefix sizes are `$38` (host), `$EC`
(window), `$7C` (control); the native objects may be larger. Host Window/Control
must be valid; the window's optional Control may be nil. Cursor values are signed
16-bit, including -32768 and32767. Native constructors and object lifetimes remain
outside this increment. The Perform anchor is not installed or credited.

## Boundaries and next step

The prepared fixed-address call from `gui-cursor-scalars` Refresh's SetIcon binding
would reach these recovered host/window/control bodies after installation.
The three original service bodies remain in the current full image. The previous
module's frozen evidence describes its earlier boundary state and is unchanged.
This does not give second credit to Refresh or any previously accepted function.
Message dispatch `0048CCF0`, OS/window state, VMT/data, native visibility and
material binding still come from existing services. The short material forwarding
candidate `004CD0F4` was deferred after two strict refusals: D7 omitted the native
ESI save/retention. It remains native and receives no credit. No matcher was relaxed.
The next connected recovery step needs new register-allocation evidence for that
setter or a bounded message-dispatch family; constructors are a separate ownership
task. Graphics/input behavior is not established by these fixtures.

## Build and edit

Use configured recovery Python through the repository shared claim/run workflow:

```powershell
python decomp/experiments/gui-cursor-services/verify.py --draft
```

The verifier uses unchanged strict Pascal/MAP/full-CFG/native ownership and replay
checkers plus deliberate corruptions. The edit demo changes only the control's
comparison from `<>` to `>=`, allowing nondecreasing cursor values and notifying
also on equality. The window policy stays unchanged. The required full baseline
must match the pinned original and the edited image must change only branch byte
`0048BD44` from `74` to `7C`. This route has not passed yet. The normal source
retains the baseline policy. Install, complete this edit route and freeze final
evidence before adding the pilot to the accepted ledger.

The passed baseline source CPU fixture exercises25 control pairs,50 window cases and
100 host cases:175 calls, signed extrema, nil child controls, aliased/distinct
controls, actual field layouts, exact message arguments/order and unchanged bytes.
Only native Perform is modeled. Neither full mapped images nor PE entry, native
allocations, user input or rendering are executed. This is a source pilot,
not an independent cursor subsystem. Full source/MAP/compiler/proof archives are
kept under ignored `.local/gui-cursor-services/proof-archive`.
