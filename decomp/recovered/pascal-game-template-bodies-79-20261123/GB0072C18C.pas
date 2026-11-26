unit GB0072C18C;
interface
type
TIt = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072945C(I: Integer): TIt;
end;
TV0072C18C = class(TObject)
  function dep_0072D314(N: Integer): Integer;
  function dep_0072D2B8: Single;
  function M(L: TL): TIt;
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0072945C(I: Integer): TIt; begin Result := nil; end;
function TV0072C18C.dep_0072D314(N: Integer): Integer; begin Result := 0; end;
function TV0072C18C.dep_0072D2B8: Single; begin Result := 0; end;
function TV0072C18C.M(L: TL): TIt;
var R, Sum: Single; I: Integer;
begin
  Sum := 0;
  for I := 0 to L.dep_00425DDC - 1 do
    Sum := Sum + L.dep_0072945C(I).F18;
  if Sum = 0 then
    Result := L.dep_0072945C(dep_0072D314(L.dep_00425DDC))
  else
  begin
    R := dep_0072D2B8 * Sum;
    Sum := 0;
    for I := 0 to L.dep_00425DDC - 1 do
    begin
      Sum := Sum + L.dep_0072945C(I).F18;
      if Sum >= R then Break;
    end;
    Result := L.dep_0072945C(I);
  end;
end;
end.
