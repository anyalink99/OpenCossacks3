unit GB004A3878;
interface
type
TW004A3878_0 = ^TW004A3878_0R;
TW004A3878_1 = ^TW004A3878_1R;
TW004A3878_0R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TW004A3878_1R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
function sub_004A3878(A: TW004A3878_0; B: TW004A3878_1): Boolean;
implementation
function sub_004A3878(A: TW004A3878_0; B: TW004A3878_1): Boolean;
begin
  if (A.F0 <> B.F0) or (A.F4 <> B.F4) or (A.F8 <> B.F8) or (A.FC <> B.FC) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
