# Scene resource and parameter increment62

Eleven complete Pascal bodies add13,847 unique indexed /13,975 owned bytes.
The128 outside-index bytes are complete compiler cleanup and receive no indexed
credit. This increment connects resource orchestration with editable terrain,
castle, UI, material, placement, sky/light and water configuration.

ResourceProfile.TResourceProfileView.LoadFromDefinition(Stream,FreeStream) exposes
named resource filenames, path defaults and native orchestration. OnLoadScript
runs with the active definition node visible, then clears that global. Filename
concatenation and legacy Trim fallbacks are preserved. FreeStream releases the
input only after successful parsing, including an empty document. Failed parsing
keeps it with the caller. The document is freed on the normal path. This does not
claim exception-safe document/stream cleanup beyond the original behavior.

TerrainUIProfiles provides terrain stamp/pattern, castle placement and UI query/
window readers. Stamp, pattern and decal-placement readers return False for nil
and True after reading; stamp reset is invoked even for nil. Pattern MaxCount
fills a zero MaxMapCount/MaxBorderCount only when the corresponding flag is set.
MaterialPlacementProfiles exposes float colours, float3 texture transforms,
material scalars and seasonal decal material names. SkyParameters reads a native
default-sky graph and light nodes. WaterParameters exposes depth/alpha, float2
wave directions, custom shader data, texture units and combiner text. Float2/3/4
records are8/12/16 bytes. NameIndex uses a full Integer fallback index, including
light style and blending values above1; it is not a Boolean case flag.

All primary and support classes are borrowed native views. Do not Create, copy,
finalize or Free them as owning engine objects. Layouts pin observed windows and
field widths, without claiming native owning sizes. Managed strings remain owned
by existing native instances. Unknown prefixes/padding and reserved virtual slots
stay opaque. The UI control contract uses only SetFont at VMT slot138. No source
VMT or carrier constructor/service implementation is installed or credited.

Native boundaries remain explicit: document/parser/conversion services, script
root/execution, resource loaders, state setters/getters, child collections, scene
defaults, transform access and engine/GPU lifetime. Calls may enter already
accepted Pascal code elsewhere in the main project, but this increment gives
those bodies no duplicate credit. Seven named global reference cells retain
native storage. Four belong to resource orchestration; the others are light-style
names, blending names and the typed placement vector. They are ABI contracts,
not a supported source-global data replacement surface. The complete float3
default and pointer-cell dependencies are checked; live native mutation is not
inferred from the static baseline. ActiveDefinitionValues keeps its original
temporary set/reset behavior.

Supported edits include field/default selection and routing within these views,
subject to rebuilding and fresh proof/behavior tests. The demonstration changes
Name's fallback to ProfileName. Baseline complete EXE is byte-exact; the Pascal
edit changes one field-offset byte04->10. The entire6235-byte resource reader
executes from each owned relocated image through36 graph/stream cases.112 explicit
service/RTL entries and four global reference cells are redirected into the owned
model. The selected target body is never patched after relocation. Other retained
boundary entries are intentionally replaced, so this is not an unmodified engine
run. It checks paths/receivers, script-node visibility, font virtual calls,
149 string temporaries, stack/FS and four nonvolatile registers.

Reproduce under a current shared claim from the configured worktree:

    python tools/recovery.py run --claim CLAIM -- python decomp/experiments/scene-resource-parameters-62/verify.py
    python tools/recovery.py run --claim CLAIM -- python decomp/experiments/scene-resource-parameters-62/edit_demo.py

Use the documented local sealed launcher for cache-consuming commands. Fresh
source fixtures pass151,070 checks:43,014 resource-graph and108,056 parameter
checks. They use owned buffers and explicit parser/script/file/scene/list/
converter models, including empty/failed/nil input, overrides, count fallback,
optional contexts, typed colours/vectors and three light nodes. 94 negative
controls accompany full Pascal/MAP/CFG/SEH/HIGHLOW proofs. Natural game frames,
real VFS/parser errors, actual script execution, GPU/rendered output, native
owning lifecycle and exception unwinding remain untested. No PE entry, installed
game, Steam, mods or user profile is executed or changed.
