unit GB005A4734;
interface
type
TV005A4734 = class;
TW005A4734_1 = class;
TW005A4734_2 = class;
TV005A4734 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005A4860(P0: Integer): TW005A4734_1;
  function sub_005A4734(A: AnsiString; B: Integer): Integer;
end;
TW005A4734_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005A4734_2;
end;
TW005A4734_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV005A4734.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005A4734.dep_005A4860(P0: Integer): TW005A4734_1;
begin Result := nil; end;
function TW005A4734_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV005A4734.sub_005A4734(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_005A4860(I1).F10.dep_0040BE30(A) then begin
Result := Integer(dep_005A4860(I1));
Break;
end;
end;
end;
end.
