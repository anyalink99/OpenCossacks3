unit GB0050A70C;
interface
type
TW0050A70C_0 = class;
TW0050A70C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV0050A70C = class(TObject) function sub_0050A70C: Integer; end;
var dep_00902EF8: TW0050A70C_0;
implementation
function TV0050A70C.sub_0050A70C: Integer;
begin
  if Pointer(dep_00902EF8) <> nil then begin
Result := dep_00902EF8.F8;
Exit;
end;
  Result := 0;
end;
end.
