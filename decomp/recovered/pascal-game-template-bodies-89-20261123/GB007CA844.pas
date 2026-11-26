//@TS.sub_007CA844
unit GB007CA844;
interface
type
TC = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Single;
end;
TB = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TC;
end;
TS = class(TObject)
  Pad: array[0..$C8-5] of Byte;
  FC8: TB;
  function dep_007CA824: Boolean;
  function sub_007CA844: Single;
end;
implementation
function TS.dep_007CA824: Boolean; begin Result := False; end;
function TS.sub_007CA844: Single;
begin
  if dep_007CA824 then Result := FC8.F4C.F10 else Result := 0;
end;
end.
