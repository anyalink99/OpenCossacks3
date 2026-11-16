# Sound manager mute and pause mode getters

Two complete Pascal callbacks add 570 unique indexed bytes. The pinned Delphi
carrier, MAP, complete source/native CFG, native index extents, borrowed sound
manager VMT size, strict native binding identities, exact replay and exclusive
interval ownership are checked by `verify.py`. The retained native boundaries
are the root accessor, sound engine lookup, engine mode getter and Delphi RTL
`@LStrEqu`; none receives source credit in this stage.

Both functions map `svgMusic`, `svgAmbient`, `svgSFX`, `svgVoice` and
`svgInterface` to native group indexes 2, 1, 0, 4 and 3. Mute mode uses flag
0; pause mode uses flag 1. A missing engine returns false. Pause mode returns
false for an unknown group. The native mute callback leaves its result
undefined for an unknown group, so callers must supply one of the five names.
The sound engine and group state remain native-owned.

The initial four-function probe deferred setters `006BC288` and `006BBF80`:
the native compiler saves the group name in EBX; the inspected source form
reloads it from the argument stack, changing instruction boundaries even
though both bodies measure 293 bytes. Their claim was released. Future source
work needs a newly inspected basis for the saved-register shape.

Run `python decomp/experiments/game-sound-modes-20261116/verify.py` through
shared claim/run to reproduce the source proof. Full EXE and edited behavior
are separate pending stages.
