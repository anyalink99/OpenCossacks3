unit GB008912CC;
interface
function sub_008912CC(A, B, C: Single): Integer;
implementation
function sub_008912CC(A, B, C: Single): Integer;
begin
  Result := Round(C * 255) shl 16 or Round(B * 255) shl 8 or Round(A * 255);
end;
end.
