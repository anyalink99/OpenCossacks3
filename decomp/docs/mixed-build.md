# Full-Game Mixed Build

**Historical baseline:** the numbers and commands in this document describe the
previous `decomp/mixed/` checkpoint, not the current snapshot.
Current build: [../recovered/README.md](../recovered/README.md),
`python decomp/decomp.py mixed build --project recovered` from the repository root.
Further pipeline: [batch-automation.md](batch-automation.md);
overall [project layout](../../PROJECT_LAYOUT.md).

This is a separate path to a **buildable EXE**, not a claim that all Delphi sources are
recovered. Naming functions one by one is not required for it. Plain `decomp.py build`
remains the partial matching workbench; the mixed game is built only via
`decomp.py mixed build`.

## Verified Result

993,807 distinct instructions were exported from indexed ranges.
NASM reassembled 986,272 instructions / 2,982,862 bytes. Another 14,396 bytes of
indexed instructions are preserved in source via explicitly marked `db` directives:
exact NASM encoding was not accepted for them. Those bytes are not counted as recovered
instructions.

In executable sections, 2,330,470 non-indexed bytes remain, including embedded data and
unknown code. These categories cannot yet be separated precisely; the entire remainder,
including `.bind`, is accounted for as opaque. Another 440,320 bytes belong to the rest
of the PE structure.

Reference build of the entire file: **5,768,048 bytes**,
SHA-256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
This is literally the same EXE, including headers, sections, resources, relocations,
TLS, imports, and the startup wrapper. Copying the original EXE is not a build step:
its bytes are needed only when exporting the project.

## The `.bind` Section: SteamStub

The final section of the reference binary, `.bind` (VA `0x96C000`, 146,800 bytes), is
the SteamStub wrapper (Valve DRM). It is applied by Steamworks tooling upon Steam
publication, after the Delphi build; it does not exist in the game's source code.
Characteristics established on November 27, 2026 from the file structure without
decrypting or executing its contents:

- the PE entry point (`0x96C310`) resides in `.bind`, not in CODE. The stub saves
  registers, calls the main routine `0x96C3A0` (9,929 bytes, MSVC-compiled code with no
  imports: APIs are resolved at runtime and addresses are obfuscated), and via `ret`
  transfers control to the Delphi program at `0x8F1A08` (the same entry is used by
  [Steam-free diagnostics](../diagnostics/native/RUNTIME.md));
- 135,680 bytes starting at `0x96EB70` form a high-entropy block with no plaintext
  strings (encrypted stub data);
- CODE, DATA, `.idata`, `.reloc`, `.rsrc`, and all other sections are unencrypted and
  unmodified: recovered Pascal matches them byte-for-byte.

Implications: `.bind` is a third-party wrapper, not game code. It cannot be produced
from Pascal, agents and routine discovery are not directed at it, and in the mixed
build it stays opaque with no source credit. The metric denominator (the entire file)
does not change, so the source-coverage ceiling is around 97.45%. Decrypting or
removing the wrapper constitutes circumventing technical protection and is outside the
project. Steam features inside the game (`steamwrap.dll`, `steamapp.dll` via
`LoadLibrary`) are ordinary game code and are recovered like everything else.

The second layer integrates **58 functions / 2,317 bytes from Pascal**: they are
recompiled from scratch by DCC32 on every mixed build and patched into their original
addresses. Only literally matching functions with a closed CFG, no external address
dependencies, and no PE relocations were admitted. The remaining 106 candidates were
deferred; ambiguous addresses are never fixed by guessing. ASM and Pascal metrics
overlap: the final build report subtracts replaced bytes from the ASM layer rather than
double-counting them.

Full-file matching and real EXE modification via source editing were demonstrated on a
synthetic PE. Additionally, in the real mixed project, `TOSWCollectionItem.UniqueItem`
was changed from `False` to `True`: after fresh compilation, exactly two bytes changed
in the full EXE at VA `004C461C` and `004C461D`. The source was restored and the
baseline matched byte-for-byte again. The test EXE was not executed and is not intended
for gameplay. **No game session, map, or replay was run in this phase.** `runtime_tested`
remains `false`.

## Commands

From the `decomp` directory (from the repo root: `python decomp/decomp.py ...`):

