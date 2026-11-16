# Auxiliary VCL source133 module guide

This batch installs 11 complete bodies / 1283 new indexed bytes,
plus 16 independently owned bytes outside the fixed index.

The full original Delphi7 source units and class declarations compile in
pascal-vcl-133. api.json names the installed method subset. Original register/stack
ABI, hidden results, managed string lifetimes, class widths and virtual slots
remain unchanged. The methods act on existing native VCL objects and Win32 state;
the carrier does not replace unit initialization or allocate proxy objects.

Previously proved callees are explicit pinned symbol boundaries. New exact
methods remove their corresponding original code dependency from the mixed build.
Native VMTs, RTTI, singleton/global storage, resources, window callbacks, handles,
initialization and unselected routines remain native dependencies. These require
separate ownership/data recovery; unproved callee or mutable-data identities are
left unresolved rather than inferred from candidate operands.

Fresh proof: python decomp/experiments/official-vcl-133/verify.py.
For supported edits, copy the recovered project, change a selected Pascal method,
then run python decomp/decomp.py mixed build --project PROJECT --allow-changes.
Fixed slots require preserved ABI and admissible body/table shape and size.
Exercise the changed GUI/help/dialog behavior in an owned process, asset snapshot
and window context. Source-edit and runtime stages remain pending; byte equality
alone does not demonstrate them. The parent checks the aggregate baseline image.

Next work is independently resolving deferred callees/data and demonstrating a
useful edit and its GUI behavior. This increment does not complete VCL or remove
the original image's data and initialization dependency.
