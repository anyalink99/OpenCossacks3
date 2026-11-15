# Exact official Indy Pascal bodies

The original Delphi 7 Indy sources compile with the pinned Delphi toolchain.
The module verifies complete Pascal, MAP, CFG, relocation and replay for the
selected bodies and checks their independent native interval ownership.
The Winsock identity proof checks all 112 original named dispatch tuples,
the resolver's GetProcAddress and slot update path, and the complete slot
initializer. The original shared-stack allocation and class registration
establish the retained global owners.

The changed compiler carrier, Winsock thunks and initialization witnesses
earn zero new source credit. Methods needing additional Delphi exception
profiles or unresolved socket, resource or RTL boundaries remain native.
Reproduce with `python decomp/experiments/fast-script-98ab/verify.py` under a shared
claim. Full-image and behavior verification are separate.
