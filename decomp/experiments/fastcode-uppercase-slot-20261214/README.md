# FastcodeUpperCaseIA32 DATA slot and its FastCodeDispatchInit import cell (8 B)

Recovers the final 8 unowned bytes of the `DATA` section:

| VA | File offset | Size | Symbol | Target | Evidence |
| --- | --- | ---: | --- | --- | --- |
| `0x008F2C9C` | `0x4F1E9C` | 4 B | `FastcodeUpperCaseUnit.FastcodeUpperCaseIA32` | `0x0040BCEC` (`RTLAnsiBuffersProbe.UpperCase`) | Fresh Delphi 7 compile (`DCC32.EXE`) + HIGHLOW reloc + installed layer 805 (`RTLAnsiBuffersProbe.UpperCase`) |
| `0x008FC01C` | `0x4FB21C` | 4 B | `GCFastCodeDispatchInit.dep_008F2C9C` | `0x008F2C9C` (`@FastcodeUpperCaseIA32`) | Fresh Delphi 7 compile (`DCC32.EXE`) + HIGHLOW reloc + installed `FastCodeDispatchInit` pinned patch at `0x00417A2A` |

Verification runs a fresh Delphi 7 compile, checks MAP/DATA/HIGHLOW bindings, checks zero overlap against installed chunks and `recovery/accepted.json`, poisons all 8 bytes and restores the exact native image via NASM, and verifies a declaration edit redirects only the slot pointer.

Full EXE checkpoint, source-edit, and in-game runtime checks are pending.
