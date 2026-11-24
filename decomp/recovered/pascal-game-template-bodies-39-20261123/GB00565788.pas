unit GB00565788;
interface
type
TW00565788_0 = class;
TV00565788 = class;
TW00565788_2 = class;
TW00565788_0 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: TW00565788_2;
end;
TV00565788 = class(TObject)
  function dep_00565734: TW00565788_0;
  function dep_0055392C: Integer;
  function sub_00565788: Integer;
end;
TW00565788_2 = class(TObject)
  F4: Integer;
end;
implementation
function TV00565788.dep_00565734: TW00565788_0;
begin Result := nil; end;
function TV00565788.dep_0055392C: Integer;
begin Result := 0; end;
function TV00565788.sub_00565788: Integer;
begin
  if Pointer(dep_00565734) <> nil then begin
Result := dep_00565734.F60.F4;
Exit;
end;
  Result := dep_0055392C;
end;
end.
