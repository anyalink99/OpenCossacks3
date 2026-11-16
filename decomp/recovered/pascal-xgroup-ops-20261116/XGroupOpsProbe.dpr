library XGroupOpsRecoveredProbe;
uses XGroupOpsRecovered;
procedure KeepClear(G: TGroup); begin G.ClearMembers; end;
procedure KeepState(G: TGroup; A,B: Pointer; V: TVector3); begin G.SetGroupState(A,B,V); end;
procedure KeepRebuild(G: TGroup); begin G.RebuildCommands; end;
function KeepIndex(G: TGroup; M: TMember): Integer; begin Result := G.MemberIndex(M); end;
procedure KeepReset(G: TGroup); begin G.ResetState; end;
procedure KeepExecute(G: TGroup); begin G.ExecuteState; end;
procedure KeepAlternate(G: TGroup); begin G.ExecuteAlternateState; end;
procedure KeepAdd(G: TGroup; M: TMember); begin G.AddMember(M); end;
exports KeepClear, KeepState, KeepRebuild, KeepIndex, KeepReset, KeepExecute, KeepAlternate, KeepAdd;
begin
end.
