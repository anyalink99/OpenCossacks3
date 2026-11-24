unit GB008352B4;
interface
type
TW008352B4_0 = class;
TW008352B4_0 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
end;
TV008352B4 = class(TObject) function sub_008352B4: Integer; end;
function dep_00514920: TW008352B4_0;
implementation
function dep_00514920: TW008352B4_0;
begin Result := nil; end;
function TV008352B4.sub_008352B4: Integer;
begin
  if Pointer(dep_00514920) <> nil then begin
Result := dep_00514920.F2C;
Exit;
end;
  Result := 44100;
end;
end.
