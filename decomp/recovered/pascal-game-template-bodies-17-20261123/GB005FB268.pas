unit GB005FB268;
interface
function dep_005FACE0: Integer;
procedure dep_005FA61C(P0: Integer; P1: Integer; P2: Integer);
procedure sub_005FB268(S0: Integer; S1: Integer); stdcall;
implementation
function dep_005FACE0: Integer;
begin Result := 0; end;
procedure dep_005FA61C(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure sub_005FB268(S0: Integer; S1: Integer); stdcall;
begin
  dep_005FA61C(dep_005FACE0, S1, S0);
end;
end.
