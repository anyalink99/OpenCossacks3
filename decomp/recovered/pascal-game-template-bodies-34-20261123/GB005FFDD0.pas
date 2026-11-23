unit GB005FFDD0;
interface
type
TW005FFDD0_0 = class;
TW005FFDD0_1 = class;
TW005FFDD0_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FFDD0_1;
end;
TW005FFDD0_1 = class(TObject)
  function dep_00710280: Integer;
end;
TV005FFDD0 = class(TObject) function sub_005FFDD0: Integer; end;
function dep_00705944: TW005FFDD0_0;
function dep_007A8E94(P0: Integer): Integer;
implementation
function TW005FFDD0_1.dep_00710280: Integer;
begin Result := 0; end;
function dep_00705944: TW005FFDD0_0;
begin Result := nil; end;
function dep_007A8E94(P0: Integer): Integer;
begin Result := 0; end;
function TV005FFDD0.sub_005FFDD0: Integer;
begin
  if dep_00705944.F4C <> nil then begin
Result := dep_007A8E94(dep_00705944.F4C.dep_00710280);
Exit;
end;
  Result := 0;
end;
end.
