unit GB0080BF3C;
interface
type
TV0080BF3C = class;
TW0080BF3C_1 = class;
TW0080BF3C_2 = class;
TV0080BF3C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(P0: Integer): TW0080BF3C_1;
  function sub_0080BF3C(A: AnsiString; B: Integer): Integer;
end;
TW0080BF3C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0080BF3C_2;
  F10: Integer;
end;
TW0080BF3C_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV0080BF3C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0080BF3C.dep_00425DE4(P0: Integer): TW0080BF3C_1;
begin Result := nil; end;
function TW0080BF3C_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0080BF3C.sub_0080BF3C(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_00425DE4(I1).FC.dep_0040BE30(A) then begin
Result := dep_00425DE4(I1).F10;
Break;
end;
end;
end;
end.
