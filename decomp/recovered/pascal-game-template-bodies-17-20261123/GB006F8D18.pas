unit GB006F8D18;
interface
var dep_0090512C: Integer;
function dep_006F415C: Boolean;
procedure dep_007046A8(P0: Integer; P1: Integer; P2: Integer);
procedure sub_006F8D18(S0: Integer; S1: Integer); stdcall;
implementation
function dep_006F415C: Boolean;
begin Result := False; end;
procedure dep_007046A8(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure sub_006F8D18(S0: Integer; S1: Integer); stdcall;
begin
  if not dep_006F415C then Exit;
  if Pointer(dep_0090512C) = nil then Exit;
  dep_007046A8(dep_0090512C, S0, S1);
end;
end.
