# XGroup member removal source

`XGroupRemoveRecovered.pas` implements member removal after validating the
index. It clears selected references, unregisters the member from the world
and formation, deletes its list entry, clears its owner, updates weight and
active counts, and records the native time when the active count reaches zero.

All object views are borrowed. Native context, formation, list and reset
methods still own their data and lifetime behavior. This method can now be
edited as Pascal and re-proved; the source edit to full EXE to engine behavior
path remains pending. Run `python decomp/experiments/xgroup-remove-20261116/verify.py`
then the canonical complete EXE and image comparison in `CONTRIBUTING.md`.
