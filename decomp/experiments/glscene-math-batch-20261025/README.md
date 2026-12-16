# Extended GLScene Math Batch, October 25, 2026

Continuing GLScene analysis as a larger connected batch, **40 new full Pascal bodies / 2,923 unique indexed bytes** have been integrated into `recovered/project.json`. Combined with the prior three, this totals 43 bodies / 4,629 bytes across two consecutive steps, with no double counting.

Branch total: **1,049 bodies / 53,746 indexed bytes / 1.793172293%** of the 2,997,258-byte fixed index (main build: 967 bodies / 48,898 indexed bytes). The 694 off-index bytes and the denominator are unchanged. Completeness of GLScene or the full game is not claimed.

## From Selection to Full Proofs

The saved survey catalog of historical GLScene releases was used, excluding remote accepted ranges and the three previously accepted local bodies. Detailed MAP line tables bind each symbol/overload ordinal to a complete source routine; inline ASM, assembler alternatives, and forward declarations were dropped. Two ambiguous candidates were resolved via direct-call-graph edges without picking the nearest address or name. `selection.json` preserves roots, source prototypes/lines, and original candidates.

Two historical carrier units along with their `VectorTypes`/includes live in production `pascal-glscene-math`. Only the installed whitelist receives source credit; uninstalled routines, ASM, helper implementations, and CPU initialization are not linked into the EXE. Pinned source/ABI/ownership details are documented in the [module guide](../../recovered/pascal-glscene-math/README.md).

Reference MAP/DLL/findings live in `reference/`. The native index bounds each body independently; fresh MAP contributions plus the full reachable CFG bound compiler output. Unmodified `prove_body` verifies every byte and address link: external callees are bound by name/overload, and globals by name, width/type, and full initial content. Repeated typed spans are counted once; any missing or conflicting identity fails the check.

`pass03` retains the final full proof reports. Carrier assertion metadata embedded absolute paths and shifted `CODE` across directories. The sole adaptation `{$C-}` is recorded in `carrier-adapters.json`: selected routines contain no `Assert`, their algorithms and line numbers are untouched, and uninstalled helper assertions are not carried into the game. The checker is unchanged.

For overloaded symbols, the MAP name is not unique. Source lines and the tuple `(segment, qualified symbol, overload ordinal)` uniquely identify the entry; the install row pins its compiled VA/hash and full link proof rather than picking an arbitrary matching name. Fresh recompilation re-verifies the tuple, source ownership, full CFG, all patches, and byte equality.

## Numerical Checks and Limitations

Owned CPU test programs executed **23,891 checks**: 21,603 for the 2003 carrier and 2,288 for 2006, covering array interpolation/extrapolation, XYZ/W, matrix coefficients, inverse rotations, plane normals, triangle area, degree/radian conversions, quaternion angle-axis, angular normalization, sign/max/clamp, reflected vectors/matrices, visible sphere radius, clipping cases, rotation orthogonality, and `FastArcTan2` accuracy. The angular-vector fixture covers the equal-input path, not arbitrary Euler transitions. Upstream helpers run strictly as owned numerical fixtures rather than native engine dependencies. Null/overlapping arrays, degenerate geometry inputs, NaN/Inf, explicit 3DNow toggling, and engine rendering were not tested. The game was not launched. The full baseline build must remain byte-exact.

After setup/sync and your own claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-math-batch-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
```

Fresh verifier is registered in the accepted ledger and invoked by guarded
validation. `reference/*/catalog.json` retains only the survey symbol tuples and
operand positions needed for attribution, with original probe/MAP hashes.
`source-origins.json` reconstructs upstream input bytes using explicit inverse
edits and verifies both original and adapted SHA256 values. No stored executable
is trusted as a substitute for a fresh full proof.

## Source-only repository layout

Editable Pascal and required Delphi dependencies live in `decomp/recovered/`.
This directory retains scripts, fixture sources, upstream provenance, native
evidence, installation bindings and the final complete proof reports. Repeated
source copies, probe DLLs, DCUs, MAPs, compiler logs and intermediate build archives
are not repository inputs. Fresh verification compiles probes and detailed MAPs
in ignored `.local` scratch directories and repeats the complete native byte,
CFG, source-line, relocation and ABI checks. The final proof reports are unchanged.
Full EXE byte matching and source coverage are unchanged; no game launch is needed.
