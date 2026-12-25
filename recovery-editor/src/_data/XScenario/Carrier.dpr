library Carrier;

uses
  XScenario;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXAction;
    1: Result := TXActionCamera;
    2: Result := TXActionCameraTrack;
    3: Result := TXActionGroup;
    4: Result := TXScenario;
    5: Result := TXScenarioList;
    6: Result := TypeInfo(TXAction);
    7: Result := TypeInfo(TXScenario);
    8: Result := TypeInfo(TXScenarioList);
    9: Result := TypeInfo(TXScenarioProgressMode);
  end;
end;

exports
  Keep;

begin
end.
