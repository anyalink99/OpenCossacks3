unit GB00565814;
interface
type
TW00565814_0 = class;
TV00565814 = class;
TW00565814_0 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
end;
TV00565814 = class(TObject)
  function dep_00565734: TW00565814_0;
  function sub_00565814: Integer;
end;
implementation
function TV00565814.dep_00565734: TW00565814_0;
begin Result := nil; end;
function TV00565814.sub_00565814: Integer;
begin
  if Pointer(dep_00565734) <> nil then begin
Result := dep_00565734.F60;
Exit;
end;
  Result := 0;
end;
end.
