unit GB006E5DE8;
interface
type
TV006E5DE8 = class(TObject) procedure sub_006E5DE8(A: Integer; B: Integer; S0: Byte; S1: Byte; S2: Byte; S3: Byte; S4: Byte; S5: Integer); end;
function dep_00705944(P0: Byte; P1: Byte; P2: Byte; P3: Byte): Integer; stdcall;
function dep_00705E48(P0: Integer): Integer;
procedure dep_005E4594(P0: Integer; P1: Integer; P2: Byte);
implementation
function dep_00705944(P0: Byte; P1: Byte; P2: Byte; P3: Byte): Integer; stdcall;
begin Result := 0; end;
function dep_00705E48(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_005E4594(P0: Integer; P1: Integer; P2: Byte);
begin end;
procedure TV006E5DE8.sub_006E5DE8(A: Integer; B: Integer; S0: Byte; S1: Byte; S2: Byte; S3: Byte; S4: Byte; S5: Integer);
begin
  dep_005E4594(dep_00705E48(dep_00705944(S0, S1, S2, S3)), S5, S4);
end;
end.
