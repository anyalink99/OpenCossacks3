# UxTheme and connected VCL source136 guide

This batch installs 17 complete bodies / 1983 new indexed bytes,
plus 14 independently owned bytes outside the fixed index.

The full original Delphi7 UxTheme, SyncObjs and connected VCL declarations compile
in pascal-vcl-136. api.json names the installed subset. Methods preserve register,
stack, hidden-result and stdcall interfaces, complete original classes, Windows
handle conventions, managed lifetimes and synchronization. Dynamic theme exports
retain their original function-pointer prototypes and runtime loading behavior.

Named loader-owned native globals and import cells are explicitly bound using
source declarations, independently named native owners and exact API/data-flow
witnesses. The complete theme-name pointer array is independently identified.
The selected method bodies remove corresponding original-code dependencies from
the mixed build. VMTs, RTTI, globals, resources, lock objects, export pointers,
module handles and unit initialization remain native-owned. Carrier startup is
not installed. Zero-credit data boundaries do not claim reconstructed data.

Fresh proof: python decomp/experiments/official-vcl-136/verify.py.
Supported editing path: copy the recovered project, edit a selected Pascal method,
then python decomp/decomp.py mixed build --project PROJECT --allow-changes.
Fixed slots require preserved ABI and admissible body/table shape and size. Test
the affected themed/unthemed GUI behavior in an owned process, asset snapshot and
window context. Source-edit and runtime stages are pending; exact baseline bytes
do not establish those stages. Parent verification covers the aggregate image.

Remaining steps are independent closure of deferred Graphics/VCL code and data,
then an actual useful edit and its GUI/lifetime test. This increment does not
complete VCL or remove the original image's data and initialization dependency.
