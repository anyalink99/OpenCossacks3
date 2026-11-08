# Project option API66

Six complete stdcall callbacks are installed from editable Pascal. The string
setter/getter dispatch 31 case-insensitive option names; four conversion wrappers
complete the previously accepted integer/Boolean setters. Unknown names return
False/empty string; numeric getter defaults are -1, False and -1.0.

`SetProjectOptionAsString` returns False for ordinary changes. For `qual.*` it
returns the case-insensitive string-change flag, even though the retained setter
is called either way. It is not a general success flag. Preserve `qual.declas`
(the original spelling), repeated service lookups, the two independent ShadowMap
parses and the deferred texture reload effects. Defaults differ: most Boolean
keys use True, SelfShadowingTerrain uses False. Float callbacks use Single while
the retained conversion service receives Extended, with the original SEH cleanup.

Supported string keys:

ShaderType, HDRType, DOFEnable, SSAOEnable, FXAAEnable, AntiAliasing, VSyncMode,
WaterReflection, TextureFilteringQuality, DDSDetailLevel, ShadowMapEnabled,
ShadowMap, HorizonRenderEnabled, TerrainBordersEnabled, TerrainBordersVisible,
PFX, CoverEnabled, CoverPPLEnabled, SelfShadowingTerrain, svgMusic, svgAmbient,
svgSFX, svgVoice, svgInterface, Sound.Master, qual.tiles, qual.declas,
qual.materials, qual.geometry, qual.grass, UseMultithreadedMode.

## Borrowing and retained services

`OptionsNative66` describes borrowed native prefixes, not allocatable Delphi
objects. The classes' fields and widths are proved through the emitted callback
instructions and fresh source VMT prefix extents; no native owning lifetime or
full class layout is claimed. Never Create/NewInstance, copy, finalize or Free
these views. In particular the AnsiString fields belong to native resource
libraries. Set them through retained methods. Source VMTs and source enum-array
storage are not installed. Borders visibility calls native VMT slot $38.

AA/VSync/water/filter arrays retain the four live native reference cells and
mutable native arrays; they are not copied into literals. Their enum names come
from the native labels. Shader/HDR are opaque byte ordinals; the native parsers
define valid values. DDS is an opaque narrow ordinal ABI carrier, not a promise
that all values 0..127 are legal settings.

All retained service bindings, entry addresses and prefix hashes are enumerated
in the proof. They include Runtime/World/Project, render context, libraries,
water, shader, shadows, horizon, borders and audio. Their Pascal facade bodies
raise if executed: they are link descriptions with zero source credit and are
never installed. Native resource loading, GPU/audio operations and owning class
behavior remain boundaries.

## Reproducible supported edit

After the repository's normal pinned setup, use the current local sealed
launcher and guarded claim to execute `decomp/experiments/project-options-66/verify.py`
and `edit_demo.py --cache <local-certified-cache>`. No personal launcher or
environment profile belongs in Git. The edit test changes the DOF Boolean fallback
from True to False, builds two complete 5,768,048-byte EXEs and checks the exact
two-byte delta at $6ACF57..$6ACF58. Both complete string callbacks execute from
the owned mapped images, with explicit retained entry models. Three Boolean
options and unknown names are behavior-tested; all six source callbacks are
tested with the stated conversion models. The other 28 dispatch branches have
whole-body byte/CFG/SEH/relocation proof, but no resource-service behavior claim.

This is a verified development increment, not completion of graphics or audio.
No installed game, PE entry point, Steam, profile, mod or native resource service
is launched or changed. See the experiment README for exact proof scope.
