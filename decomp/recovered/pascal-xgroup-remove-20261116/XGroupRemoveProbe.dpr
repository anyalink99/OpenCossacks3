library XGroupRemoveRecoveredProbe;
uses XGroupRemoveRecovered;
procedure KeepRemove(G: TGroup; Index: Integer); begin G.RemoveMember(Index); end;
exports KeepRemove;
begin
end.
