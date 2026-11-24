unit GB005308C8;
interface
type
TW005308C8_0 = class;
TW005308C8_1 = class;
TW005308C8_2 = class;
TV005308C8 = class;
TW005308C8_0 = class(TObject)

end;
TW005308C8_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005308C8_2;
end;
TW005308C8_2 = class(TObject)
  function dep_0089DFCC: Integer;
end;
TV005308C8 = class(TObject)
  function dep_0052F588: TW005308C8_1;
  function sub_005308C8: Integer;
end;
function dep_0052F40C(P0: TObject): Integer;
implementation
function TW005308C8_2.dep_0089DFCC: Integer;
begin Result := 0; end;
function TV005308C8.dep_0052F588: TW005308C8_1;
begin Result := nil; end;
function dep_0052F40C(P0: TObject): Integer;
begin Result := 0; end;
function TV005308C8.sub_005308C8: Integer;
var T0: TW005308C8_0;
begin
  Result := 0;
  T0 := TW005308C8_0(dep_0052F588.F8.dep_0089DFCC);
  if T0 <> nil then begin
Result := dep_0052F40C(T0);
end;
end;
end.
