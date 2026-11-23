unit GB005719E8;
interface
type
TW005719E8_0 = class;
TW005719E8_1 = class;
TW005719E8_2 = class;
TW005719E8_0 = class(TObject)
  function dep_00516F2C: Boolean;
  function dep_00516FA4: TW005719E8_2;
end;
TW005719E8_1 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
end;
TW005719E8_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005719E8_1;
end;
TV005719E8 = class(TObject) function sub_005719E8(A: TW005719E8_0): Integer; end;
implementation
function TW005719E8_0.dep_00516F2C: Boolean;
begin Result := False; end;
function TW005719E8_0.dep_00516FA4: TW005719E8_2;
begin Result := nil; end;
function TV005719E8.sub_005719E8(A: TW005719E8_0): Integer;
begin
  if A.dep_00516F2C then begin
Result := A.dep_00516FA4.FC.F30;
Exit;
end;
  Result := 0;
end;
end.
