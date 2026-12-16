# VCL Forms Window Initialization and Parameters

`TScreen.CreateCursors`, `TApplication.CheckIniChange`, and `InitProcs` totaling 212 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

The cursor table contains 21 resource IDs. `CheckIniChange` uses the message code obtained from registering `TaskbarCreated` and the existing `Screen` instance. `InitProcs` stores the address of an available Win32 function in a typed Forms variable. Ownership of the `Screen` instance, cursors, and loaded module remains with standard VCL and Win32.

After editing, build the [full EXE](../../recovered/README.md). Test system and built-in cursors, format and metrics updates, and startup with available Win32 transparency APIs. These checks are pending.
