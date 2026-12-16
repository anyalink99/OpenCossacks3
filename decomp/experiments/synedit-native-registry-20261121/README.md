# SynEdit Registry Settings and Pascal Sample Source

Four `SynHighlighterPas` bodies totaling 499 bytes, of which 482 lie outside
the historical index. `EnumUserSettings`, `ReadDelphi2Or3`, and `ReadDelphi4OrMore`
use the registry paths from the original image. `GetSampleSource` returns
the original `{ Syntax highlighting }` string.

The source in [pascal-synedit-registry-20261121](../../recovered/pascal-synedit-registry-20261121)
reproduces the variant established in the [SynEdit experiment](../synedit-module-20261120/README.md).
It preserves the SynEdit license and types, modifying only the published version
property name, enum type and value names, registry path strings, and sample text.
Verification re-derives this patch from the pinned release source. The new
`SynProbe.dpr` explicitly includes the resulting unit. All other compilation
sources and resources remain pinned inputs of the existing Delphi 7 profile.

From the repository root, run `python decomp/experiments/synedit-native-registry-20261121/verify.py`.
Verification compiles the carrier, binds owners via detailed MAP and ABI,
checks the CFG, and replays every installed interval byte-for-byte with the standard
binder. [Proof](proof.json) records the boundaries and hashes. Source-edit and
in-game behavior verification stages remain pending. The full EXE build path is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).

`TRegistry` calls, class RTTI, global Pascal highlighter registration, and
instance storage remain on existing native boundaries. Migrating them
requires separate proofs covering full data ownership and initialization.
