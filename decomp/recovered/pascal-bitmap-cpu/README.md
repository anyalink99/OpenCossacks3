# CPU bitmap and system colors

This increment installs11 complete Pascal bodies /1496 indexed bytes into the
main recovered project. They cover the GLScene-derived native TOSWBitmap32
prefix: empty/dimensions/scanline, intensity alpha, square-root alpha,
brightness/gamma entry points and both RGBA lookup-table loops; plus all25
Windows color-vector assignments in InitWinColors.

C3BitmapCpu.pas is adapted from historical GLGraphics (Eric Grange and GLScene
contributors); C3WinColors.pas follows the historical GLCrossPlatform initializer.
The exact archive/source hashes and native-loop adaptation are in
[provenance.json](../../experiments/glscene-bitmap-44/provenance.json).
This source increment does not add image-file decoders, GPU upload or rendering.

## Types and ownership

TPixel is packed RGBA/4bytes. TBitmapCpu models20bytes: data pointer4, width8,
height12 and byte size16. The native TOSWBitmap32 object is24bytes; offset20 stays
unmodeled and untouched. The compiler probe checks the actual TPersistent parent
and native VMT extent. The CPU fixture also preserves a sentinel at offset20.
The source VMT, constructor and destructor are never installed or credited.
A borrowed native view must not allocate, copy or free the native object as this
20-byte source class. Native object lifetime remains with the existing engine.

SetWidth/SetHeight retain the native ReallocMem ownership of the data buffer;
use them only for a correctly owned bitmap/buffer, never an arbitrary borrowed
pixel slice. Width rounds upward with the original $FFFC mask: a nonaligned
width above65535 loses high bits (65537 becomes4). GetScanLine remains unchecked.
Supported fixture inputs have valid allocated buffers and finite nonnegative
brightness/positive gamma. Native assertion-free behavior is preserved.

Brightness and gamma modify RGB and preserve alpha. Intensity alpha averages
RGB; SqrtAlpha uses the retained native sqrt table. The native loop processes
pixelCount pixels instead of the older library pointer-end while-loop.
Gamma below0.1 uses inverse gamma10, matching the native clamp.

C3ColorSlots declares25 borrowed16-byte vectors of four Single components.
Their exact import slots, relocation types, unique writable storage and pinned
preimages are verified. The native ConvertWinColor/Power/Round/GetSqrt255Array
entries remain explicit boundaries. Local implementations and ColorResolver
are uninstalled CPU models, with zero source credit. ColorResolver is only used
for deterministic owned tests; the default model reads Graphics.ColorToRGB.

## Reproduce and edit

From the checkout root with the pinned Python environment:

```powershell
python decomp/experiments/glscene-bitmap-44/verify.py
python decomp/experiments/glscene-bitmap-44/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

Use the repository claim/guarded-run protocol for expensive work. BitmapProbe.dpr
is compile-only and must not be loaded as a runtime plugin. BitmapChecks.dpr is
an owned console fixture and cleans up its own allocations.

The supported edit changes the actual SetAlphaFromIntensity divisor3 to5. Two
complete EXEs must differ by exactly one MOV-immediate byte inside that body;
the edited fixture observes the new alpha formula for every RGB combination.
Edits must preserve the pinned instruction/reference layout; growing bodies
need a separately proved placement path.

## Verification and remaining scope

33582040 CPU assertions include all16777216 RGB values for intensity and sqrt
alpha, independent Python binary32/math LUTs,6brightness/7gamma values through
array and class APIs, unchanged RGB/alpha and guard bytes, empty/nil/count paths,
width/scanline behavior,25 deterministic color assignments and read-only actual
GetSysColor conversions. Full Pascal/MAP/CFG/relocation proof covers each body.
114 corruptions and one rejected layout edit, plus three Python -O refusals are required. RET opcode corruption
is checked separately from strict baseline rejection of stack-pop operand changes.

No game, installed assets or renderer is executed. CPU helper models do not
prove the retained helper implementations or arbitrary image files. Image I/O,
bitmap native lifetime, native offset20, GPU upload, context loss and natural
asset/render scenarios remain outside this increment. Save/replay work also
remains incomplete: the six difficult original-tail functions are deferred with
zero additional credit. This shipped source increment does not close either
entire subsystem.
