# Non-VCL RTL source coverage — 16 November 2026

This local batch installs 117 complete Pascal bodies: **10,151 unique indexed bytes**, plus 472 separately owned cleanup bytes (10,623 full bytes). Classes contributes 91 bodies /8,059 indexed bytes, SysUtils 24 /1,678 and TypInfo 2 /414. The exact inventory is `selection.json`.

These are existing Delphi RTL implementations, not newly reconstructed game logic or new VCL source. `pascal-fast-rtl-123` supplies the unchanged Classes, SysUtils and TypInfo Pascal. The new `pascal-rtl-core-20261116/RTLProbe123.dpr` retains additional public methods and properties that the older test carrier did not link. Retention scaffolding is never installed or credited. No VCL source or existing installation layer is changed.

## API and ownership

The batch includes stream seeking/copying and component serialization, string collection parsing and formatting, collection access, reader/writer operations, property metadata access, date/string utilities and Windows error wrappers. Preserve their original public declarations, Delphi register/stack ABI and managed string/reference semantics. Per-function source declarations and MAP lines are recorded in `proof.json`.

Caller buffers, component trees and stream objects retain their original ownership. Constructors that are selected retain native allocation/VMT contracts; no independent owning-record layout or replacement lifetime is introduced. Windows handles, thread services, resources, global state, VMT/RTTI and unselected RTL/runtime routines remain retained native boundaries. The new source-owned bodies call those explicitly proved or independently named APIs. Moving these remaining data and initialization owners needs a separate verified increment; it earns no second credit for already installed code.

## Proof and exclusions

The final verifier freshly compiles the original sources and new retention carrier, then verifies MAP ownership, complete CFG, ABI, relocation and exact replay. It checks full intervals against every native owner, existing Pascal and DCU layers, and accepted ledger. Twelve initial candidates /350 indexed bytes overlapped installed DCU bodies and were excluded, preserving those layers. Assembly, empty/identity stubs, aliases and scaffolding receive no source credit; some are explicitly checked as zero-credit dependencies.

Named overloads use unique complete dependency proofs or unchanged accepted source/MAP line evidence. Additional address-masked calibration only proposes candidates: no candidate binding is installed from shape similarity; it must pass the strict full-body proof first. The 32-byte character set and PChar date-format literals are tied to explicit source expressions, exact typed bytes and read-only storage in both images. Existing shared checkers are unchanged. Deferred candidates and blockers are recorded separately.

```powershell
python decomp/experiments/rtl-core-20261116/verify.py
python tools/recovery.py ledger --check
python tools/recovery.py preflight --base origin/main
```

For an intentional edit, copy the recovered project and change a selected method in `pascal-fast-rtl-123/Classes.pas`, `SysUtils.pas` or `TypInfo.pas`. Build with `python decomp/decomp.py mixed build --project PROJECT --allow-changes`, preserving supported fixed size and ABI. Because these sources are shared, audit all affected installed layers; do not overwrite historical frozen proofs. Exercise stream/string/serialization behavior in an owned fixture before relying on the edit.

Fresh body proofs, ledger and local integration checks are the claimed stages. **Whole-EXE validation, source-edit demonstration and runtime tests remain pending.** Coverage does not establish subsystem completion. The user's no-push instruction remains in force: code and commits are local; only shared reservation metadata is remote.
