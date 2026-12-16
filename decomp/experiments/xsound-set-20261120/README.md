# Modifying XSound Sound Source Parameters

Eleven methods modify parameters of a borrowed sound source and forward two radii to the sphere: 297 unique bytes. [Proof](proof.json) verifies RTTI of source and target properties, parameter ABI, full CFG, relocations, and replay. `GetSource`, all 11 target source methods, and `TOSWSphere.SetRadius` are already in the accepted ledger; calls target their installed addresses and earn no repeat credit.

`TVolumeView` and `TSourceView` are borrowed views of engine objects. Helper definitions `GetSource`, `SetSphereRadius`, and `TSourceView.Set*` in the carrier exist for the compiler and are not installed; each binding is verified via RTTI and its accepted owner. Object ownership, notifications, and audio engine operations remain behind existing native boundaries. Both radius setters pass the value to both the source and the sphere, matching the original body.

After editing installed methods, update proofs and build the [full EXE](../../recovered/README.md), then verify changing radii and sound parameters in an isolated game instance. Source-edit and runtime checks for this batch have not been run yet. Next step: investigate source lifecycle and other related properties without assuming ownership from a local view.
