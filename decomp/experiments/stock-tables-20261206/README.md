# Two Delphi Tables in the Full EXE

The full build also uses Borland C++ 5.0 for zlib and C++Builder 6 for JPEG. Paths, pinned versions, and setup are documented in [CONTRIBUTING.md](../../../CONTRIBUTING.md). From the root of a prepared checkout:

```powershell
& .\.local\recovery-venv\Scripts\python.exe tools/build_cossacks.py
```

The command extracts declarations from standard `Variants.pas` and `Controls.pas`, preserving expressions and `TImeMode`. Delphi 7 compiles them into a separate DLL. Names in the MAP `DATA` segment and two exported address functions independently point to the same tables. The following intervals enter the project:

| Declaration | Game VA | File offset | Table slice |
| --- | --- | --- | --- |
| `Variants._VarFromInt.CRangeToType` | `008F2FF0` | `004F21F0` | four `TVarType` entries, indices −4…−1 |
| `Controls.SetImeMode.ModeMap` | `008F3F84` | `004F3184` | eight `Byte` entries, indices `imSAlpha..imHanguel` |

In the first reader, a signed index selects a word relative to `008F2FF8`. The second reads a byte relative to `008F3F80` starting at ordinal 4. Both address constants carry PE relocations. For the first table all 18 bytes are verified, while installation stops before the existing owner at `008F2FF8`.

The build command regenerates two NASM inputs from DLL data, checks them against main manifest rows, and invokes route 17's canonical build. Versioned copies of both derived inputs remain available to historical builders. The cache keys on input contents. After building, the command verifies the full historical image, derives the primary DRM-free EXE per project rules, and compares it against the primary reference binary. The final output line is the path to the full `cossacks.exe`; `historical.exe`, `proof.json`, compiled DPR, DLL, detailed MAP, and log are saved alongside it.

Standalone check under a VA claim:

```powershell
python tools/recovery.py run --claim UUID -- python decomp/experiments/stock-tables-20261206/verify.py
```

Verification inverts all 16 original bytes and restores them via the assembled segments, then mutates one element of each table in a temporary Pascal copy and verifies the offsets of both changes. Standard sources remain the baseline. Runtime behavior of modified values in-game was not tested separately. [Pinned inputs and bindings](proof.json).

On long paths, Delphi 7 exited while loading `VariantOperationProbe.dpr` with code `0xC0000005` and empty output. On that failure, the builder retries the exact command once using NTFS 8.3 short paths for the same directories after verifying directory identity. The version of this transform is part of the canonical cache key.
