library XGroupActionsRecoveredProbe;
uses XGroupActionsRecovered;
function KeepAdd(G: TGroup): TActionItem; begin Result := G.AddAction; end;
procedure KeepRemove(G: TGroup; I: Cardinal); begin G.ActionRemove(I); end;
exports KeepAdd, KeepRemove;
begin
end.
