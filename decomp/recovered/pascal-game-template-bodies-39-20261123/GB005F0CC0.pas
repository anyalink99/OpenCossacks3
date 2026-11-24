unit GB005F0CC0;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW005F0CC0_0 = class;
TV005F0CC0 = class;
TW005F0CC0_2 = class;
TW005F0CC0_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
end;
TV005F0CC0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005F0CC0_2;
  function sub_005F0CC0(A: AnsiString; B: Integer): Integer;
end;
TW005F0CC0_2 = class(TObject)
  procedure dep_00424BA4(P0: TObject);
end;
var dep_005F09AC: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW005F0CC0_2.dep_00424BA4(P0: TObject);
begin end;
function TV005F0CC0.sub_005F0CC0(A: AnsiString; B: Integer): Integer;
var L0: TW005F0CC0_0;
begin
  L0 := TW005F0CC0_0(dep_005F09AC.dep_00404544);
  L0.F14 := A;
  F18.dep_00424BA4(L0);
  Result := Integer(L0);
end;
end.
