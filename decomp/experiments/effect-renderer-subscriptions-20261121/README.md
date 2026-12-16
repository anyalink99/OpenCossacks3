# Visual Effect Manager Lists

This batch recovers the subscription of effect managers to their renderers. When the `Renderer` property changes, the manager unregisters from the previous renderer's list and registers with the new one. Seven types use `TPersistentObjectList` with a membership check; `ParticleFX` uses `TList` and calls `Add` directly. Objects and lists remain owned by the game; `View` structs exist solely to access existing instances.

Static setter addresses, `Renderer` types, and field offsets are proven via Delphi RTTI. Registration handler identities are verified via both call targets from each corresponding setter. `Add`/`Remove` reuse previously accepted list methods, and `IndexOf` is additionally bound from the accepted `Remove`. The recovered code is editable in `EffectRenderers.pas`; use `verify.py` in this directory for fresh Delphi/MAP/CFG/replay verification. Property-change scenarios in the full EXE await behavioral verification.
