# VCL Pen Handle

32 bytes of `TPen.SetHandle` are included in the build. The direct call from already accepted `DrawAxisLines` confirms the entry. Type `HPen`, the full `DefPenData` record, and the call to `TPen.SetData` resolve the old pen/brush name collision. Fresh MAP, full CFG, and byte-for-byte replay are confirmed. [Bounds](forecast.json) · [Proof](proof.json)

Resource ownership stays in the existing pen manager. After editing, build the [full EXE](../../recovered/README.md) and test assigning a custom handle and freeing the pen on an isolated canvas. This check remains pending.
