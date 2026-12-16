# SysUtils.StrLFmt

The 73-byte Delphi 7 overload at `0x40ddac` has been integrated into the main build. A typed local record anchors the machine stack slot for the `PChar` result. Argument order, buffer length clamping, and null-terminator appending are preserved in full replay.

The verifier compiles the Pascal source fresh and checks the MAP, full CFG, three-register-argument and open-array ABI, calls to `StrLen` and `FormatBuf`, relocations, and byte-for-byte match. Entry ownership is confirmed by two independently accepted calls from `ExceptionErrorMessage` and `WinHelpViewer.DisplayTopic`.

The editable implementation lives in `decomp/recovered/pascal-sysutils-strlfmt/SysUtils.pas`. Behavioral verification after source modification remains pending.
