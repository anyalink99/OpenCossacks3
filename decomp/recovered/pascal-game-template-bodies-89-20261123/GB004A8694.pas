unit GB004A8694;
interface
function sub_004A8694(W: Word; P1, P2: Single): Single;
implementation
function sub_004A8694(W: Word; P1, P2: Single): Single;
begin
  Result := (P2 - P1) * (W / 65535) + P1;
end;
end.
