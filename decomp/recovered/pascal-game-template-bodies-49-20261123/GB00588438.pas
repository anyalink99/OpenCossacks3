unit GB00588438;
interface
type
TV00588438 = class;
TW00588438_1 = class;
TW00588438_2 = class;
TV00588438 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW00588438_1;
  Pad1: array[0..3] of Byte;
  F40: Integer;
  procedure sub_00588438(var A: AnsiString);
end;
TW00588438_1 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(P0: Integer): TW00588438_2;
end;
TW00588438_2 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: AnsiString;
end;
implementation
function TW00588438_1.dep_00585A24: Integer;
begin Result := 0; end;
function TW00588438_1.dep_005859F0(P0: Integer): TW00588438_2;
begin Result := nil; end;
procedure TV00588438.sub_00588438(var A: AnsiString);
var L0: Integer;
begin
  L0 := F40;
  if (L0 >= 0) and (L0 < F38.dep_00585A24) then begin
A := F38.dep_005859F0(F40).F58;
end else begin
A := '';
end;
end;
end.
