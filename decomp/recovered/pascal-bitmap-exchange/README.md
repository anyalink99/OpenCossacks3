# RGBA buffer to owned VCL bitmap

This increment installs one complete native Export32 body at004C25FC:
231indexed/native bytes. It complements the CPU pixel operations in
[pascal-bitmap-cpu](../pascal-bitmap-cpu/README.md). The native class is
OSWGraphics.TOSWBitmap32, derived from the historical GLScene bitmap family;
the optional supplied destination and exact byte-array implementation are
recovered from the pinned native body. No image decoder or native bitmap
import is added:004C2528 is deferred because its register allocation differs.
The five unindexed alpha routines also remain outside this increment.

## API and ownership

TBitmapExchange.Export32(Destination:TBitmap=nil):TBitmap reads the borrowed
RGBA buffer and returns a real VCL pf32bit TBitmap. A supplied destination
remains caller-owned and is returned unchanged as an object identity. With nil,
the function allocates a new TBitmap and the caller owns that result.

The source object models only20bytes of the24-byte native TOSWBitmap32: buffer4,
width8,height12,size16. Native offset20 is unknown and untouched; source VMTs
are not installed. Never allocate, copy or free a native object as this source
view. Fixture-owned instances are independent CPU models with an offset20
canary. The actual D7/native TBitmap is60bytes and TGraphic is40; constructor,
class-reference, virtual dimension slots, byte-sized pf32bit enum and scanline
ABI are independently checked. Source and destination storage must be distinct,
valid and correctly owned. Inputs are nonnegative dimensions with a valid
width*height*4 buffer, or a completely empty0x0 bitmap.

FData is RGBA. The exporter reads its last row first, writes destination
ScanLine[0] first and swaps red/blue to BGRA; alpha is copied separately. Row
and channel semantics are checked directly against a coordinate/channel
pattern, not only by an import/export pair that could hide two cancelling bugs.

The native routine has no exception cleanup for a newly created destination.
For ownership across failures, prefer a supplied bitmap:

```pascal
Destination:=TBitmap.Create;
try
  View.Export32(Destination);
  { Use the bitmap or its SaveToStream output. }
finally
  Destination.Free;
end;
```

Fault fixtures capture and release newly allocated destinations explicitly;
this fixture cleanup does not claim repaired engine lifetime behavior.
BitmapScanline/ScanlineHook is an uninstalled CPU boundary model. The native
wrapper is a six-byte CALL/RET to the independently checked stock getter.

## Reproduce and edit

From the checkout root, using the pinned Python and claim/guarded-run workflow:

```powershell
python decomp/experiments/bitmap-exchange-45/verify.py
python decomp/experiments/bitmap-exchange-45/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

ExchangeProbe.dpr is compile-only. ExchangeChecks.dpr owns its source allocations,
VCL bitmap objects, GDI resources and in-memory BMP streams on its own thread.

The supported source edit changes only the exported alpha source from offset3
(alpha) to offset1(green). Two complete EXEs must differ by exactly one memory
displacement byte at004C26BA. The edited fixture observes green as alpha and
continues to check source preservation, RGB and BMP stream roundtrips. An actual
zero-displacement variant is rejected because the compiler changes instruction
layout; a restored positive control is mandatory.

## Evidence and limits

16218 assertions cover9widths/5heights, new and supplied destinations, direct
BGRA/row/alpha expectations, unchanged source RGBA, offset20 canary, empty input,
real stock BMP save/load RGB roundtrips in memory and faults at every scanline.
Seventeen corruptions and one unsupported compiler-layout edit are rejected;
three Python -O executions are refused. Seven complete stock spans, actual
class metadata and the retained scanline wrapper are checked with zero source
credit. The full Pascal/MAP/CFG/relocation checker is unchanged.

This is a usable source export increment with owned CPU/VCL behavior. It does
not establish natural game asset files, rendering, native object lifetime,
arbitrary edits, image import or complete save/replay/map recovery. No installed
game, mods/profile or external asset files are touched. Generated carriers,
MAP, compiler logs, disassembly and the failed import prototype stay outside Git.
