# Source revision: a byte-table lookup with its table as a typed constant

No byte credit. The accepted row 0x50DAEC (round 89, 25 B, `GB0050DAEC.sub_0050DAEC`, IDR `_Unit117.sub_0050DAEC`) moves
into the revision layer
[pascal-game-template-bodies-SwapTable-20261204](../../recovered/pascal-game-template-bodies-SwapTable-20261204/README.md).
The round declared the table 0x8F5D00 as `dep_008F5D00: array[Byte, 0..1] of Byte`; the revision declares the 32-byte
typed constant `PairSwapTable: array[0..15, 0..1] of Byte` with its values (owner decision Q-DATA9-1: identifier not
evidenced - value, type and placement proved by the compile; the unit name stays the round's stand-in, the native
unit `_Unit117` is not identified). The builder is round 315's with the names changed; verify.py is the FastcodeVendor
revision's verifier with COUNT/BYTES 1/25. Purpose: the table (32 B) through the initialized-globals-13 route.
Behavior and source-edit tests: pending.
