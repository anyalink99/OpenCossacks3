# SysUtils.ExceptionErrorMessage

The full Delphi 7 Pascal exception formatter at `0x410b50` (400 unique bytes) is wired into the main build. Typed records reproduce three stack slots while keeping the output buffer pointer in a register. The legacy assembly `ConvertAddr` is factored out of the formatter's lexical body into a separate procedure verified as a preserved dependency.

`verify.py` compiles the source fresh, reconciles MAP and full CFG, checks ABI, resolves imports, and performs strict relocation/replay. Two `GetModuleFileNameA` aliases are distinguished by declaration order confirmed in fresh MAP. Exception type is pinned via the call from accepted `InitExceptions`, and formatter entry via the call from `ShowException`. `SException` is bound by resource-pointer type and PE STRINGTABLE text. Full CFGs and call arguments are pinned for the remaining native implementations `AnsiStrRScan` and `StrLFmt`.

The editable implementation lives in `decomp/recovered/pascal-sysutils-exception-message/SysUtils.pas`. Post-edit behavioral verification remains pending.
