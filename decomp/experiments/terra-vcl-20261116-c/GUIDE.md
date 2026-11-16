# VCL control guide

Original Delphi 7 class declarations and object ownership remain in force. Native GUI state, handles, callbacks, resources, initialization and named retained calls remain native; this increment installs no data and transfers no GUI ownership. Their recovery and runtime validation remain separate work.

Run `python decomp/experiments/terra-vcl-20261116-c/verify.py` under the VA claim. To edit, copy the recovered project, modify a selected method in `pascal-vcl-142`, run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`, and exercise the affected GUI scenario in an owned process with owned assets and window. Preserve ABI and fixed body constraints. Source-edit and runtime stages are pending; the integrator performs the combined full-image checkpoint.
