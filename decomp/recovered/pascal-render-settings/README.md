# Render settings source increment62

Six installed high-level Pascal methods: Gaussian/filter/tone shader source
reload, postprocess bank definition loading, HDR/DOF/SSAO parameters and river
transition properties. 4,634 new indexed /4,674 owned bytes;40 cleanup bytes are
outside the fixed index and earn no indexed credit.

Use LoadDefinitionFile(FileName), ReloadSources and LoadFromValues(Values).
ShaderResources exposes44 filename keys and40 tone caches; HDRParameters exposes
scalar flags, Single values and typed three/four-component colours;
ScenePropertySchemas exposes named river scalars and Win32 RGB values.
Layouts and keys are pinned in experiments/render-settings-62/layouts.json,
shader-keys.json and hdr-defaults.json. Native spelling/defaults are preserved.
RGB reads all three Integer channels before composing the colour.

These classes are borrowed native views. Their declared extent is the observed
field window, not proof of native owning size. Never Create, copy, finalize or
Free these views. Managed fields belong to the native object. Source methods use
ordinary Delphi string assignment and compiler-generated temporary cleanup.
Unknown prefixes and HDR gamma state remain opaque. GammaTexName uses the native
setter. Default colour globals are typed cross-unit reference cells; complete
cell/payload dependencies are pinned, without replacing native globals.

ShaderNative, HDRNative and PropertyNative declare retained ABI boundaries:
parser create/load/count/item/free, value converters, vector construction,
resource-file text and gamma application. Their carrier implementations/VMTs
are never installed or credited. Parser cleanup follows the original normal
path; no exception-safe parser lifetime is asserted. No GPU compilation or
render loop is recovered by this increment.

Supported edits: filename selection/order, scalar defaults and property routing
within the proved views, subject to rebuilding and fresh proofs. The regression
witness changes ToneDOFVPSource to read ToneDOFFPFileName. This intentionally
redirects one cache; it is a test edit, not a proposed visual policy.

From the configured worktree, under a current shared claim:

    python tools/recovery.py run --claim CLAIM -- python decomp/experiments/render-settings-62/verify.py
    python tools/recovery.py run --claim CLAIM -- python decomp/experiments/render-settings-62/edit_demo.py

Use the documented local sealed cache launcher for cache-consuming commands.
Baseline complete EXE is byte-exact. The Pascal edit changes one field-offset
byte AC->FC. Actual1242-byte Tone reload executes from each owned relocated EXE
with three explicit boundary callbacks and no patches to installed functions.
Each image checks40 caches/paths,320 reads/assignments, string refcounts,
normal-path SEH/stack/nonvolatile ABI, object guards and unchanged code.
Source CPU fixtures additionally exercise all six source methods against explicit
parser/VFS/conversion models. Neither test proves real filesystem errors, native
exception unwinding, native owning lifetime, GPU output or natural game frames.
No PE entry, installed game, Steam files, mods or user profile is executed/changed.
