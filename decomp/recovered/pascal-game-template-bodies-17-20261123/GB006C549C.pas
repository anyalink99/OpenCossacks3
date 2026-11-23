unit GB006C549C;
interface
type
TV006C549C = class(TObject) procedure sub_006C549C(A: Integer; B: Integer; S0: Integer; S1: Integer); end;
function dep_00705944(P0: Integer): Integer; stdcall;
procedure dep_0070DAD0(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00705944(P0: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_0070DAD0(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV006C549C.sub_006C549C(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_0070DAD0(dep_00705944(1), S1, S0);
end;
end.
