# Built-In HDR Shaders

20 pairs of vertex/fragment shader selector functions have been recovered for `TXPHDRToneMapShader`. Each returns a non-empty override string from the instance or falls back to the corresponding built-in GLSL. Delphi RTTI confirms the type and offset of all forty fields. Callers pass the object in `EAX` and the result string address in `EDX`. Addresses, calls, offsets, and files are listed in `cases.json`; function names reflect their role and pair index.

22 distinct editable GLSL files live in `decomp/recovered/pascal-hdr-shader-sources/shaders/` (two vertex variants are shared across multiple pairs). To edit shader text, update the corresponding file and run `defaults.py` in this directory; it regenerates the Delphi constants preserving original CRLF line endings. The Pascal object representation is a borrowed view.

`verify.py` recompiles Pascal fresh and checks MAP, full CFG, relocations, and native instruction replay. For every returned constant, text in both DLL and EXE, length, `AnsiString` header, and null terminator are verified. Installed bodies total 2,080 bytes; source texts across the forty storage locations total 68,132 bytes excluding headers and terminators. The function ledger accounts only for executable bodies. Rendering output and game launch are tracked separately.
