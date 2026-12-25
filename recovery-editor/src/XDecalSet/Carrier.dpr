library Carrier;

uses
  XDecalSet;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXDecalInfo;
    1: Result := TXDecalInfoList;
    2: Result := TXDecalSet;
    3: Result := TXDecalSetList;
    4: Result := TXRiverDecalInfo;
    5: Result := TXRiverDecalInfoList;
    6: Result := TXRiverDecalSubset;
    7: Result := TXRiverDecalSet;
    8: Result := TXRiverDecalSetList;
    9: Result := TXTransitionDecalInfo;
    10: Result := TXTransitionDecalSet;
    11: Result := TXDecalSetManager;
    12: Result := @TXRiverDecalInfoList.GetMostFrequentDecalInfo;
    13: Result := @TXRiverDecalSet.GetRiverDecalSubSetByRiverColor;
    14: Result := @TXRiverDecalSet.GetSubSetIndexByRiverColor;
    15: Result := @TXRiverDecalSetList.GetRiverDecalInfoByName;
    16: Result := @TXRiverDecalSetList.IsStartRiverDecalInfo;
    17: Result := @TXRiverDecalSetList.GetRiverDecalSetByName;
    18: Result := @TXDecalSetManager.GetRandomRiverDecalInfo;
    19: Result := @TXDecalSetManager.BuildConnectionsAndBridges;
    20: Result := @TXDecalSetManager.BuildRiverConnections;
  end;
end;

exports
  Keep;

begin
end.
