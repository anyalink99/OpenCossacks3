unit GB006F8DCC;
interface
type
TW006F8DCC_0 = class;
TW006F8DCC_0 = class(TObject)

end;
var dep_0090512C: TW006F8DCC_0;
function dep_006F415C: Boolean;
procedure dep_00704778(P0: TObject);
procedure sub_006F8DCC;
implementation
function dep_006F415C: Boolean;
begin Result := False; end;
procedure dep_00704778(P0: TObject);
begin end;
procedure sub_006F8DCC;
begin
  if not dep_006F415C then Exit;
  if Pointer(dep_0090512C) = nil then Exit;
  dep_00704778(dep_0090512C);
end;
end.
