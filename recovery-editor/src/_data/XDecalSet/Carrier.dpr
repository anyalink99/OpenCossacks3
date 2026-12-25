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
    12: Result := TypeInfo(TXDecalInfo);
    13: Result := TypeInfo(TXDecalInfoList);
    14: Result := TypeInfo(TXDecalSet);
    15: Result := TypeInfo(TXDecalSetList);
    16: Result := TypeInfo(TXRiverDecalInfoList);
    17: Result := TypeInfo(TXRiverDecalSet);
    18: Result := TypeInfo(TXRiverDecalSetList);
    19: Result := TypeInfo(TXTransitionDecalSet);
    20: Result := TypeInfo(TXDecalSetManager);
  end;
end;

exports
  Keep;

begin
end.
