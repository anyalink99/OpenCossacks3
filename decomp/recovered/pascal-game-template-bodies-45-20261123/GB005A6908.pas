unit GB005A6908;
interface
type
TV005A6908 = class;
TW005A6908_1 = class;
TW005A6908_2 = class;
TV005A6908 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005A68A8(P0: Integer): TW005A6908_1;
  function sub_005A6908(A: AnsiString; B: Integer): Integer;
end;
TW005A6908_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005A6908_2;
end;
TW005A6908_2 = class(TObject)
  function dep_0040BDDC(const P0: AnsiString): Integer;
end;
implementation
function TV005A6908.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005A6908.dep_005A68A8(P0: Integer): TW005A6908_1;
begin Result := nil; end;
function TW005A6908_2.dep_0040BDDC(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV005A6908.sub_005A6908(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_005A68A8(I1).F10.dep_0040BDDC(A) = 0 then begin
Result := Integer(dep_005A68A8(I1));
Break;
end;
end;
end;
end.
