unit GB008351B4;
interface
type
TW008351B4_0 = class;
TW008351B4_0 = class(TObject)
  F4: Byte;
end;
TV008351B4 = class(TObject) function sub_008351B4: Byte; end;
function dep_00514920: TW008351B4_0;
implementation
function dep_00514920: TW008351B4_0;
begin Result := nil; end;
function TV008351B4.sub_008351B4: Byte;
begin
  if Pointer(dep_00514920) <> nil then begin
Result := dep_00514920.F4;
Exit;
end;
  Result := 0;
end;
end.
