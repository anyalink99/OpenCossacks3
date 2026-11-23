unit GB006C55A0;
interface
type
TV006C55A0 = class(TObject) procedure sub_006C55A0(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer); end;
function dep_00705944(P0: Byte; P1: Integer; P2: Integer; P3: Integer): Integer; stdcall;
procedure dep_0070BB04(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00705944(P0: Byte; P1: Integer; P2: Integer; P3: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_0070BB04(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV006C55A0.sub_006C55A0(A: Integer; B: Integer; S0: Byte; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer);
begin
  dep_0070BB04(dep_00705944(S0, S1, S2, S3), S5, S4);
end;
end.
