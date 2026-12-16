# GLScene Imposter Sampling Settings

This batch installs 184 unique Pascal bytes. `SetCoronas`, `SetSamplingRatioBias`, and `SetSamplesAlphaScale` provide 142 indexed bytes; `StoreSamplingRatioBias` and `StoreSamplesAlphaScale` provide another 42 bytes outside the frozen index.

All five method bodies are preserved from `GLImposter.pas`. `TImposterSamplingView` provides borrowed access to fields of a live `TOSWStaticImposterBuilder`; object construction and destruction remain managed by the native class. RTTI across both builds confirms property types, offsets, setters, and `stored` handlers. The native constructor confirms the neighboring reciprocal-factor field. `NotifyChange` and `Assign` are checked against VMT slots. Exact replay preserves the native `ClampValue` with its two processor branches.

To repeat verification, run `python decomp/experiments/glscene-imposter-sampling-20261122/verify.py`. Verification uses fresh Delphi 7 compilation, full CFG of each body, exact ownership ranges, and relocations. Full checkpoint, source-edit check, and behavioral verification remain open; behavioral testing requires collection assignment, factor clamping, change notification, and serializing non-unit property values.
