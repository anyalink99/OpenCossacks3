library Carrier;

uses
  XScenario, XGroup, XGameObject;

procedure Touch(P: Pointer);
begin
  TXScenario(P).PlayingActionIndex := TXScenario(P).PlayingPercent;
  TXScenario(P).Action[0].Scenario := nil;
  if TXAction(P).ScenarioList = nil then Exit;
  TXScenarioList(P).CurrentScenario := nil;
  TXScenarioList(P).CurrentScenarioIndex := TXScenarioList(P).CurrentScenarioIndex;
  if TXScenarioList(P).CurrentScenarioProgressMode = spmNone then TXScenarioList(P).CurrentScenarioProgressMode := spmPlaying;
  TXScenarioList(P).StateMachine := nil;
  TXScenarioList(P).IndexOf(TXScenario(P));
end;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXAction;
    1: Result := TXActionCamera;
    2: Result := TXActionCameraTrack;
    3: Result := TXActionGroup;
    4: Result := @TXActionGroup.DoRecord;
    5: Result := TXScenario;
    6: Result := @TXScenario.SaveToBinStream;
    7: Result := @TXScenario.LoadFromBinStream;
    8: Result := @TXScenario.ToParserStruct;
    9: Result := @TXScenario.FromParserStruct;
    10: Result := @TXScenario.Create;
    11: Result := @TXScenario.DoProgress;
    12: Result := @TXScenario.BeginRecordingActionGroup;
    13: Result := @TXScenario.EndRecordingAction;
    14: Result := @TXScenario.BeginRecordingScenario;
    15: Result := @TXScenario.ContinueRecordingScenario;
    16: Result := @TXScenario.EndRecordingScenario;
    17: Result := @TXScenario.BeginPlayingScenario;
    18: Result := @TXScenario.ContinuePlayingScenario;
    19: Result := @TXScenario.EndPlayingScenario;
    20: Result := @TXScenario.PlayScenarioImmediately;
    21: Result := @TXScenario.AddAction;
    22: Result := @TXScenario.DeleteAction;
    23: Result := @TXScenario.InsertAction;
    24: Result := @TXScenario.CountActions;
    25: Result := @TXScenario.ClearActions;
    26: Result := @TXScenario.IndexOf;
    27: Result := @TXScenario.DoOffsetDeltaTime;
    28: Result := @TXScenario.SaveToTextFile;
    29: Result := @TXScenario.LoadFromTextFile;
    30: Result := TXScenarioList;
    31: Result := @TXScenarioList.BeforeCurrentScenarioChange;
    32: Result := @TXScenarioList.SaveToBinStream;
    33: Result := @TXScenarioList.LoadFromBinStream;
    34: Result := @TXScenarioList.FromParserStruct;
    35: Result := @TXScenarioList.ToParserStruct;
    36: Result := @TXScenarioList.Create;
    37: Result := @TXScenarioList.DoProgress;
    38: Result := @TXScenarioList.AddScenario;
    39: Result := @TXScenarioList.RemoveScenario;
    40: Result := @TXScenarioList.CountScenarios;
    41: Result := @TXScenarioList.ClearScenarios;
    42: Result := @TXScenarioList.SaveToTextFile;
    43: Result := @TXScenarioList.LoadFromTextFile;
    44: Result := @Touch;
    45: Result := TXGroup;
    46: Result := TXGameObject;
    47: Result := TypeInfo(TXAction);
    48: Result := TypeInfo(TXScenario);
    49: Result := TypeInfo(TXScenarioList);
  end;
end;

exports
  Keep;

begin
end.
