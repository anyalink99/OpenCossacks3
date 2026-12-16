# Indy Stack and Global Data Initialization

Five Pascal bodies reproduce 713 EXE bytes. Owners are confirmed by paired startup/shutdown tables of `IdGlobal` and `IdStackWindows` and the virtual constructor slot. Verification links `GStarted` with construction and finalization, the `WSACleanup` slot with entry zero of the Winsock table, and `IdGlobal` arrays and strings with their original types and cleanup routines.

Fresh build, full CFG, construction/cleanup ABI, relocations, and exact replay are verified. Source-edit and behavior tests remain open.
