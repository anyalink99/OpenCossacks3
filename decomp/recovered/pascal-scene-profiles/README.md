# Editable scene profiles increment62

Eleven installed Pascal bodies add6,473 indexed /6,541 owned bytes.68 bytes of
complete compiler cleanup lie outside the fixed index and earn no indexed credit.

UIProfiles.LoadFromStream reads named GUI script states, progress settings and
input delays. MapGenerationProfiles.LoadFromStream reads terrain/river generation
filenames, factors, flags, integer RGB colours and a borrowed river-colour list.
WaterUniformNames.LoadFromValues exposes30 shader uniform names and a four-byte
water-state mask. SceneProfiles provides eight typed views for river width/RGB,
hill generation, river turns, terrain placement, sound cues, plateaux and castle
layout/variation parameters. TTerrainLocalParameterView.LoadFromValues returns
False for nil and True after loading; other reader methods are procedures.

All classes are borrowed views. Do not construct, copy, finalize or Free them as
native owning objects. Layouts.json pins the observed field window including
Delphi alignment; this is not proof of native owning size. Managed fields remain
owned by the native instances. Partial prefixes, gaps and padding stay opaque.
The list view reserves unknown virtual slots through48 and calls Clear at4C;
only that call contract is asserted. No source VMT is installed.

ProfileNative and WaterNameNative are retained ABI declarations. Parser document
construction/load/count/item/free, value conversion, state filename setter/getter,
river-list lifecycle/loading and named-bit conversion remain native boundaries.
Their carrier implementations and VMTs earn no source credit. Document cleanup
follows the original normal path, without claiming exception-safe lifetime.
UI skips fields when LoadStream returns False. The map reader deliberately ignores
that Boolean and checks document Count, matching the original behavior.
ProgressDeltaTime converts an Integer to Double. RGB uses full Integer arithmetic
without channel clamping; field defaults and native key spelling are preserved.

WaterStateNames is a read-only native table contract. All30 strings, terminators,
headers, order and HIGHLOW pointer cells are checked fresh. The source table is a
carrier mirror; it is not installed as replacement native data. Its names are not
a supported edit surface. A changed contract must receive new data/ABI evidence.

Supported edits include numeric defaults, input-key/field routing and flags within
these proved views, with fresh proofs and behavior checks. The demonstration
changes MinWidth's fallback from MinWidth to MaxWidth. Baseline complete EXE is
exact; one field-offset byte changes04->08. The actual114-byte reader executes
from each relocated complete EXE with one explicit parser-Integer callback. It
tests1024 nil/default/override calls,2560 ordered conversions, all256 values in
each RGB channel, object guards, stack/FS and four nonvolatile registers. No
installed function is patched. This is a counterfactual test edit, not a proposed
generation policy.

Reproduce from the configured worktree under a current shared claim:

    python tools/recovery.py run --claim CLAIM -- python decomp/experiments/scene-profiles-62/verify.py
    python tools/recovery.py run --claim CLAIM -- python decomp/experiments/scene-profiles-62/edit_demo.py

Use the documented local sealed launcher for cache-consuming runs. Fresh source
CPU fixtures pass297,792 checks across all11 methods, offsets/guards, nil,
defaults, overrides, empty document, failed parse, normal document cleanup and
explicit converter/state/list models. 104 corrupt-input refusals accompany full
Pascal/MAP/CFG/SEH/relocation proofs. Real parser/VFS errors, engine script
execution, native exception unwinding and owning lifecycle, natural game frames,
GPU/rendering and installed game behavior remain untested. No PE entry, installed
game, Steam, mods or user profile is executed or changed.
