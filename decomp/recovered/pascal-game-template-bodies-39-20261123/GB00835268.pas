unit GB00835268;
interface
type
TW00835268_0 = class;
TW00835268_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00835268 = class(TObject) function sub_00835268: Integer; end;
function dep_00514920: TW00835268_0;
implementation
function dep_00514920: TW00835268_0;
begin Result := nil; end;
function TV00835268.sub_00835268: Integer;
begin
  if Pointer(dep_00514920) <> nil then begin
Result := dep_00514920.FC;
Exit;
end;
  Result := 0;
end;
end.
