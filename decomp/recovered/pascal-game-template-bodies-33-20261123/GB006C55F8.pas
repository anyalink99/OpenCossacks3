unit GB006C55F8;
interface
type
TV006C55F8 = class(TObject) procedure sub_006C55F8(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Integer; S3: Integer; S4: Integer); end;
function dep_00705944(P0: Byte; P1: Integer; P2: Integer): Integer; stdcall;
procedure dep_0070B52C(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00705944(P0: Byte; P1: Integer; P2: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_0070B52C(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV006C55F8.sub_006C55F8(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Integer; S3: Integer; S4: Integer);
begin
  dep_0070B52C(dep_00705944(S0, S1, S2), S4, S3);
end;
end.
