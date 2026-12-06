# x64_InstrStream (source revision layer)

The script compiler's x86 instruction stream, TX64_InstrStream (unit x64_InstrStream, parent TX64_Commands of unit
x64_Command; real names from the native RTTI). Installed bodies: `RecordFixup` (0x52E378, 108 B) and `RecordSymbol`
(0x52E3E4, 110 B), revised from the tx64-linker and script-diagnostics layers; everything else of the class stays native
(Create 0x52D984, Destroy 0x52D9B4, the encoder and linker routines of the accepted views).

Layout (native offsets, instance size $50):

| Offset | Field | Type |
| --- | --- | --- |
| +04..+0F | FCommands, FCount, FCapacity | TX64_Commands (TX64_CommandsArray of 57-byte TX64_Command) |
| +10..+1B | FCode | inline record: Buffer: PByte; Size, Position: Integer |
| +1C | FFixups | `.4`: array of inline record (Offset: Integer; Kind, Width: Byte; Symbol: TObject; Target: Pointer), 16 B |
| +20 | FFixupCount | Integer |
| +24 | FSymbols | `.5`: array of TX64_CodeSymbol (Offset: Integer; Width: Byte; Symbol: TObject), 12 B |
| +28 | FSymbolCount | Integer |
| +2C..+4F | FState | TX64_EncodingState (the tx64-encoding view's TEncodingState: prefixes, opcode, ModRM, SIB, displacement, immediate, flags, fixup kinds and symbols) |

Ownership: the stream owns its two dynamic arrays (grown by 1024 entries); symbols and fixup targets are borrowed;
the code buffer is freed by the native destructor through dsBase. Companion units: x64_Command (the parent list, from
the DsCodegen view) and dsBase (two native symbol predicates as boundaries, not installed).

Numbering: anonymous types of the unit in declaration order are the class (`.1`), FCode's record (`.2`), the fixup
record (`.3`), the fixup array (`.4`) and the code-symbol array (`.5`); the named records before the class take none.
Measured with DCC32 7.0: `.4` dynamic array of 16-byte unmanaged elements, `.5` of 12-byte elements, unit
x64_InstrStream, as in the native image.

Edits: changing a field or the growth step changes the compiled bytes; the verifier then refuses the layer until a new
proof is made. Source-edit and runtime stages: pending.
