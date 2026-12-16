# Primary Binary: Official DRM-Free Release (November 27, 2026)

As of November 27, 2026, the primary recovery target is the official DRM-free release of Cossacks 3 2.0.0.1199,
`decomp/game-g/cossacks.exe` (5,621,248 bytes, SHA-256
`60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178`). Its provenance is the official DRM-free release
(per the project owner). The previous Steam reference, `decomp/game/cossacks.exe` (5,768,048 bytes, `1a88936e…`), remains
a historical input: its hash is pinned in the proofs of all accepted rounds, which continue to verify against it.

## How the Files Differ

[verify.py](verify.py) checks against [target.json](target.json):

- all nine sections of the DRM-free release (`CODE`, `DATA`, `BSS`, `.idata`, `.edata`, `.tls`, `.rdata`, `.reloc`, `.rsrc`)
  match the Steam image byte-for-byte at the exact same file offsets and VAs;
- the Steam image has exactly one extra section at the end: `.bind`, 146,800 bytes (SteamStub wrapper; see the `.bind` SteamStub section in
  [docs/mixed-build.md](../../docs/mixed-build.md));
- the PE header differs in exactly 19 bytes: `NumberOfSections` `10 → 9`, `SizeOfImage` up to the end of `.rsrc`,
  `AddressOfEntryPoint` = Delphi program entry RVA `0x4F1A08` (VA `0x8F1A08`, prologue `push ebp; mov ebp,esp`, passes
  the unit initialization table to `System.@InitExe`), and the trailing section-table entry not read by the loader:
  name and sizes zeroed, previous `.bind` VA `0x56C000` and raw offset `0x55C600` retained, flags `0x50000040`;
- applying the same transform to the full build (`decomp/recovered/build/cossacks.exe`, byte-identical to the
  Steam image) yields the DRM-free file byte-for-byte. The contents of `.bind` are never read, decrypted, or
  executed; the section is simply dropped.

`tools/recovery.py setup` derives `decomp/game-g/cossacks.exe` from the pinned reference using this transform and
verifies its hash; `doctor` reports the `primary_exe` check. Manual file copying is unnecessary.

```powershell
python decomp/experiments/drm-free-reference-20261127/verify.py --inventory .local/coverage27p8/physical
```

## Metric

The primary metric is source-owned physical bytes of the DRM-free file:
**4,535,908 / 5,621,248 = 80.692187927%** on published `21f259d8`. PE headers and `.bind` were not
source-owned, so the numerator matches the full Steam-file metric (`4,535,908 / 5,768,048 = 78.638%`), which
is kept as a historical metric. The ceiling of the primary metric is 100%: the DRM-free file contains no third-party wrapper code.

## What Does Not Change

The full mixed build, checkpoints, and publications still compare the built image byte-for-byte against the Steam reference
(`[target]` in `project.toml`); the DRM-free image is derived from it and verified by this experiment. Comparing both EXEs on
every publication is avoided: the publication pipeline runs only this `verify.py` as a data check.

## Next Step

A build that emits the DRM-free image directly (header from description, without `.bind` opaque rows in the manifest) and
switches full checkpoint verification to `[primary]`. That changes the shared builders; until then, the DRM-free image is derived from the
Steam build.
