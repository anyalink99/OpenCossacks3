# `TBitmap` Pixel Format Query

129 indexed bytes of `Graphics.TBitmap.GetPixelFormat` are installed from editable `Graphics.pas`. Fresh compilation and MAP confirm the source. Full CFG, ABI, relocation, and byte-exact replay are verified. A small Delphi project retains property access and serves as the compiler input. [Bounds](forecast.json) · [Proofs](proof.json)

The previously accepted `GetHandleType` keeps its existing owner. The method reads the DIB header and bitfields via `FImage`. After editing, build the [full EXE](../../recovered/README.md) and test reading `PixelFormat` for a device-dependent bitmap, 15- and 16-bit DIBs, and 32-bit RGB in an isolated copy. These checks remain pending.
