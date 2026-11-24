unit GB006F8BCC;
interface
type
TV006F8BCC = class(TObject) function sub_006F8BCC: Boolean; end;
var dep_0090512C: Integer;
procedure dep_00703C04(P0: Integer);
implementation
procedure dep_00703C04(P0: Integer);
begin end;
function TV006F8BCC.sub_006F8BCC: Boolean;
begin
  dep_00703C04(0);
  Result := (Pointer(dep_0090512C) <> nil);
end;
end.
