unit GB00730D90;
interface
type
TV00730D90 = class;
TW00730D90_1 = class;
TV00730D90 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: Integer;
  function dep_00730D6C(P0: Integer): TW00730D90_1;
  procedure sub_00730D90(var A: AnsiString);
end;
TW00730D90_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: AnsiString;
end;
implementation
function TV00730D90.dep_00730D6C(P0: Integer): TW00730D90_1;
begin Result := nil; end;
procedure TV00730D90.sub_00730D90(var A: AnsiString);
var L0: Integer;
begin
  L0 := F1C;
  if (L0 > -1) and (L0 < FC) then begin
A := dep_00730D6C(L0).F1C;
end else begin
A := '';
end;
end;
end.
