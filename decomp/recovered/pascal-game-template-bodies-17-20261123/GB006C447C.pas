unit GB006C447C;
interface
function dep_00705944: Integer;
procedure dep_0070AB9C(P0: Integer; P1: Integer; P2: Integer);
procedure sub_006C447C(S0: Integer; S1: Integer); stdcall;
implementation
function dep_00705944: Integer;
begin Result := 0; end;
procedure dep_0070AB9C(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure sub_006C447C(S0: Integer; S1: Integer); stdcall;
begin
  dep_0070AB9C(dep_00705944, S0, S1);
end;
end.
