unit GB00869E3C;
interface
type
TV00869E3C = class;
TW00869E3C_1 = class;
TV00869E3C = class(TObject)
  Pad0: array[0..383] of Byte;
  F184: Integer;
  function dep_00869E14: AnsiString;
  procedure sub_00869E3C(A: TW00869E3C_1; B: Integer);
end;
TW00869E3C_1 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
  function dep_00867CDC: Integer;
end;
implementation
function TV00869E3C.dep_00869E14: AnsiString;
begin Result := ''; end;
function TW00869E3C_1.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TW00869E3C_1.dep_00867CDC: Integer;
begin Result := 0; end;
procedure TV00869E3C.sub_00869E3C(A: TW00869E3C_1; B: Integer);
var L4: AnsiString;
begin
  L4 := dep_00869E14;
  if A.dep_0040BE30(L4) then Exit;
  F184 := A.dep_00867CDC;
end;
end.
