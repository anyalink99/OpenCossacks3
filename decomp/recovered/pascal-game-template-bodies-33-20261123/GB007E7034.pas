unit GB007E7034;
interface
type
TW007E7034_0 = class;
TW007E7034_1 = ^TW007E7034_1R;
TW007E7034_2 = ^TW007E7034_2R;
TW007E7034_3 = class;
TW007E7034_0 = class(TObject)
  function dep_007E6E84: Integer;
  function dep_007E6E98(P0: Integer): Integer;
end;
TW007E7034_1R = record
  F0: Integer;
end;
TW007E7034_2R = record
  F0: Integer;
end;
TW007E7034_3 = class(TObject)

end;
function dep_007E6E84(P0: TObject): Integer;
function dep_007E6E98(P0: TObject; P1: Integer): Integer;
procedure sub_007E7034(A: TW007E7034_0; B: TW007E7034_1; C: TW007E7034_2; S0: Integer; S1: Integer; S2: TW007E7034_3);
implementation
function TW007E7034_0.dep_007E6E84: Integer;
begin Result := 0; end;
function TW007E7034_0.dep_007E6E98(P0: Integer): Integer;
begin Result := 0; end;
function dep_007E6E84(P0: TObject): Integer;
begin Result := 0; end;
function dep_007E6E98(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure sub_007E7034(A: TW007E7034_0; B: TW007E7034_1; C: TW007E7034_2; S0: Integer; S1: Integer; S2: TW007E7034_3);
begin
  if (S0 >= 0) and (S0 < A.dep_007E6E84) then begin
B.F0 := A.dep_007E6E98(S0);
end else begin
if (S1 >= 0) and (S1 < dep_007E6E84(S2)) then begin
B.F0 := dep_007E6E98(S2, S1);
end else begin
B.F0 := 0;
end;
end;
  if (S1 >= 0) and (S1 < dep_007E6E84(S2)) then begin
C.F0 := dep_007E6E98(S2, S1);
end else begin
if (S0 >= 0) and (S0 < A.dep_007E6E84) then begin
C.F0 := A.dep_007E6E98(S0);
end else begin
C.F0 := 0;
end;
end;
end;
end.
