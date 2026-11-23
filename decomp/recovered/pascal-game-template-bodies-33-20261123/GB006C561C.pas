unit GB006C561C;
interface
type
TV006C561C = class(TObject) procedure sub_006C561C(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Integer); end;
function dep_00705944(P0: Byte): Integer; stdcall;
procedure dep_0070D3C4(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00705944(P0: Byte): Integer; stdcall;
begin Result := 0; end;
procedure dep_0070D3C4(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV006C561C.sub_006C561C(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Integer);
begin
  dep_0070D3C4(dep_00705944(S0), S2, S1);
end;
end.
