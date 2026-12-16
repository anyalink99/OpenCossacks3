# Three Math Bodies from Historical GLScene

October 25, 2026 — continuation of user-authorized historical search and byte-matching
recovery. **3 new full Pascal bodies / 1,706 indexed bytes** have been integrated into
the main build `recovered/project.json`.
Running total: **1,009 bodies / 50,823 bytes / 1.695649824%** of the 2,997,258-byte fixed index
(main build: 927 bodies / 45,975 indexed bytes). The prior 694 off-index bytes and denominator
are unchanged.

| Function | Native VA | Full body |
| --- | --- | ---: |
| MatrixDecompose | 004A5218 | 1 079 |
| QuaternionSlerp | 004A6FA4 | 334 |
| ExtractFrustumFromModelViewProjection | 004A7D00 | 293 |

Editable source and the [API/ownership/limits contract](../../recovered/pascal-math-transform/README.md)
live in `recovered/pascal-math-transform`. Original MPL notices are preserved in
`UPSTREAM-NOTICES.txt`; archive provenance and helper-boundary prototypes live in
`source-provenance.json`. Full source ZIPs are retained by the local GLScene survey with
pinned SHAs; unrelated upstream units are not vendored.

## Proof

The index independently defines full native chunks, while MAP contributions and reachable
CFG bound compiler bodies. Unmodified `address_link.prove_body` checks every byte and
address link. 17 named native ABI boundaries, runtime `COS`/`SIN`, and mutable `EPSILON2`
receive no source credit, and their compiler-only anchors are not installed into the EXE.
Full runtime bodies are additionally proven for `SIN`/`COS`. `EPSILON2` binds by named
`DATA` symbol, 4-byte type, and identical initialization.

`pass03/report.json` preserves full passing CFG/instruction boundaries and address proofs.
The DLL and detailed MAP are rebuilt by the fresh verifier.

Recovery-profile bounds gained support solely for the exact `F3 A5` (`REP MOVSD`) encoding
used by Delphi for matrix copies. The regular graph/edit profile is unchanged, and other
REP/SSE/segment/address/operand overrides remain disallowed. Tests confirm rejection of
other encodings, the standard graph profile, and mismatched copy counts. Byte-for-byte
matching and the linker were not weakened.

## Numerical Checks

The fresh verifier recompiles and proves all three bodies, then executes **11,309 checks**
in a standalone owned Delphi CPU program (its native-helper implementations are listed in
`fixture_support.py` and are not claimed as proven native sources). Checks cover diagonal
affine matrices with translation, historical squared-scale outputs, early failures leaving
outputs untouched, all six frustum planes, quaternion interpolation/extrapolation, equal
and antipodal orientations, type sizes, output bounds, and input immutability.

The historical read of uninitialized `tinvpmat` in the perspective branch is preserved for
byte matching and never executed. Behavior on degenerate planes, zero quaternions, and
arbitrary NaN/Inf is not claimed. The game was not launched; GLScene completeness and
in-engine edit checks are not claimed.

After setup/sync and your own maintenance claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/math-transform-recovery-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
```

Guarded validation also runs this stage's fresh verifier and all accepted-ledger checks.
The resulting build must match the original byte-for-byte,
SHA-256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

## Source-only repository layout

Editable Pascal and required Delphi dependencies live in `decomp/recovered/`.
This directory retains scripts, fixture sources, upstream provenance, native
evidence, installation bindings and the final complete proof reports. Repeated
source copies, probe DLLs, DCUs, MAPs, compiler logs and intermediate build archives
are not repository inputs. Fresh verification compiles probes and detailed MAPs
in ignored `.local` scratch directories and repeats the complete native byte,
CFG, source-line, relocation and ABI checks. The final proof reports are unchanged.
Full EXE byte matching and source coverage are unchanged; no game launch is needed.
