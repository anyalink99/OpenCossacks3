unit GB0053B7D8;
interface
type
TR16 = record A, B, C, D: Integer; end;
function dep_0053B674(A, B: Pointer; var X: Integer; Y, Z: Integer): Boolean;
procedure dep_0053C8E0(C, A: Pointer; X: Integer; var V1, V2, V3: Integer; var R: TR16; One: Integer; const Q: TR16; S2, S3, S4, S5: Integer; S6, S7: Boolean);
function sub_0053B7D8(A, B, C: Pointer; const Q: TR16; S2, S3, S4, S5: Integer; S6, S7: Boolean; var X: Integer; Y, Z: Integer; var V1, V2, V3: Integer; var R: TR16): Boolean;
implementation
function dep_0053B674(A, B: Pointer; var X: Integer; Y, Z: Integer): Boolean; begin Result := False; end;
procedure dep_0053C8E0(C, A: Pointer; X: Integer; var V1, V2, V3: Integer; var R: TR16; One: Integer; const Q: TR16; S2, S3, S4, S5: Integer; S6, S7: Boolean); begin end;
function sub_0053B7D8(A, B, C: Pointer; const Q: TR16; S2, S3, S4, S5: Integer; S6, S7: Boolean; var X: Integer; Y, Z: Integer; var V1, V2, V3: Integer; var R: TR16): Boolean;
begin
  Result := dep_0053B674(A, B, X, Y, Z);
  if Result and (C <> nil) then
    dep_0053C8E0(C, A, X, V1, V2, V3, R, 1, Q, S2, S3, S4, S5, S6, S7)
  else
  begin
    V1 := 0;
    V2 := 0;
    V3 := -1;
    R := Q;
  end;
end;
end.
