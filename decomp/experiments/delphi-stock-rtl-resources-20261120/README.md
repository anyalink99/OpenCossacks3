# Delphi RTL resource strings, writer context, and thread bookkeeping

The pinned Classes and SysUtils sources compile through explicit paths.
The fixture exposes resource callbacks, thread count increment and writer
context through stock APIs. The format initializer and matching ABI identify
0x0040FC6C as TimeToStr despite its DateToStr alias in the native IDR map. The verifier rechecks owner boundaries and
retains the native Delphi runtime and state. Source-edit and behavior
checks remain pending.
