# Proven map/replay wire behavior

These facts follow the installed full-body proofs and owned golden-byte checks.
Native child serializers remain opaque unless their source was accepted earlier.

## Primitive and section IO

Strings have a signed little-endian Int32 length followed by that many AnsiString
bytes; the terminator is not serialized. The reader clears its result, checks
that the four-byte length read returned four, then uses native SetLength and Read.
The writer accepts nil streams and performs the original unchecked Write calls.

`FindNativeSection` examines a length-prefixed string at the current position and
compares with SameText. `AdvanceOnMatch=True` consumes a successful match. Otherwise
it restores the saved **32-bit** position. This is not an arbitrary forward search.
`SkipNativeSection` scans bytewise for a matching length prefix and ASCII-lowercase
string, bounds its candidate payload read by remaining stream size, and leaves
the stream after a successful tag. It returns False at exhaustion/nil stream.

## Map writers

Both writers set the core version to 1 and write:

1. `OSWMap13.Map.Ver[0.0]Build.Ver[<native build>]Core.Ver[1]` as a string.
2. Int32 value 32, then **32 raw bytes** from map identity at native `TXMap +$64`.
   The native identity has ShortString[32] storage (33 bytes); this preserves the
   original 32-byte serialization, including its length byte, rather than treating
   it as geometry or changing the copy length.
3. `GameMapSnapShotBegin`, an Int32 presence flag and optional VCL bitmap stream,
   followed by `GameMapSnapShotEnd`.
4. `GameMapRecordBegin`, one record-kind byte, the accepted record-manager
   container writer, then `GameMapRecordEnd`.
5. `GameMapBegin`, an eight-byte timestamp, an Int32 script count and script
   names, then four strings from project fields `$38/$78/$40/$44`.

The ordinary map writer uses the stored record-kind field at `$198`, always lists
scripts with mode 2, and writes 80 zero padding bytes. It then invokes retained
world/scene/map serializers and writes the `EnvironmentBegin/EnvironmentEnd`
section around its native environment serializer, followed by sprites, selected
state name, stored data, root scripts and `GameMapEnd`. The native string/message
helper is invoked before and after saving; its implementation remains retained.

The state writer takes record kind as an argument. Kind 2 suppresses the script
list and selects the partial sprite serializer. It writes Int32 SaveMode at
`$1BC` and 76 zero padding bytes. Nonpositive modes follow the native object graph
path; positive modes serialize the explicit `$F4..$150` string/integer/Double/Byte
fields shown in source. Both paths preserve selected-state fallback and end tag.
Field labels retaining offsets do not imply knowledge of every game-level meaning.

## Replay splice

Missing source maps fall back to the state writer with kind 2. Existing files
must have `OSWMap13` as a substring of their header. The writer preserves the
header, identity block and optional bitmap preview, inserts a fresh record block
with kind 2, skips the old record section if present, and copies the remaining bytes.

The final record-section search uses a compiler-only raw literal adapter. Its
proof binds equal read-only tag bytes to the native **complete immortal AnsiString**
and checks that native header; it never passes an arbitrary C string to the native
managed-string entry. The compiled literal/terminator are pinned replay dependencies.

The copy count is `Source.Size - Source.Position`. With a zero count, the retained
`TStream.CopyFrom` resets to the start and copies the whole source. The owned EOF
case verifies that native behavior rather than changing it.

No complete real-game save, game-state loader or compatibility guarantee is
claimed. Owned callbacks stand in for unrecovered child serializers and GUI work.
