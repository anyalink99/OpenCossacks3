unit GB008912AC;
interface
function sub_008912AC(A: Integer; B: Integer; C: Integer): Integer;
implementation
function sub_008912AC(A: Integer; B: Integer; C: Integer): Integer;
begin
  Result := ((((C and 255) shl 16) or ((B and 255) shl 8)) or (A and 255));
end;
end.
