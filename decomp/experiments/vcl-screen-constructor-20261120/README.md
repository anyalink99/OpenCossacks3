# TScreen Constructor

`Forms.TScreen.Create(AOwner)` is installed from `pascal-vcl-142/Forms.pas`: 342 bytes. Fresh Delphi MAP, full constructor CFGs, ABI, relocations, and replay are verified; the boundary is held by the indexed owner. Writing the two callback bindings `Classes.AddDataModule` and `Classes.RemoveDataModule` is confirmed by replaying the accepted `TScreen.Destroy`. [Proof](proof.json) · [Verifier](verify.py) · [pinned inputs](inputs-sha256.json).

The constructor creates the form, data module, and monitor lists and font objects; previously installed `TScreen.Destroy` frees them. Screen metrics retrieval, monitor enumeration, other methods, and data remain native boundaries of the mixed build. The DC handle is acquired and released inside the constructor. The next step is recovering related methods and testing application startup and shutdown separately.

After modifying the source, use the [full build path](../../recovered/README.md) and test screen creation, fonts, the data module list, and shutdown in an isolated game instance. Source-edit and runtime checks have not yet been run for this batch; byte matching does not confirm behavior of modified source.
