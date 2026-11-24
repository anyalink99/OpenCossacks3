unit GB0083529C;
interface
type
TW0083529C_0 = class;
TW0083529C_0 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Byte;
end;
TV0083529C = class(TObject) function sub_0083529C: Byte; end;
function dep_00514920: TW0083529C_0;
implementation
function dep_00514920: TW0083529C_0;
begin Result := nil; end;
function TV0083529C.sub_0083529C: Byte;
begin
  if Pointer(dep_00514920) <> nil then begin
Result := dep_00514920.F40;
Exit;
end;
  Result := 0;
end;
end.
