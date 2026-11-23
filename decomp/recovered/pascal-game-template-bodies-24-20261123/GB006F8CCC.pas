unit GB006F8CCC;
interface
type
TW006F8CCC_0 = class;
TW006F8CCC_0 = class(TObject)

end;
var dep_0090512C: TW006F8CCC_0;
function dep_006F415C: Boolean;
procedure dep_00704534(P0: TObject);
procedure sub_006F8CCC;
implementation
function dep_006F415C: Boolean;
begin Result := False; end;
procedure dep_00704534(P0: TObject);
begin end;
procedure sub_006F8CCC;
begin
  if not dep_006F415C then Exit;
  if Pointer(dep_0090512C) = nil then Exit;
  dep_00704534(dep_0090512C);
end;
end.
