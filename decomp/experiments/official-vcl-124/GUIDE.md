# VCL data-boundary and cleanup extension124

This batch installs 21 complete bodies / 4002 new indexed bytes,
plus 94 independently owned bytes outside the fixed index.

The official-vcl-124 layer uses unchanged original Pascal sources in
pascal-vcl-121. Its exact new method inventory is in
`decomp/experiments/official-vcl-124/api.json`.

The full original types preserve class offsets, register/stack ABI, managed
arguments and exception cleanup. Existing native VCL objects, windows, GUI thread,
resources, handles, globals, RTTI, VMTs and initialization keep their owners.
New explicit version/style/typed-constant/record-RTTI boundaries do not install
source data or replace native initialization. Previously accepted routines resolve
through their installed native addresses and gain no repeated source credit.

Fresh proof: `python decomp/experiments/official-vcl-124/verify.py`.
For an edit, copy the recovered project, change a selected Pascal routine and run
`python decomp/decomp.py mixed build --project PROJECT --allow-changes`.
The fixed-slot backend requires unchanged ABI and admissible body size/shape.
Then validate the intended GUI change in an owned process/assets/window context.
No natural GUI, rendered result, lifetime change or source-edit demonstration was
executed for this byte-preserving increment; those stages remain pending.

The next step is to close remaining native callees, dynamic imports and data
initialization with independent evidence, then demonstrate useful source edits.
This coverage increment does not complete the VCL subsystem or remove its original
image/data dependency. Aggregate image equality is handled by the parent.

Additional boundaries reuse the proved123 locale/lead-byte initializer and its
import cells, complete16-byte ButtonStates, and the independently named ThemeServices
lazy factory. Its112-byte class/VMT and full30-byte allocator/store/access grammar
identify the retained native singleton. Themes.pas is documentary original source,
not installed source in this layer; neither its DCU nor the native state earns credit.
