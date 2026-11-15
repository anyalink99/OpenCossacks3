# JPEG palette, stream and image adapters

The installed scope comes from the official Delphi 7 `jpeg.pas` unit.
It includes palette construction, component color map extraction, image
equality, image and bitmap replacement, clipboard dispatch, defaults, context
release and C-to-Delphi stream and memory adapters. The borrowed TJPEGImage
and TJPEGData layouts are checked against the native classes.

The image owns its bitmap and shares TJPEGData through the original VCL
reference count. Streams and destination buffers remain owned by their
callers. The selected allocation, error, release and graphics calls preserve
the original routines and API boundaries. The Independent JPEG Group C
objects are original compiler inputs. The mixed build does not install
their carrier copies. Most compression, decompression and exception-handling
methods still use the game's original code.

Edit jpeg.pas and run decomp/experiments/fast-script-98aa/verify.py via the
shared recovery claim to reproduce the original baseline. For a deliberate
change, use the mixed build from CONTRIBUTING.md and exercise the edited
routine using owned JPEG, bitmap, palette or stream fixtures. The edited
EXE and behavior fixtures are pending.
