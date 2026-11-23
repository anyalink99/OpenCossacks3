unit GB005E3620;
interface
type
TV005E3620 = class;
TW005E3620_1 = class;
TW005E3620_2 = class;
TV005E3620 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW005E3620_1;
  function sub_005E3620: Integer;
end;
TW005E3620_1 = class(TObject)
  F4: TW005E3620_2;
  function dep_005E26E8: Integer;
end;
TW005E3620_2 = class(TObject)
  function dep_0089DFCC: Integer;
end;
implementation
function TW005E3620_1.dep_005E26E8: Integer;
begin Result := 0; end;
function TW005E3620_2.dep_0089DFCC: Integer;
begin Result := 0; end;
function TV005E3620.sub_005E3620: Integer;
begin
  if F54.dep_005E26E8 > 0 then begin
Result := F54.F4.dep_0089DFCC;
Exit;
end;
  Result := 0;
end;
end.
