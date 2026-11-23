unit GB0060FDE4;
interface
type
TW0060FDE4_0 = class;
TW0060FDE4_0 = class(TObject)

end;
TV0060FDE4 = class(TObject) function sub_0060FDE4(A: Integer; B: Integer; S0: TW0060FDE4_0): Integer; end;
function dep_004C3618(P0: TObject): Boolean;
function dep_004C32FC(P0: TObject; P1: Word; P2: Integer): Integer;
implementation
function dep_004C3618(P0: TObject): Boolean;
begin Result := False; end;
function dep_004C32FC(P0: TObject; P1: Word; P2: Integer): Integer;
begin Result := 0; end;
function TV0060FDE4.sub_0060FDE4(A: Integer; B: Integer; S0: TW0060FDE4_0): Integer;
begin
  if dep_004C3618(S0) then begin
Result := dep_004C32FC(S0, 32, 0);
end else begin
Result := 0;
end;
end;
end.
