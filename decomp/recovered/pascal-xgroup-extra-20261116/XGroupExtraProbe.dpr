library XGroupExtraRecoveredProbe;
uses XGroupExtraRecovered;
procedure KeepDelay(G: TGroup); begin G.CancelDelay; end;
procedure KeepActionsClear(G: TGroup); begin G.ActionsClear; end;
procedure KeepAreaClear(G: TGroup); begin G.AreaClear; end;
procedure KeepCollecting(G: TGroup; V: Integer); begin G.CollectingIndexSet(V); end;
procedure KeepDirect(G: TGroup; U: Boolean; out V: TVector3); begin G.GetDirectDirection(U,V); end;
procedure KeepDirection(G: TGroup; U: Boolean; out V: TVector3); begin G.GetDirection(U,V); end;
exports KeepDelay, KeepActionsClear, KeepAreaClear, KeepCollecting, KeepDirect, KeepDirection;
begin
end.
