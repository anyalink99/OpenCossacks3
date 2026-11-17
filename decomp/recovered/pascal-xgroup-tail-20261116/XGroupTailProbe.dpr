library XGroupTailRecoveredProbe;
uses XGroupTailRecovered;
function KeepCount(G: TGroup): Integer; begin Result := G.MemberCount; end;
function KeepSigned(V: Single): Single; begin Result := SignedUnit(V); end;
exports KeepCount, KeepSigned;
begin
end.
