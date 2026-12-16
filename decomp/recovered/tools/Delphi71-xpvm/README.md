# Delphi 7.1 with Deterministic Memory Layout (`delphi71-xpvm` Profile)

Official Delphi 7.1 Update `bin` from [tools/Delphi71](../Delphi71/README.md) with only
`DCC32.EXE` replaced. Libraries for layers using this profile come from
`tools/Delphi71/lib`. The profile was approved by the owner on December 4, 2026
(decision Q-SYNORD4-1 = A) for the separate build of SynEdit's `LoadNewStyle`
(`0x8A1C88`); existing SynEdit layers stay on Delphi 7.0.

## What Changed

DCC32 selects the `Exit`-from-`try..except` codegen form based on an uninitialized byte
in the compiler's temporary arena (a string-function call node; see
`.local/wave11/SYNVAR/rules.md`). On modern Windows, arena addresses depend on
randomized `VirtualAlloc`/`LocalAlloc` placement, causing that byte and emitted code to
vary across runs. The shim makes DCC32's own memory placement deterministic, matching
Windows XP:

- `LocalAlloc`/`LocalReAlloc` blocks of `0x7EFF0` bytes or more are allocated via
  `VirtualAlloc` without randomized heap offsets;
- every `VirtualAlloc(NULL, …)` from DCC32 receives the lowest free address aligned to
  64 KB starting from `0x10000000`.

Compiler logic is unchanged: in the official image, four import thunks (`LocalAlloc`,
`LocalFree`, `LocalReAlloc`, `VirtualAlloc`) are replaced by `jmp rel32; nop` into a
new `.w13` section (RVA `0xC9000`, `0x200` file bytes, padded with `0xCC`) containing
the assembled [xpvm_stub.asm](xpvm_stub.asm). All other bytes of `DCC32.EXE`, including
the relocation table, and all other `bin` files are identical to 7.1.

## Provenance and Reproduction

```powershell
python tools/delphi71_xpvm.py verify     # rebuilds DCC32.EXE in memory and checks all files against manifest.json
python tools/delphi71_xpvm.py build      # rewrites bin/ from scratch
```

Inputs are pinned in [manifest.json](manifest.json): official `DCC32.EXE` 7.1
(`6d2fdf49…`, extracted by `tools/delphi71_update.py` from the Embarcadero installer),
repository NASM (`decomp/recovered/tools/nasm.exe`, 3.01), shim source, and its machine
code (287 bytes, `dfefe968…`). Output: `DCC32.EXE` sha256
`95b0fd4a31474d311b20cee6b09ad861311a2ebb244173c1b6b14223386c8af6`, 754,688 bytes. This
is the exact same binary used for Wave 13 measurements on December 3–4, 2026
(`C:/Temp/w13-COMPILER-lab/xpheap71`; source `xpvm_stub2_71.asm`, sha256 `2f696d8b…`;
only comments were rewritten here, machine code is identical).

## Measurements (Wave 13)

- 7.1 + shim: original `SynLocaleProbe.dpr` order gave 10/10 identical builds;
  `SynLoadNewStyleProbe.dpr` order gave 10/10 identical builds with the native
  `LoadNewStyle` form; without the shim, the same order produces the native form in
  roughly 1 out of 5 runs.
- The shim does not alter other outputs: GLScene `GeometryCatalogProbe.dpr` and
  `SynLocaleProbe.dpr` (7.0 + equivalent shim) match the stock build outside `.rsrc`
  timestamps.
- Results are independent of working-directory path length and of base address
  `0x10000000` vs `0x20000000`.
- Re-verification in the repository (SYNPROF): the `DCC32.EXE` built here produced the
  exact same `LoadNewStyle` body (sha256/16 `4259188b1c2caaad`, native exit form) in
  two short-path builds and in a long-path build with unrelated DCUs and a prior 7.0
  build in the same directory.

## Limitations

- The profile is applied only to layers where it is proved (currently `LoadNewStyle`).
  Other 7.1 code builds with stock `tools/Delphi71/bin/DCC32.EXE`.
- Having the compiler grants no source credit; bodies are counted only via full
  Pascal/MAP/CFG/ABI/replay proof.
