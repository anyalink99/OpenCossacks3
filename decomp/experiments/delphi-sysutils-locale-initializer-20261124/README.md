# SysUtils.InitSysLocale

The Delphi 7 body at `0x411f14` (344 unique bytes) is wired into the main build. The reference implementation uses a local pointer to the system locale name string; in the installed copy, that pointer is stored inside a typed variant record, forcing Delphi to allocate a local stack slot and reproducing field addressing without inline ASM.

`verify.py` compiles `RTLProbe123` fresh and checks the MAP symbol, full CFG, ABI, relocation fields, and byte-exact replay. Links to Win32 and `LeadBytes` are pinned by accepted data. `GetThreadLocale` resolves via a verified direct call from `ConvertYearString`, and body entry is confirmed by `GetFormatSettings`. Two empty-set operands reference one constant outside the recovered body boundary.

Editing starts in `decomp/recovered/pascal-sysutils-locale-initializer/SysUtils.pas`. The body uses Win32 system locale APIs, typed BSS `SysLocale`, and accepted helper routines. Post-edit and locale-switching behavioral checks remain pending.
