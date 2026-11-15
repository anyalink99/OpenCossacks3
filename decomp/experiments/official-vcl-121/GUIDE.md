# Original VCL source expansion121

This batch installs 155 complete bodies / 7669 new indexed bytes,
plus 46 independently owned bytes outside the fixed index.

The installed inventory is `decomp/experiments/official-vcl-121/api.json`;
the editable full original source files are in `pascal-vcl-121`.
This increment covers selected Forms, standard/common controls, dialogs and
connected graphics/window operations. Exact byte coverage does not complete VCL.

Original class layouts, register/stack ABI, managed arguments and hidden results
are retained. Methods act on existing native GUI objects and owned Win32 handles;
resources, globals, VMTs, RTTI, initialization, callbacks and unselected helpers
remain native-owned. Accepted existing code is reused through its installed VA
bindings without repeated source credit. No data ownership is transferred from
the original image, and carrier initialization never replaces native startup.

To reproduce baseline proof, run the experiment verifier under a current claim.
To edit, copy the recovered project, change a selected original Pascal method and
run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`.
Fixed native slots require unchanged ABI and admissible body size/shape. For an
intentional GUI edit, validate that behavior in an owned asset/process window
context; arbitrary object lifetime changes and arbitrary code growth are unsupported.
Source-edit demonstrations, natural GUI interaction and rendered/runtime validation
remain pending. Aggregate full EXE equality is handled by the integrating parent.

Next steps are to close remaining explicit native callees and data initialization
where independent evidence supports them, then demonstrate useful source edits and
natural GUI behavior. Unproved candidates remain uninstalled and uncredited.
