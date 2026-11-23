unit GB006C55C8;
interface
type
TV006C55C8 = class(TObject) procedure sub_006C55C8(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Byte; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer); end;
function dep_00705944(P0: Byte; P1: Byte; P2: Integer; P3: Integer; P4: Integer; P5: Integer): Integer; stdcall;
procedure dep_0070B54C(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00705944(P0: Byte; P1: Byte; P2: Integer; P3: Integer; P4: Integer; P5: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_0070B54C(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV006C55C8.sub_006C55C8(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Byte; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer);
begin
  dep_0070B54C(dep_00705944(S0, S2, S3, S4, S5, S6), S7, S1);
end;
end.
