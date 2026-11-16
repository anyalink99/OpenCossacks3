library XGroupProbe;
uses XGroupRecovered;
procedure KeepSet(G: TGroup; V: Pointer);
begin
  G.StateMachineSet(V);
end;
procedure KeepPlayer(G: TGroup; var S: AnsiString);
begin
  G.PlayerNameGet(S);
end;
function KeepState(C: TGroups): TStateMachine;
begin
  Result := C.StateMachineGet;
end;
function KeepInterval(C: TGroups): Integer;
begin
  Result := C.IntervalGet;
end;
function KeepDate(C: TGroups): Pointer;
begin
  Result := C.DateTimeManagerGet;
end;
procedure KeepOffset(G: TGroup; V: Byte);
begin
  G.RandomOffsetSet(V);
end;
procedure KeepReset(G: TGroup);
begin
  G.ResetLastTimeFastCalcCentralPosition;
end;
procedure KeepCancel(G: TGroup);
begin
  G.CancelCollectingSet;
end;
procedure KeepUpdate(G: TGroup);
begin
  G.UpdateStateMachine;
end;
procedure KeepRows(G: TGroup);
begin
  G.GetFormationRows;
end;
procedure KeepTarget(G: TGroup; UseHistory: Boolean; out Output: TVector3);
begin
  G.GetTargetPosition(UseHistory, Output);
end;
procedure KeepCentral(G: TGroup; UseHistory: Boolean; out Output: TVector3);
begin
  G.GetCurrentCentralPosition(UseHistory, Output);
end;
exports KeepSet, KeepPlayer, KeepState, KeepInterval, KeepDate,
        KeepOffset, KeepReset, KeepCancel, KeepUpdate,
        KeepRows, KeepTarget, KeepCentral;
begin
end.
