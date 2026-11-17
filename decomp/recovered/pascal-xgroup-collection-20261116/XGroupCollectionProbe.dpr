library XGroupCollectionRecoveredProbe;
uses XGroupCollectionRecovered;
function KeepAt(G: TGroups; I: Integer): TGroupItem; begin Result := G.GroupAt(I); end;
function KeepAdd(G: TGroups): TGroupItem; begin Result := G.AddGroup; end;
procedure KeepTick(G: TGroups; V: Pointer); begin G.ExecuteTick(V); end;
exports KeepAt, KeepAdd, KeepTick;
begin
end.
