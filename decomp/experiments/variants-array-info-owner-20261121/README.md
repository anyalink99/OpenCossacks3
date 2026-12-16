# Ownership Proof for GetVarDataArrayInfo

Based on ee186482, a local experiment added one private Delphi Variants function. GetVarDataArrayInfo occupies 67 bytes in `[0x00420488, 0x004204CB)`. Independent source recompilation and strict replay reproduced all bytes of the body. In the original scan across 39 DLL/MAP pairs, this same address failed ownership with an empty list of unproven operands.

## Why the Queue Was Empty

With a 48-byte floor, the saved scan produced 804 rejection records across 148 distinct VAs. Encountering the same address in multiple DLLs creates multiple records. The table groups by the first recorded reason in each probe; one address appears in two groups.

| Reason | Records | Distinct VAs |
|---|---:|---:|
| Control-flow verification stopped | 428 | 57 |
| MAP did not bind lines to a single full Pascal declaration | 154 | 39 |
| Native entry or full interval not proven | 31 | 27 |
| Implementation contains ASM or external | 101 | 15 |
| Body size or interval ownership diverged | 75 | 8 |
| Incompatible or duplicate operand binding | 15 | 3 |

In the first group, 352 probes at 37 addresses stopped on segment access or exception handling. Extended scanner profiles require an unambiguous name and an independent boundary. For the renamed `C3StockVariants` unit, the MAP name can differ from `Variants` in IDR. In the ownership group, 20 different VAs match the shape of a single destructor `TSynEditMarkList.Destroy`, so no single address can be assigned from that match alone. [Full statistics and input report SHA-256](scan-summary.json).

## How Ownership Was Established

Editable `C3StockVariants.pas` matches `Variants.pas` from the Delphi 7 snapshot except for the unit header. A new DPR retains both `VarIsArray` overloads in the DLL. The IDR map independently links `Variants.VarIsArray` to two native entries. MAP lines, the `AResolveByRef` parameter, and the full CFG identify the 38-byte overload. All non-address bytes and operand roles in its body are verified. The call on line 4411 corresponds to the instruction at `0x004204E1`, whose target is `0x00420488`. At the same offset in the DLL, the named `GetVarDataArrayInfo` is called.

For the function itself, the source declaration, MAP lines, native boundary, absence of overlaps with previously accepted bodies, full reachable CFG, instruction lengths, address operands, and exact replay are verified. Both sides contain a recursive call. The signature takes `TVarData` and two out parameters and returns `Boolean`. Based on type flags, it extracts the array pointer or dereferences one level of Variant reference. Array ownership remains with the caller. [Full proofs and addresses of both builds](proof.json).

At the second VA `0x00419C3C`, two 91-byte `Increment` functions passed comparison simultaneously: one nested in `VarArrayClear`, the other in `VarArrayCopyForEach`. The new MAP shows a call inside `VarArrayCopyForEach` at line 889, but the call offset is 421 in the DLL versus 442 in the EXE. The native owner is 479 bytes, while the upper MAP bound is 460 bytes from the compiled entry. Crediting that variant still requires independently confirming the corresponding loop region and the parent frame layout passed to the nested function. Only `GetVarDataArrayInfo` is credited in the ledger.

## Verification and Scope Limits

In a configured clone under an active claim, `python decomp/experiments/variants-array-info-owner-20261121/verify.py` builds a fresh DLL and MAP from source, re-verifies both probes, and checks the proven layer against the manifest. `summarize_scan.py PATH_TO_REPORT` reproduces the original scan summary. [Ledger diff and preflight check](acceptance.json).

The installed layer points to editable source in `decomp/recovered/pascal-variant-source-probe-20261121`. Logic edits touch the Variant ABI, types, and indirect references; such edits require a new proof, a full EXE build with the standard command, and behavior testing on by-value and by-reference arrays. Static proofs for unmodified behavior are verified; source-edit, full EXE, and in-game execution remain pending. Publication and integration into `main` are outside this isolated experiment.
