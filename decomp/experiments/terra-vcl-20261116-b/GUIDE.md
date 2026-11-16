# Connected Forms, Controls and ComCtrls guide

The original Delphi 7 class declarations, parameter ABI and object ownership remain in force. Native GUI state, window handles, callbacks, resources, initialization and retained named calls remain native; this layer installs no data and transfers no GUI ownership. Remaining native state and initialization need separate ownership recovery and runtime validation.

Under the VA claim, run `python decomp/experiments/terra-vcl-20261116-b/verify.py`. For supported edits, copy the recovered project, edit a selected method in `pascal-vcl-142`, run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`, then exercise the affected GUI scenario with owned assets, process and window. ABI and fixed body constraints apply. Source-edit and runtime verification are pending; the combined checkpoint establishes full-image equality separately.
