unit GB0084A5A4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
PVec3 = ^TVec3;
TM = class(TObject)
  F4, F8: Integer;
  function dep_007D9374(const P: TVec3): TPt;
  function dep_007D93CC(A, B: Integer): TVec3;
end;
TX = class(TObject)
  F4: TM;
  function dep_0084A7D8(A, B: Integer): Boolean;
  function sub_0084A5A4(P: PVec3; var Out: TVec3; MaxR: Integer): Boolean;
end;
function dep_004A6D18(A, B: Integer): Integer;
implementation
function TM.dep_007D9374(const P: TVec3): TPt; begin end;
function TM.dep_007D93CC(A, B: Integer): TVec3; begin end;
function TX.dep_0084A7D8(A, B: Integer): Boolean; begin Result := False; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function TX.sub_0084A5A4(P: PVec3; var Out: TVec3; MaxR: Integer): Boolean;
var BestX, BestY, CY, BestD: Integer;  CX, I, J, R, A: Integer; M: TM;
begin
  Out := P^;
  with F4.dep_007D9374(P^) do
  begin
    if dep_0084A7D8(X, Y) then
    begin
      Result := True;
      Exit;
    end;
    CX := X;
    CY := Y;
  end;
  BestX := -1;
  BestY := -1;
  BestD := MaxInt;
  if MaxR > 0 then
    R := MaxR
  else
  begin
    M := F4;
    A := dep_004A6D18(M.F4 - CX, CX);
    R := dep_004A6D18(A, dep_004A6D18(M.F8 - CY, CY));
  end;
  for I := 1 to R - 1 do
    if (BestX < 0) or (BestY < 0) then
      for J := 0 to I * 2 do
      begin
        CX := CX;
        if dep_0084A7D8(CX - I, CY - I + J) and (Abs(I - J) < BestD) then
        begin
          BestX := CX - I;
          BestY := CY - I + J;
          BestD := Abs(I - J);
        end;
        if dep_0084A7D8(CX + I, CY - I + J) and (Abs(I - J) < BestD) then
        begin
          BestX := CX + I;
          BestY := CY - I + J;
          BestD := Abs(I - J);
        end;
        if dep_0084A7D8(CX - I + J, CY - I) and (Abs(I - J) < BestD) then
        begin
          BestX := CX - I + J;
          BestY := CY - I;
          BestD := Abs(I - J);
        end;
        if dep_0084A7D8(CX - I + J, CY + I) and (Abs(I - J) < BestD) then
        begin
          BestX := CX - I + J;
          BestY := CY + I;
          BestD := Abs(I - J);
        end;
      end;
  if (BestX >= 0) and (BestY >= 0) then
  begin
    Out := F4.dep_007D93CC(BestY, BestX);
    Result := True;
  end
  else
    Result := False;
end;
end.
