unit GB005657EC;
interface
type
TW005657EC_0 = class;
TV005657EC = class;
TW005657EC_2 = class;
TW005657EC_0 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: TW005657EC_2;
end;
TV005657EC = class(TObject)
  function dep_00565734: TW005657EC_0;
  function dep_00509C98: Integer;
  function sub_005657EC: Integer;
end;
TW005657EC_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV005657EC.dep_00565734: TW005657EC_0;
begin Result := nil; end;
function TV005657EC.dep_00509C98: Integer;
begin Result := 0; end;
function TV005657EC.sub_005657EC: Integer;
begin
  if Pointer(dep_00565734) <> nil then begin
Result := dep_00565734.F60.F8;
Exit;
end;
  Result := dep_00509C98;
end;
end.
