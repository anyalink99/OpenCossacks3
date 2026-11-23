unit GB006F8E20;
interface
var dep_0090512C: Integer;
function dep_006F415C: Boolean;
procedure dep_00703CD0(P0: Integer; P1: Integer);
procedure sub_006F8E20(S0: Integer); stdcall;
implementation
function dep_006F415C: Boolean;
begin Result := False; end;
procedure dep_00703CD0(P0: Integer; P1: Integer);
begin end;
procedure sub_006F8E20(S0: Integer); stdcall;
begin
  if not dep_006F415C then Exit;
  if Pointer(dep_0090512C) = nil then Exit;
  dep_00703CD0(dep_0090512C, S0);
end;
end.
