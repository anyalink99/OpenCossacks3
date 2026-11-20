# Delphi SysUtils string resource lookup

`RTLResourceLookupProbe.dpr` retains `FindStringResource(Ident: Integer): string`
through the stock `LoadStr` API. `verify.py` checks the exact native body at
`0x0040CCA4` against a fresh Delphi 7 compile and MAP, validates both instruction
graphs and their address operands, and replays the linker transformation.
The historical name at this address differs. The managed `TStrData` record,
the previously accepted `EnumStringModules` callback and the
`EnumResourceModules` overload establish the lookup identity.

Run `python decomp/experiments/rtl-resource-lookup-20261121/verify.py` with the
pinned recovery environment. The surrounding System helper and Delphi resource
modules retain their native ownership. The callback and runtime adapter receive
no additional source credit. Source-edit and in-game verification are pending.
