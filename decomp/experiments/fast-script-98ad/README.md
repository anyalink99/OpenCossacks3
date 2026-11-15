# Exact skeleton and mesh registry lookup continuation

The existing GLScene carrier also supplies the extension lookup, skeleton
frame and collider list getters and clear methods, the bone list getters,
and face group list and material cache traversal. The bodies use verified
common fields of the original native list layouts. The layer uses the native
list allocation and owning APIs.

The retained Delphi AnsiLowerCase identity uses a complete native index
and compiler MAP interval. FindExt retains its full managed string cleanup.
The filename wrapper and recursive bone collection remain native where
dependencies or native class fields differ from this source.

Fresh selected proof via shared claim/run:
`python decomp/experiments/fast-script-98ad/verify.py`.
