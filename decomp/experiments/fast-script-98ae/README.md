# Exact original GLScene silhouette bounds and matrix stack

The existing GLScene 1.0.0.0714 carrier supplies the base object default
half-extent vector, default silhouette generation, and model-view matrix
stack pop. The selected Pascal functions pass complete source and native
bounds, relocation and replay. The silhouette helper ABI keeps the original
native radius dispatch and index list appends. The model-view stack uses its
existing unmanaged 64-byte matrix array RTTI and Delphi runtime ownership.

The retained radius routine's actual VMT slot differs between the archived
and native base classes. The proved native slot still resolves to the same
selected default dimensions entry. The body and metadata record both slots,
both exact call contracts and the native code hashes. The full native
variable-sized scene and buffer objects retain their existing ownership.

Reproduce with `python decomp/experiments/fast-script-98ae/verify.py` through
shared claim/run. Full-image and edited runtime checks are pending.
