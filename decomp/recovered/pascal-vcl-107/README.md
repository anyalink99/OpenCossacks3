# Original Controls and Graphics Pascal subset

This layer installs 236 complete functions from the original Delphi 7 VCL source:
195 Controls methods/functions and 41 Graphics methods/functions. They cover
12,367 new indexed bytes, including control sizing, anchoring, mouse/window
messages, child traversal, docking helpers, palette operations and image helpers.
The full proved bodies also include 75 outside-index SEH tail bytes, tracked
separately. These counts describe a source increment, not finished UI subsystems.

`Controls.pas` and `Graphics.pas` retain their original declarations, class
layouts, comments, copyright headers and byte content. `upstream.json` records
the official Embarcadero Delphi 7 distribution URL, ISO SHA-256 and source hashes.
The small resource files are existing pinned repository compiler dependencies.
They receive no code credit. The probe retains public class references so that
the compiler emits their VMTs and reachable methods for exact comparison.

The installed inventory is `decomp/experiments/official-vcl-107/api.json`.
Functions outside that inventory remain uninstalled, including upstream ASM,
ambiguous overloads, empty methods, startup and unit initialization. Stock DCU
dependencies remain zero-credit native boundaries. No binary container replaces
the Pascal bodies. Fresh DCUs must be emitted from both original source files.

Installed methods operate on native VCL objects with the original source layouts
and managed lifetime rules. Native VMTs, RTTI, globals, resources and initialization
still own their original state; carrier objects and data are never substituted
as runtime owners. Explicit independently checked import, class, resource and
historical ABI boundaries preserve those dependencies. Future work should recover
their initialization and data ownership, connect already accepted source APIs,
and validate edited behavior; reused accepted functions receive no new credit.

Reproduce the focused proof with
`python decomp/experiments/official-vcl-107/verify.py`. It compiles fresh and checks
whole native/MAP/CFG bodies, managed cleanup, constructor cleanup, relocation
replay, source pins and interval ownership. Archives under `.local/vcl107` retain
the Pascal, DLL, DCUs, MAP and reports. The layer is `official-vcl-107`.

The selected Pascal bodies are editable. Intentional changes to sizing, message
handling or graphics helpers require an edited-image and behavior validation,
since the exact baseline intentionally rejects changed machine code. The parent
handles the aggregate full EXE baseline. No runtime, rendered UI or source-edit
demonstration was run in this clone; those stages remain explicitly pending.
