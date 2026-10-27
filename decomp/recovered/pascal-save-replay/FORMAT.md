# Packet and container format evidence

Target: x86 Cossacks 3, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
These observations identify the next recovery work; they are not a complete
format specification or proof of a working save-game editor.

## Packet and file container are distinct

The native metadata identifies `TXPackage` and `TXPackageWriter`, both 24
bytes, at VMTs `005B3C90` and `005B3CF8`. The latter inherits the former.
`RecordCustomWrite*` forwards to this packet API; calling it an ordinary RTL
`TMemoryStream` obscures its header and append rules.

`005B4620` writes raw bytes in a descending loop, increments the current
position and stores `position - 14` in the first four buffer bytes.
`005B3E48` permits writing only when position is at least 14 and equals the
stored payload size plus 14. `005B3DD4` computes buffer length minus 14;
`005B4334` grows the dynamic array to twice the requested count plus 14.
The remaining ten bytes of the packet header are not decoded here.

`005B4788` writes the low three bytes of an Integer, with no clamp or signed
conversion. `005B4874` packs Boolean values LSB first. Each eighth bit flushes
one byte; `005B4574` flushes a partial byte only when the mask is nonzero.
`005B46E0` writes PackedFloat using a two-byte integer after range normalization
and clamping, with conversion at `004A6A5C`. Its full body and the scalar read
wrapper `005B40F4` are recovered. Conversion and the underlying read-into-variable
routine remain native; exceptional floats and control-word changes are not
covered by the finite bounded fixture cases.

## File-level paths

| Native entry | Role observed in existing decompilation |
| --- | --- |
| `006C7940` | UserProfileSaveMap resolves a profile path, then calls `0071228C` |
| `006C7E14` | UserProfileSaveCustom uses the same writer through a different resolver |
| `006C7C1C` | UserProfileSaveReplay calls file wrapper `007145D4` |
| `007145D4` | Suspends workers/UI and calls replay container writer `00714660` |
| `00714660` | Reads an optional original map and replaces its record section |
| `00714940` | Large container loading path, 3,984 indexed bytes |
| `00738834` | Resolves replay filenames, adding `.rep` when absent |
| `00738764` / `00738908` | Map/custom resolvers compare against `.map` |

Path construction applies **Trim**, not ExpandFileName. Extension comparison
uses SameText on the original supplied name. It is case insensitive but does
not normalize `..` components. A name ending in `.rep ` is trimmed when the full
path is built, but fails the original-name suffix check and gains another `.rep`.
The exact native RTL identities are checked separately from source coverage.
The mutable custom-directory AnsiString slot at `008FA520` initially points to
`\customs\`. Its full initial literal identity is checked across PE relocations;
the native slot and its runtime updates remain owned by the original engine.

## Record section written by `00735D44`

The complete recovered method writes, in this order:

1. The metadata serializer at manager +$134 (its implementation remains native).
2. Current timestamp at +$108: 8 bytes, Double.
3. Three 4-byte values at +$13C, +$140 and +$144; their meaning is not established.
4. **96 zero bytes** through `004C31D4`, not a `$60` marker value.
5. A 4-byte package count.
6. For each package: its 4-byte +4 tag, then the retained native packet serializer
   at `005B42F4`.

The callback fixture checks this exact ordering and zero padding while replacing
the metadata/packet serializers with explicit owned callbacks. It does not claim
that the callbacks reproduce their full native serialized payloads.

Container writers emit a version string beginning with `OSWMap13` and tags
including `GameMapSnapShotBegin/End`, `GameMapRecordBegin/End`, and
`GameMapBegin/End`. The path through `00714660` can copy an original map's
header/snapshot, insert a record block and copy the remaining content.
Consequently a replay cannot be described merely as a raw packet-buffer dump.
Tag encoding, lengths, compression and the complete state-machine/object graph
are still open. A save path sharing this container does not establish that
every save variant contains the same sections or state.

## Recovery status

The frozen first batch is 66 candidates / 11,500 indexed bytes. **60 complete
bodies / 4,543 indexed bytes + 172 outside-index handler bytes** are installed
in the mixed project and accepted ledger. Six candidates remain native.
Helpers, fixture code, metadata names and decompiled C earn no source coverage.
