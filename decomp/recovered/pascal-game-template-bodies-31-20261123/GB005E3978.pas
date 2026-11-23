unit GB005E3978;
interface
type
TV005E3978 = class;
TW005E3978_1 = class;
TW005E3978_2 = class;
TV005E3978 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW005E3978_1;
  function sub_005E3978: Integer;
end;
TW005E3978_1 = class(TObject)
  F4: TW005E3978_2;
  function dep_005E26E8: Integer;
end;
TW005E3978_2 = class(TObject)
  function dep_0089DFCC: Integer;
end;
implementation
function TW005E3978_1.dep_005E26E8: Integer;
begin Result := 0; end;
function TW005E3978_2.dep_0089DFCC: Integer;
begin Result := 0; end;
function TV005E3978.sub_005E3978: Integer;
begin
  if F64.dep_005E26E8 > 0 then begin
Result := F64.F4.dep_0089DFCC;
Exit;
end;
  Result := 0;
end;
end.
