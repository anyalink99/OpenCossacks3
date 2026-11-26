unit GB0050FBB4;
interface
function sub_0050FBB4(A, B, C: Single): Boolean;
implementation
function sub_0050FBB4(A, B, C: Single): Boolean;
begin
  Result := (B <= C) and (B <= A) and (A <= C);
end;
end.
