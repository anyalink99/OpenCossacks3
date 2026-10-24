# Bounded focal weighting inside the preset managed wrapper

The camera backend now accepts one useful edit that previously failed on the
existing preset RTTI reference and implicit `MOVSD` ES operand. In an isolated
camera copy, replace exactly this line in
`pascal-camera-presets/CameraPresets.pas`:

```pascal
A^.Camera^.TargetFocalLength:=Value^.FocalLength;
```

with, for example:

```pascal
A^.Camera^.TargetFocalLength:=Value^.FocalLength*(0.5);
```

The factor must be a decimal literal in `[0.125, 8]`. The entire remaining
`CameraPresets.pas` unit must equal its accepted source, apart from newline
encoding. This deliberately small contract preserves all existing managed
statements, ordering, call arguments, control flow and pointer ownership. It
cannot be combined with another edit in that unit. Other camera units retain
their existing independent edit rules.

Create and build the normal isolated project:

```powershell
python decomp/decomp.py camera init --project .local/focal-camera
# Make the one replacement above in decomp/.local/focal-camera/.
python decomp/decomp.py camera inspect --project .local/focal-camera
python decomp/decomp.py camera build --project .local/focal-camera
```

Only `PresetApply` changes: **594 -> 601 bytes** at weight `0.5`. Its existing
120-byte owning `CameraPresets.TCameraPreset` RTTI layout remains checked against
the native record: AnsiStrings at offsets 108 and 112. This does not use the
distinct 117-byte Motion view. The one existing type-slot operand maps back to
the original native RTTI; it is not copied into the scalar literal pool. Every
new absolute operand, including that slot, receives a PE HIGHLOW relocation.
All original relocations and old entry tails remain, and complete edited-image
replay accounts for the resulting EXE.

`focal_weight_contract` matches the complete source unit against a hash-pinned
template; function-looking comments cannot disguise a different body. Fresh
MAP/CFG bounds, accepted entry ownership, return ABI, declared call bindings,
read-only scalar constants and native record-layout checks remain mandatory.
Only exact `A5` MOVSD under this source contract is admitted; explicit segment
prefixes, REP, arbitrary SEH/finally, new string literals/managed data, new RTTI,
or arbitrary managed algorithm changes remain unsupported. Generic graph and
recovery checkers are unchanged. This edit adds no source coverage.

Fresh verification:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-managed-20261025/verify.py
```

The verifier rebuilds full baseline and weighted EXEs, performs strict full-image
replay, and runs **702 checks for each compiled Pascal fixture**. The fixtures
execute real Delphi record/string operations over 100 apply/copy/reassign cycles:
both managed fields remain independently owned after the caller reassigns its
strings; previous/fallback copies survive, smoothing keeps the old focal length,
and instant apply remains unweighted. Target focal length is **80 -> 40**.
Six engine-facing helpers are explicit owned fixtures. This proves neither
natural game frames nor engine transform/render behavior.

Baseline EXE SHA-256:
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Weighted EXE SHA-256:
`65675999ef85bc695835e8a02c50f5676434f5adbab65c8307cf33dc801c51fb`.

`verification-report.json` and `evidence/` contain the initial reviewed results,
complete placement/unchanged proofs, and the compiled Pascal/MAP carrier.
The carrier was freshly recompiled for the archive with its actual
`compiler.log`; its placed body hash and all MAP addresses remain the same
(Delphi's temporary bound-resource filename varies between compilations).
`evidence/.gitattributes` preserves the archived bytes, including Pascal/MAP
newlines. Before compiling, the verifier checks all five evidence hashes from
`sha256.json` and independently requires the archived Pascal source hash to
equal the weighted fixture source hash in `verification-report.json`.
Normal verifier runs write fresh results only under `decomp/.local`; they compare
the stable full-image facts against the frozen report. `--archive` is only for
initial creation and refuses an existing archive. Unit negatives exercise
wrong/new RTTI operands, extra/removed/reordered managed operations, new helpers
and strings, invalid factors, and explicit segmented instructions.
