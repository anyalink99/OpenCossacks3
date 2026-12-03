# Source revision: the XDScriptSteamAPP progress-function caller in its own layer

No byte credit. The accepted row 0x70444C (190 B, proof profile `d7-except-complete-multiframe-v1`) moves out of
[game-template-bodies-XDScriptSteamAPP-20261202](../game-template-bodies-XDScriptSteamAPP-20261202/README.md) into a layer
of its own. That revision had put it next to 0x705024 (round 277, no dedicated profile); the whole-image installer
(`d7_switch_install.extend_builder`, chained by every dedicated-profile installer) replays such rows only from a layer
whose rows all carry the profile, and `tools/checkpoint_prepare.py`'s layer gate refused the mixed layer. After this
revision each layer holds one profile: XDScriptSteamAPP keeps 0x705024, this layer holds 0x70444C.

The layer is the XDScriptSteamAPP layer's sources unchanged with the DPR renamed
(`pascal-game-template-bodies-XDScriptSteamAPPProgress-20261202`). build.py and verify.py are that revision's with the
names (UNIT, MODULE, ENTRY/IMAGE, archive, MAP) and `COUNT, BYTES = 1, 190` changed; selection.json is its 0x70444C row
with `revises` = game-template-bodies-XDScriptSteamAPP-20261202; targets.json is copied unchanged.

Families registered before this revision (compiled-typeinfo-tails-9 pairs `.148` through this row's patch, and
compiled-body-heads-2 the head before it) see the manifest with this revision undone (views v2 group from this
revision's index). Full EXE checkpoint, source-edit and runtime stages are pending.
