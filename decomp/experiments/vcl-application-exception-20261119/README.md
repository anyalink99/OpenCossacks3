# VCL Application Exception Dispatch

142 off-index bytes of original `TApplication.HandleException` from `pascal-vcl-142/Forms.pas` are installed into the build. Entry ownership is confirmed by a previously accepted direct call. Fresh MAP, full CFG, ABI, relocation, and byte-exact replay are verified. [Bounds](forecast.json) · [Proofs](proof.json)

A separate compilation project retains `EAbort` so both class checks resolve against real VMTs. The body from `Forms.pas` is installed into the main image; the helper compilation wrapper receives no credit. Class metadata, RTL, and the existing application object retain their owners.

After editing, build the [full EXE](../../recovered/README.md) and test `EAbort`, regular `Exception`, and a custom exception handler in an isolated copy. These scenarios remain pending.
