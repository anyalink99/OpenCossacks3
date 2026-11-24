unit GB008351F0;
interface
type
TW008351F0_0 = class;
TW008351F0_0 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
end;
TV008351F0 = class(TObject) function sub_008351F0: Integer; end;
function dep_00514920: TW008351F0_0;
implementation
function dep_00514920: TW008351F0_0;
begin Result := nil; end;
function TV008351F0.sub_008351F0: Integer;
begin
  if Pointer(dep_00514920) <> nil then begin
Result := dep_00514920.F28;
Exit;
end;
  Result := 8;
end;
end.
