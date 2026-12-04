# Source revision: TXPackage.Destroy in its real unit XRecordPackage

No byte credit. The accepted row 0x5B3DA0 (round 96, 51 B, `GB005B3DA0.TX.Destroy`) moves into one revision layer
whose unit is the real XRecordPackage with the exception class EXPackageRead and the packet class TXPackage (see
[the unit README](../../recovered/pascal-game-template-bodies-XRecordPackage-20261204/README.md)). The builder is
round 315's (as in the XMapGenerator, XGlobalMap and OSWOctree revisions) with the names changed; verify.py is the
XGlobalMap revision's verifier with COUNT/BYTES 1/51.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x5B3C1C: TXPackage's
buffer, `array of Byte`) with the native name and unit (measured in the dry build: `.3`, element Byte, unit
XRecordPackage); the body's `FBuffer := nil` references it. A compiled-typeinfo-tails batch then owns it. Round 96
compiled the class under the GB unit, so its anonymous number differed.

Evidence for `.1` (owner decision Q-ANONF-1, 2026-12-03 23:40): the class EXPackageRead is dropped by the Cossacks 3
linkers but declared immediately before TXPackage, with the same `.3`, in other builds of the same engine unit
(VMT, parent, instance size; measured 2026-12-04 with ANONE's read-only RTTI scanner, lab C:/Temp/w13-ANONG-lab):

| Build | EXPackageRead VMT | TXPackage VMT | TXPackageWriter VMT | `.3` TypeInfo |
| --- | --- | --- | --- | --- |
| Real Warfare editor.exe | 0x5E8AA0 (Exception, 0x0C) | 0x5E8B24 (0x18) | 0x5E8B90 | 0x5E8AB4 |
| Real Warfare engine.exe | 0x5C8A3C (Exception, 0x0C) | 0x5C8AC0 (0x18) | 0x5C8B2C | 0x5C8A50 |
| Eador: Masters of the Broken World eador_mbw.dll | 0x596014 (Exception, 0x0C) | 0x596098 (0x18) | 0x596104 | 0x596028 |
| XIII Century editor.exe | 0x5E05E0 (Exception, 0x0C) | 0x5E0664 (0x18) | 0x5E06D0 | 0x5E05F4 |
| Imperium imperium.dll (wave-12 ANONE survey; binary no longer on this machine) | declared before TXPackage, Exception, 0x0C | - | - | `.3` |
| Cossacks 3 GOG editor.exe 2.0.0.2843 | not linked | 0x5CD7A8 (0x18) | 0x5CD810 | 0x5CD738 |
| Cossacks 3 game (DRM-free) | not linked | 0x5B3C90 (0x18) | 0x5B3CF8 | 0x5B3C20 (record from 0x5B3C1C) |

Both Cossacks 3 builds have exactly the gap EXPackageRead leaves (TXPackage `.2`, buffer `.3`, nothing else
anonymous in the unit); no routine of either raises the exception, so their linkers dropped it.

Bindings: none new (no `dep_<VA>` boundary: the body calls only the RTL dynamic-array finalization and the inherited
TObject.Destroy). Eliminated dependency: the GB unit's class view `GB005B3DA0.TX` (F4/F8 only). Remaining: the unit's
other routines stay in their accepted layers (round 96's neighbours, pascal-save-replay, pascal-replay-codecs).
Behavior and source-edit tests: pending.