```powershell
python decomp.py mixed setup
python decomp.py mixed export
python decomp.py mixed pascal
python decomp.py mixed build
python -m unittest discover -s toolchain/c3 -p test_fixed_image.py -v
```

`setup` downloads only portable NASM 3.01 from the official site, checks the pinned
archive SHA-256, and extracts two binaries and LICENSE into `.local`. That is a pinned
download SHA, not a vendor digital signature. You may pass a custom `--nasm PATH` or set
`C3_NASM`.

`pascal` requires an existing matching workbench in `.local/build/project` and
`.local/match/session.json`, plus licensed DCC32 and DCUs in `.local/toolchains`.
Candidates come from the existing reconstruction; every admitted byte is re-verified
after fresh compilation of the copied project. The workbench main block, stubs, and its
RTL are never installed into the game.

By default the project lives in `.local/mixed-asm` and the output is
`.local/mixed-asm/build/cossacks.exe`. All relative arguments passed to `decomp.py`
resolve relative to `decomp`, not the shell working directory. Re-running `export` into
a non-empty directory is forbidden to avoid losing edits. For a fresh export, use
`--project .local/mixed-new`.

## What the EXE Is Built From

- `project.json`: address layout, sizes, hashes, coverage, explicit fallbacks.
- `asm/*.asm`: 83 address blocks with instructions and VA comments.
- `opaque.bin`: headers, data, and unknown regions. All indexed instructions inside it
  are **zeroed out**, including fallback instructions: there is no hidden second copy
  of reassembled code there.
- `pascal/*.pas`, `.dpr`, `.inc`: snapshot of the generated workbench when the Pascal
  layer is attached. DCC32 and libraries are hash-pinned.
- `build/report.json`: actual output SHA, byte-exact status, coverage metrics, and a
  flag noting that no runtime game test has been run yet.

During a build, NASM generates bytes from source, opaque regions are placed at their
pinned positions, and freshly compiled Pascal bodies are overlaid on top. The build
**does not read the original EXE, Ghidra database, or native index**. Only the exported
project, NASM, and (for the Pascal layer) the licensed compiler/DCUs are needed.

`c3rr` is an assembler macro for selecting the original ModRM direction: the opcode is
given explicitly and ModRM is computed from register names. It is not a raw `db` of the
original instruction. For example, NASM normally encodes `8B EC` as the equivalent
`89 E5`; the macro produces the original encoding from operands.

## Edits and Limitations

You can locate an instruction by `VA=004CC5C8` in `asm`. After an intentional edit:

```powershell
python decomp.py mixed build --allow-changes --output .local/mixed-asm/build/cossacks.modified.exe
```

Without this flag, modified sources or a mismatched SHA block EXE emission. Even with
the flag, modifying the opaque file or exceeding fixed address slots is forbidden.
Pascal code with new unverified external references is also rejected. The report of a
modified build does not claim functional equivalence.

This is not ordinary free linking: growing a function, moving global data, or adding
dependencies without a dedicated relocation mechanism is not possible. Subsequent
layers are required: verified substitution of address-dependent Pascal bodies,
out-of-line implementations with trampolines, differential replay runs, and expanding
indexed code. These limits must not be bypassed by patching opaque data or presenting
ASM coverage as Pascal recovery progress.

## Snapshot in the Private GitHub Repository

By explicit owner directive, `decomp/mixed/` is checked into Git: ASM/Pascal sources,
opaque material, reference EXE, reports, NASM with LICENSE, DCC32/support DLLs, and
pinned DCUs. Repository privacy was verified before pushing. This is a private working
snapshot, not permission for public redistribution and not a Delphi license. Anyone
using the build needs appropriate rights to the game and compiler.

From the repository root, the snapshot builds with:

```powershell
python -m pip install -r decomp/requirements.txt
python decomp/decomp.py mixed build --project mixed
```

No `.local` directories, installed game, Ghidra, or external Delphi installation are
required to build this snapshot. The snapshot uses relative tool paths. The toolchain
entry point stays in `decomp`, so relative `--project mixed` refers specifically to
`decomp/mixed`.

`mixed publish` creates such a snapshot from a verified local build, including
dependencies. It never overwrites a non-empty destination; caches, compiled workbench
DCUs, and failed temporary exports are not published. Snapshots from modified,
non-byte-exact baselines are rejected.
