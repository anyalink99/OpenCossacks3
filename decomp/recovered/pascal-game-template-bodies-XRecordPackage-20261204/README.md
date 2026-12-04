# Real unit XRecordPackage for one template body (source revision, no byte credit)

`XRecordPackage.pas` declares the unit's types in their native order, each with its complete layout: the exception
EXPackageRead (parent Exception, no fields; not linked in Cossacks 3, declared from sibling builds of the same unit,
owner decision Q-ANONF-1; build VAs in the
[experiment README](../../experiments/game-template-bodies-XRecordPackage-20261204/README.md)) and the packet
TXPackage (VMT 0x5B3C90, size 0x18, parent TObject, InitTable: the buffer at 08), and implements one accepted body:
TXPackage.Destroy (0x5B3DA0, round 96), which clears the buffer and calls the inherited destructor.

Fields (evidence: the accepted packet views `C3ReplayPackages.TXPackageView` and `C3PacketCodecs.TPacketWire`, and
the unit's code 0x5B3D60..): Tag 04 (Cardinal, the packet tag), Buffer 08 (`array of Byte`: 14-byte header and
payload), Position 0C (write position), ReadPosition 10 (read position; -1 after a reset for reading), BitAccumulator
14 and BitMask 15 (bit-field reader/writer; the packet copy 0x5B48D8 copies both bytes). No instruction of the unit
touches 16..17: alignment padding of the 0x18-byte instance, not a field.

Anonymous TypeInfo: one number per class declaration and per anonymous dynamic-array level, in declaration order
(measured by ANONU/ANONB, wave 10/11): EXPackageRead `.1`, TXPackage `.2`, the buffer type `.3` (native 0x5B3C1C,
unit XRecordPackage; the compile emits it under the same name, element Byte, unit XRecordPackage, measured).

Supported edits: the destructor body and TXPackage's field names. Remaining boundaries: TXPackageWriter and the
unit's other routines stay in their accepted layers. Behavior and source-edit tests: pending.
