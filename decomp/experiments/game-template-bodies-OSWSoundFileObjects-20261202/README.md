# Source revision: the MP3 and OGG loaders in their real unit OSWSoundFileObjects

No byte credit. The accepted rows 0x5134F0 (round 96, 70 B, `GB005134F0.TX.sub_005134F0`) and 0x5135C8 (round 142,
245 B, `GB005135C4t.TOgg.sub_005135C4`) move into one revision layer whose unit is the real OSWSoundFileObjects with
its first five classes and the fork's TDataFile (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWSoundFileObjects-20261202/README.md)). The builder
is the XTopology revision's (round 231's) with the names changed; verify.py is that revision's with COUNT/BYTES 2/315.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.6` and `.8` (0x512CC0, 0x512DCC:
the data arrays of the MP3 and OGG files) with the native names and unit, which compiled-typeinfo-tails-12-20261202
then owns through the bodies' patches. The rounds declare view classes under GB unit names and compile `.1`.

Owner decisions used: B3 (2026-12-02: the GLScene-named TDataFile of the OSW fork, declared with GLScene's fields);
the invented name of the Ogg header view without TypeInfo (2026-12-01).
